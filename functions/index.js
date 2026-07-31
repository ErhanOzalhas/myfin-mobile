const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {
  getFirestore,
  FieldValue,
  Timestamp,
} = require("firebase-admin/firestore");
const {defineSecret} = require("firebase-functions/params");
const {HttpsError, onCall, onRequest} = require("firebase-functions/v2/https");
const nodemailer = require("nodemailer");
const {URL} = require("node:url");

initializeApp();

const openAiApiKey = defineSecret("OPENAI_API_KEY");
const apiNinjasApiKey = defineSecret("API_NINJAS_API_KEY");
const contactEmailUser = defineSecret("CONTACT_EMAIL_USER");
const contactEmailPassword = defineSecret("CONTACT_EMAIL_APP_PASSWORD");
const contactRecipientEmail = defineSecret("CONTACT_RECIPIENT_EMAIL");
const revenueCatWebhookSecret = defineSecret("REVENUECAT_WEBHOOK_SECRET");
const openAiModel = "gpt-5.6-terra";

const maxPromptCharacters = 12000;
const openAiEndpoint = "https://api.openai.com/v1/responses";
const freeAiCreditsPerMonth = 3;
const premiumAiCreditsPerMonth = 60;
const standardAiCreditCost = 1;
const webSearchAiCreditCost = 5;
const aiRequestCooldownMs = 3000;
const revenueCatPremiumEntitlement = "premium";
const revenueCatGrantEvents = new Set([
  "INITIAL_PURCHASE",
  "RENEWAL",
  "UNCANCELLATION",
  "TEMPORARY_ENTITLEMENT_GRANT",
]);

const commodityDefinitions = {
  "GRAM_GUMUS": {
    name: "silver",
    displayName: "Gram Gümüş",
    currency: "TRY",
    unit: "g",
  },
  "BRENT/USD": {
    name: "brent_crude_oil",
    displayName: "Brent Petrol",
    currency: "USD",
  },
  "WHEAT/USD": {
    name: "wheat",
    displayName: "Buğday",
    currency: "USD",
  },
};

exports.myFinCommodityQuote = onCall(
  {
    region: "europe-west1",
    secrets: [apiNinjasApiKey],
    timeoutSeconds: 20,
    memory: "256MiB",
    enforceAppCheck: false,
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "Emtia fiyatını görmek için oturum açmalısınız.",
      );
    }

    const symbol = normalizeText(request.data?.symbol).toUpperCase();
    const definition = commodityDefinitions[symbol];
    if (!definition) {
      throw new HttpsError("invalid-argument", "Desteklenmeyen emtia.");
    }

    const url = new URL("https://api.api-ninjas.com/v1/commodityprice");
    url.searchParams.set("name", definition.name);
    if (definition.currency) {
      url.searchParams.set("currency", definition.currency);
    }
    if (definition.unit) url.searchParams.set("unit", definition.unit);

    const response = await fetch(url, {
      headers: {"X-Api-Key": apiNinjasApiKey.value()},
    });
    const payload = await response.json().catch(() => ({}));
    if (!response.ok) {
      console.error("API Ninjas commodity request failed", {
        symbol,
        status: response.status,
      });
      if (response.status === 429) {
        throw new HttpsError(
          "resource-exhausted",
          "Emtia veri kullanım limiti doldu.",
        );
      }
      throw new HttpsError(
        "unavailable",
        "Emtia fiyatı geçici olarak alınamıyor.",
      );
    }

    const price = finiteNumber(payload.price);
    if (price <= 0) {
      throw new HttpsError("data-loss", "Emtia sağlayıcısı geçersiz fiyat döndürdü.");
    }
    const updatedSeconds = finiteNumber(payload.updated);

    return {
      symbol,
      name: definition.displayName,
      exchange: normalizeText(payload.exchange) || "COMMODITY",
      currency: normalizeText(payload.currency_unit) || "USD",
      unit: normalizeText(payload.unit),
      price,
      change: finiteNumber(payload.change_24h),
      changePercent: finiteNumber(payload.change_24h_percent),
      previousClose: finiteNumber(payload.previous_close),
      high: finiteNumber(payload.high_24h),
      low: finiteNumber(payload.low_24h),
      updatedAt: updatedSeconds > 0
        ? new Date(updatedSeconds * 1000).toISOString()
        : new Date().toISOString(),
    };
  },
);

exports.myFinContact = onCall(
  {
    region: "europe-west1",
    secrets: [
      contactEmailUser,
      contactEmailPassword,
      contactRecipientEmail,
    ],
    timeoutSeconds: 20,
    memory: "256MiB",
    enforceAppCheck: false,
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "Mesaj göndermek için oturum açmalısınız.",
      );
    }

    const name = normalizeText(request.data?.name);
    const email = normalizeText(request.data?.email).toLowerCase();
    const category = normalizeText(request.data?.category);
    const message = normalizeText(request.data?.message);

    if (name.length < 2 || name.length > 100) {
      throw new HttpsError("invalid-argument", "Ad soyad geçerli değil.");
    }
    if (!isValidEmail(email) || email.length > 254) {
      throw new HttpsError("invalid-argument", "E-posta adresi geçerli değil.");
    }
    if (category.length < 2 || category.length > 60) {
      throw new HttpsError("invalid-argument", "Konu seçimi geçerli değil.");
    }
    if (message.length < 10 || message.length > 5000) {
      throw new HttpsError(
        "invalid-argument",
        "Mesaj 10–5000 karakter arasında olmalıdır.",
      );
    }

    await enforceContactRateLimit(request.auth.uid);

    const sender = contactEmailUser.value();
    const recipient = contactRecipientEmail.value();
    if (!isValidEmail(sender) || !isValidEmail(recipient)) {
      console.error("Contact email secrets are not configured correctly.");
      throw new HttpsError(
        "failed-precondition",
        "İletişim servisi henüz yapılandırılmamış.",
      );
    }

    const transporter = nodemailer.createTransport({
      service: "gmail",
      auth: {
        user: sender,
        pass: contactEmailPassword.value(),
      },
    });

    try {
      await transporter.sendMail({
        from: `"MyFin İletişim" <${sender}>`,
        to: recipient,
        replyTo: email,
        subject: `[MyFin] ${safeHeader(category)} — ${safeHeader(name)}`,
        text: [
          `Ad soyad: ${name}`,
          `Yanıt adresi: ${email}`,
          `Konu: ${category}`,
          `Kullanıcı ID: ${request.auth.uid}`,
          "",
          message,
        ].join("\n"),
        html: [
          `<p><strong>Ad soyad:</strong> ${escapeHtml(name)}</p>`,
          `<p><strong>Yanıt adresi:</strong> ${escapeHtml(email)}</p>`,
          `<p><strong>Konu:</strong> ${escapeHtml(category)}</p>`,
          `<p><strong>Kullanıcı ID:</strong> ${escapeHtml(request.auth.uid)}</p>`,
          `<hr><p>${escapeHtml(message).replaceAll("\n", "<br>")}</p>`,
        ].join(""),
      });
    } catch (error) {
      console.error("Contact email delivery failed", {
        code: error?.code,
        responseCode: error?.responseCode,
      });
      throw new HttpsError(
        "unavailable",
        "Mesaj şu anda gönderilemedi. Lütfen daha sonra tekrar deneyin.",
      );
    }

    return {sent: true};
  },
);

exports.myFinDeleteAccount = onCall(
  {
    region: "europe-west1",
    timeoutSeconds: 120,
    memory: "256MiB",
    enforceAppCheck: false,
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "Hesabı silmek için oturum açmalısınız.",
      );
    }

    const uid = request.auth.uid;
    const database = getFirestore();
    try {
      await database.recursiveDelete(database.collection("users").doc(uid));
      await database.collection("_contact_rate_limits").doc(uid).delete();
      await getAuth().deleteUser(uid);
      console.info("User account and data deleted", {uid});
      return {deleted: true};
    } catch (error) {
      console.error("Account deletion failed", {uid, code: error?.code});
      throw new HttpsError(
        "internal",
        "Hesap şu anda silinemedi. Lütfen daha sonra tekrar deneyin.",
      );
    }
  },
);

exports.myFinAi = onCall(
  {
    region: "europe-west1",
    secrets: [openAiApiKey],
    timeoutSeconds: 60,
    memory: "256MiB",
    enforceAppCheck: false,
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "AI özelliğini kullanmak için oturum açmalısınız.",
      );
    }

    const instructions = normalizeText(request.data?.instructions);
    const input = normalizeText(request.data?.input);
    const webSearch = request.data?.webSearch === true;
    const uid = request.auth.uid;

    if (!input) {
      throw new HttpsError("invalid-argument", "AI sorusu boş olamaz.");
    }
    if (input.length > maxPromptCharacters) {
      throw new HttpsError(
        "invalid-argument",
        "AI isteği izin verilen uzunluğu aşıyor.",
      );
    }

    const creditCost = webSearch
      ? webSearchAiCreditCost
      : standardAiCreditCost;
    const reservation = await reserveAiCredits(uid, creditCost);

    const requestBody = {
      model: openAiModel,
      instructions: webSearch
        ? `${instructions}\n\nGüncel haber araştırmasında güvenilir ve doğrudan kaynakları tercih et. Her haberin tarihini belirt. Yanıtın sonunda Kaynaklar başlığı altında bağlantıları listele. Haber ile fiyat hareketi arasında kanıtlanmamış nedensellik kurma.`
        : instructions,
      input,
      reasoning: {effort: "none"},
      text: {verbosity: webSearch ? "medium" : "low"},
      max_output_tokens: webSearch ? 1200 : 600,
      ...(webSearch ? {
        tools: [{type: "web_search"}],
        tool_choice: "required",
      } : {}),
    };

    let response;
    let payload;
    try {
      response = await fetch(openAiEndpoint, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "Authorization": `Bearer ${openAiApiKey.value()}`,
        },
        body: JSON.stringify(requestBody),
      });
      payload = await response.json().catch(() => ({}));
      if (!response.ok) {
        console.error("OpenAI request failed", {
          status: response.status,
          type: payload?.error?.type,
          code: payload?.error?.code,
        });
        throw mapOpenAiError(response.status);
      }
    } catch (error) {
      await refundAiCredits(reservation.ref, creditCost);
      if (error instanceof HttpsError) throw error;
      console.error("OpenAI request could not be completed", {
        uid,
        code: error?.code,
      });
      throw new HttpsError(
        "unavailable",
        "AI servisine şu anda ulaşılamıyor. Lütfen tekrar deneyin.",
      );
    }

    const text = extractOutputText(payload);
    const inputTokens = finiteNumber(payload?.usage?.input_tokens);
    const outputTokens = finiteNumber(payload?.usage?.output_tokens);
    const totalTokens = finiteNumber(payload?.usage?.total_tokens);
    await recordAiUsage(reservation.ref, {
      inputTokens,
      outputTokens,
      totalTokens,
      webSearch,
      model: normalizeText(payload.model) || openAiModel,
    });
    console.info("MyFin AI response", {
      uid,
      webSearchRequested: webSearch,
      webSearchUsed: (payload.output ?? []).some(
        (item) => item.type === "web_search_call",
      ),
      sourceCount: countUrlCitations(payload),
      inputTokens,
      outputTokens,
      totalTokens,
    });
    if (!text) {
      await refundAiCredits(reservation.ref, creditCost);
      throw new HttpsError(
        "internal",
        "AI servisi boş bir yanıt döndürdü.",
      );
    }

    return {
      text,
      model: payload.model ?? openAiModel,
      creditsRemaining: reservation.remaining,
      creditsLimit: reservation.limit,
      creditsUsed: reservation.used,
    };
  },
);

exports.myFinPlanStatus = onCall(
  {
    region: "europe-west1",
    timeoutSeconds: 15,
    memory: "256MiB",
    enforceAppCheck: false,
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        "unauthenticated",
        "Plan bilgisi için oturum açmalısınız.",
      );
    }
    return getPlanStatus(request.auth.uid);
  },
);

function normalizeText(value) {
  return typeof value === "string" ? value.trim() : "";
}

function isValidEmail(value) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
}

function safeHeader(value) {
  return value.replace(/[\r\n]+/g, " ").slice(0, 100);
}

function escapeHtml(value) {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll("\"", "&quot;")
    .replaceAll("'", "&#039;");
}

async function enforceContactRateLimit(uid) {
  const ref = getFirestore().collection("_contact_rate_limits").doc(uid);
  const now = Date.now();
  await getFirestore().runTransaction(async (transaction) => {
    const snapshot = await transaction.get(ref);
    const lastSentAt = snapshot.data()?.lastSentAt?.toMillis?.() ?? 0;
    if (now - lastSentAt < 60 * 1000) {
      throw new HttpsError(
        "resource-exhausted",
        "Yeni mesaj göndermeden önce lütfen bir dakika bekleyin.",
      );
    }
    transaction.set(ref, {
      lastSentAt: FieldValue.serverTimestamp(),
    }, {merge: true});
  });
}

exports.myFinRevenueCatWebhook = onRequest(
  {
    region: "europe-west1",
    secrets: [revenueCatWebhookSecret],
    timeoutSeconds: 20,
    memory: "256MiB",
  },
  async (request, response) => {
    if (request.method !== "POST") {
      response.status(405).send("Method Not Allowed");
      return;
    }
    const expectedAuthorization =
      `Bearer ${revenueCatWebhookSecret.value().trim()}`;
    if (request.get("authorization") !== expectedAuthorization) {
      response.status(401).send("Unauthorized");
      return;
    }

    const event = request.body?.event;
    const eventId = normalizeText(event?.id);
    const eventType = normalizeText(event?.type).toUpperCase();
    const appUserId = normalizeText(event?.app_user_id);
    const entitlementIds = Array.isArray(event?.entitlement_ids)
      ? event.entitlement_ids.map(normalizeText)
      : [normalizeText(event?.entitlement_id)].filter(Boolean);
    if (!eventId || !eventType || !appUserId) {
      response.status(400).send("Invalid payload");
      return;
    }

    if (appUserId.startsWith("$RCAnonymousID:")) {
      response.status(200).send("Anonymous customer ignored");
      return;
    }

    const concernsPremium =
      entitlementIds.includes(revenueCatPremiumEntitlement);
    if (!concernsPremium && eventType !== "TRANSFER") {
      response.status(200).send("Unrelated entitlement ignored");
      return;
    }

    try {
      await getAuth().getUser(appUserId);
    } catch (error) {
      if (error?.code === "auth/user-not-found") {
        response.status(200).send("Unknown customer ignored");
        return;
      }
      throw error;
    }

    const eventTimestamp = Math.max(
      0,
      finiteNumber(event.event_timestamp_ms),
    );
    const expirationMillis = Math.max(
      0,
      finiteNumber(event.expiration_at_ms),
    );
    const grantsPremium = revenueCatGrantEvents.has(eventType);
    const expiresPremium = eventType === "EXPIRATION";
    if (!grantsPremium && !expiresPremium) {
      response.status(200).send("No entitlement change");
      return;
    }

    const database = getFirestore();
    const userRef = database.collection("users").doc(appUserId);
    const webhookRef = database
      .collection("revenueCatWebhookEvents")
      .doc(eventId);
    await database.runTransaction(async (transaction) => {
      const [eventSnapshot, userSnapshot] = await Promise.all([
        transaction.get(webhookRef),
        transaction.get(userRef),
      ]);
      if (eventSnapshot.exists) return;

      const previousTimestamp = Math.max(
        0,
        finiteNumber(
          userSnapshot.data()?.entitlement?.lastRevenueCatEventAtMillis,
        ),
      );
      transaction.set(webhookRef, {
        appUserId,
        type: eventType,
        eventTimestampMillis: eventTimestamp,
        processedAt: FieldValue.serverTimestamp(),
      });
      if (eventTimestamp < previousTimestamp) return;

      const activeUntil = expirationMillis > 0
        ? Timestamp.fromMillis(expirationMillis)
        : null;
      const isActive = grantsPremium &&
        (expirationMillis === 0 || expirationMillis > Date.now());
      transaction.set(userRef, {
        entitlement: {
          tier: isActive ? "premium" : "free",
          lifetime: isActive && expirationMillis === 0,
          premiumExpiresAt: isActive ? activeUntil : null,
          source: "revenuecat",
          productId: normalizeText(event.product_id),
          environment: normalizeText(event.environment),
          lastRevenueCatEventId: eventId,
          lastRevenueCatEventType: eventType,
          lastRevenueCatEventAtMillis: eventTimestamp,
          updatedAt: FieldValue.serverTimestamp(),
        },
      }, {merge: true});
    });

    response.status(200).send("OK");
  },
);

async function getPlanStatus(uid) {
  const database = getFirestore();
  const userSnapshot = await database.collection("users").doc(uid).get();
  const entitlement = resolveEntitlement(userSnapshot.data());
  const period = currentUsagePeriod();
  const usageSnapshot = await database
    .collection("users")
    .doc(uid)
    .collection("aiUsage")
    .doc(period)
    .get();
  const used = Math.max(0, finiteNumber(usageSnapshot.data()?.creditsUsed));
  const limit = entitlement.isPremium
    ? premiumAiCreditsPerMonth
    : freeAiCreditsPerMonth;
  return {
    tier: entitlement.isPremium ? "premium" : "free",
    isPremium: entitlement.isPremium,
    premiumExpiresAt: entitlement.expiresAt,
    aiCreditsLimit: limit,
    aiCreditsUsed: used,
    aiCreditsRemaining: Math.max(0, limit - used),
    period,
    limits: {
      activeAssets: entitlement.isPremium ? null : 10,
      portfolioProfiles: entitlement.isPremium ? 5 : 1,
      priceAlerts: entitlement.isPremium ? 20 : 3,
    },
  };
}

function resolveEntitlement(userData) {
  const entitlement = userData?.entitlement ?? {};
  const tier = normalizeText(entitlement.tier).toLowerCase();
  const expiresAtMillis = entitlement.premiumExpiresAt?.toMillis?.() ?? 0;
  const isLifetime = entitlement.lifetime === true;
  const isPremium =
    tier === "premium" && (isLifetime || expiresAtMillis > Date.now());
  return {
    isPremium,
    expiresAt: expiresAtMillis > 0
      ? new Date(expiresAtMillis).toISOString()
      : null,
  };
}

function currentUsagePeriod() {
  const now = new Date();
  return `${now.getUTCFullYear()}-${String(now.getUTCMonth() + 1).padStart(2, "0")}`;
}

async function reserveAiCredits(uid, creditCost) {
  const database = getFirestore();
  const userRef = database.collection("users").doc(uid);
  const period = currentUsagePeriod();
  const usageRef = userRef.collection("aiUsage").doc(period);
  return database.runTransaction(async (transaction) => {
    const [userSnapshot, usageSnapshot] = await Promise.all([
      transaction.get(userRef),
      transaction.get(usageRef),
    ]);
    const entitlement = resolveEntitlement(userSnapshot.data());
    const limit = entitlement.isPremium
      ? premiumAiCreditsPerMonth
      : freeAiCreditsPerMonth;
    const used = Math.max(0, finiteNumber(
      usageSnapshot.data()?.creditsUsed,
    ));
    const lastRequestMillis =
      usageSnapshot.data()?.lastRequestAt?.toMillis?.() ?? 0;
    if (Date.now() - lastRequestMillis < aiRequestCooldownMs) {
      throw new HttpsError(
        "resource-exhausted",
        "Yeni AI sorusu göndermeden önce birkaç saniye bekleyin.",
      );
    }
    if (used + creditCost > limit) {
      throw new HttpsError(
        "resource-exhausted",
        "Bu ayki AI kullanım hakkınız doldu.",
        {
          reason: "ai-credit-limit",
          creditsUsed: used,
          creditsLimit: limit,
          creditsRemaining: Math.max(0, limit - used),
        },
      );
    }
    const nextUsed = used + creditCost;
    transaction.set(usageRef, {
      period,
      tier: entitlement.isPremium ? "premium" : "free",
      creditsUsed: nextUsed,
      requestCount: FieldValue.increment(1),
      lastRequestAt: FieldValue.serverTimestamp(),
      updatedAt: FieldValue.serverTimestamp(),
    }, {merge: true});
    return {
      ref: usageRef,
      used: nextUsed,
      limit,
      remaining: Math.max(0, limit - nextUsed),
    };
  });
}

async function refundAiCredits(usageRef, creditCost) {
  try {
    await getFirestore().runTransaction(async (transaction) => {
      const snapshot = await transaction.get(usageRef);
      const used = Math.max(
        0,
        finiteNumber(snapshot.data()?.creditsUsed) - creditCost,
      );
      transaction.set(usageRef, {
        creditsUsed: used,
        failedRequestCount: FieldValue.increment(1),
        updatedAt: FieldValue.serverTimestamp(),
      }, {merge: true});
    });
  } catch (error) {
    console.error("AI credit refund failed", {code: error?.code});
  }
}

async function recordAiUsage(usageRef, usage) {
  try {
    await usageRef.set({
      inputTokens: FieldValue.increment(usage.inputTokens),
      outputTokens: FieldValue.increment(usage.outputTokens),
      totalTokens: FieldValue.increment(usage.totalTokens),
      webSearchCount: FieldValue.increment(usage.webSearch ? 1 : 0),
      lastModel: usage.model,
      lastCompletedAt: FieldValue.serverTimestamp(),
      updatedAt: FieldValue.serverTimestamp(),
    }, {merge: true});
  } catch (error) {
    console.error("AI usage metrics could not be recorded", {
      code: error?.code,
    });
  }
}

function finiteNumber(value) {
  const number = Number(value);
  return Number.isFinite(number) ? number : 0;
}

function countUrlCitations(payload) {
  const urls = new Set();
  for (const item of payload.output ?? []) {
    for (const content of item.content ?? []) {
      for (const annotation of content.annotations ?? []) {
        const url = normalizeText(annotation.url);
        if (url) urls.add(url);
      }
    }
  }
  return urls.size;
}

function extractOutputText(payload) {
  if (typeof payload.output_text === "string") {
    return payload.output_text.trim();
  }

  const parts = [];
  const sources = new Map();
  for (const item of payload.output ?? []) {
    for (const content of item.content ?? []) {
      if (typeof content.text === "string" && content.text.trim()) {
        parts.push(content.text.trim());
      }
      for (const annotation of content.annotations ?? []) {
        const url = normalizeText(annotation.url);
        if (!url || sources.has(url)) continue;
        sources.set(url, normalizeText(annotation.title) || "Kaynak");
      }
    }
  }
  const answer = parts.join("\n").trim();
  if (!answer || sources.size === 0) return answer;
  const sourceList = [...sources.entries()]
    .slice(0, 8)
    .map(([url, title]) => `- [${title}](${url})`)
    .join("\n");
  if (answer.includes("## Kaynaklar") || answer.includes("**Kaynaklar**")) {
    return answer;
  }
  return `${answer}\n\n**Kaynaklar**\n${sourceList}`;
}

function mapOpenAiError(status) {
  if (status === 429) {
    return new HttpsError(
      "resource-exhausted",
      "AI kullanım limiti doldu. Lütfen biraz sonra tekrar deneyin.",
    );
  }
  if (status === 401 || status === 403) {
    return new HttpsError(
      "failed-precondition",
      "AI servisinin sunucu yapılandırması tamamlanmamış.",
    );
  }
  if (status >= 500) {
    return new HttpsError(
      "unavailable",
      "AI servisi geçici olarak kullanılamıyor.",
    );
  }
  return new HttpsError("internal", "AI isteği işlenemedi.");
}
