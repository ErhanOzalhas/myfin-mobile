// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'MyFin';

  @override
  String get home => 'Startseite';

  @override
  String get portfolio => 'Portfolio';

  @override
  String get transaction => 'Transaktion';

  @override
  String get settings => 'Einstellungen';

  @override
  String get closeTransactionMenu => 'Transaktionsmenü schließen';

  @override
  String get account => 'Konto';

  @override
  String get preferences => 'Präferenzen';

  @override
  String get securityAndPrivacy => 'Sicherheit und Datenschutz';

  @override
  String get myFinUser => 'MyFin-Benutzer';

  @override
  String get emailNotConnected => 'E-Mail nicht verbunden';

  @override
  String get viewAndEditProfile => 'Profil anzeigen und bearbeiten';

  @override
  String get portfolioProfiles => 'Portfolio-Profile';

  @override
  String activeProfile(String name) {
    return 'Aktiv: $name';
  }

  @override
  String get activeProfileLabel => 'Aktives Profil:';

  @override
  String get personal => 'Persönlich';

  @override
  String get primaryCurrency => 'Hauptwährung';

  @override
  String get primaryCurrencyDescription =>
      'Wird in neuen Übersichten und Berichten verwendet.';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get checkingPermission => 'Berechtigung wird geprüft...';

  @override
  String get allowPriceAlertNotifications =>
      'Benachrichtigungen für Preisalarme erlauben';

  @override
  String get notificationPermissionGranted =>
      'Benachrichtigungen sind aktiviert. Preisalarme können Benachrichtigungen senden.';

  @override
  String get notificationPermissionDenied =>
      'Benachrichtigungen sind nicht erlaubt. Du kannst sie in den Geräteeinstellungen aktivieren.';

  @override
  String get appearance => 'Darstellung';

  @override
  String get premiumLightTheme => 'Premium-Hellmodus';

  @override
  String get language => 'Sprache';

  @override
  String get languageDescription => 'App-Sprache auswählen';

  @override
  String get systemLanguage => 'Systemsprache';

  @override
  String get turkish => 'Türkçe';

  @override
  String get english => 'English';

  @override
  String get german => 'Deutsch';

  @override
  String get french => 'Français';

  @override
  String get spanish => 'Español';

  @override
  String get changePassword => 'Passwort zurücksetzen';

  @override
  String get sendSecureLink => 'Sicheren Link per E-Mail senden';

  @override
  String get passwordReset => 'Passwort zurücksetzen';

  @override
  String sendPasswordResetQuestion(String email) {
    return 'Link zum Zurücksetzen des Passworts an $email senden?';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get send => 'Senden';

  @override
  String get passwordResetSent =>
      'E-Mail zum Zurücksetzen des Passworts wurde gesendet.';

  @override
  String emailCouldNotBeSent(String error) {
    return 'E-Mail konnte nicht gesendet werden: $error';
  }

  @override
  String get privacySummary => 'Datenschutzübersicht';

  @override
  String get privacySummarySubtitle => 'Sieh, wie deine Daten verwendet werden';

  @override
  String get privacySummaryBody =>
      'Deine Portfolio- und Transaktionsdaten werden mit deinem Konto gespeichert. Preisalarme werden auf diesem Gerät gespeichert. MyFin Intelligence verwendet deine Daten nur für von dir angeforderte Analysen.';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get ok => 'OK';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountSoon => 'Sichere Datenlöschung folgt in Kürze';

  @override
  String get intelligenceSubtitle => 'KI-Analyse- und Chat-Center';

  @override
  String get aboutApp => 'Über die App';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutQuestion => 'Abmelden?';

  @override
  String get signOutDescription =>
      'Deine Sitzung auf diesem Gerät wird beendet.';

  @override
  String get tryCurrency => 'Türkische Lira';

  @override
  String get usdCurrency => 'US-Dollar';

  @override
  String get eurCurrency => 'Euro';

  @override
  String get loginSubtitle => 'Bei deinem Konto anmelden';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get forgotPassword => 'Passwort vergessen';

  @override
  String get login => 'Anmelden';

  @override
  String get registerPrompt => 'Noch kein Konto? Registrieren';

  @override
  String get fillEmailAndPassword => 'Bitte E-Mail und Passwort eingeben.';

  @override
  String get emailNotVerified =>
      'Deine E-Mail ist noch nicht bestätigt. Wir haben einen neuen Bestätigungslink gesendet; prüfe Posteingang und Spam-Ordner.';

  @override
  String get verificationMayBeDelayed =>
      'Der Link kann einige Minuten benötigen. Nach der Bestätigung kannst du dich anmelden.';

  @override
  String get unexpectedLoginError =>
      'Bei der Anmeldung ist ein unerwarteter Fehler aufgetreten.';

  @override
  String get invalidEmail => 'Die E-Mail-Adresse ist ungültig.';

  @override
  String get userDisabled => 'Dieses Benutzerkonto wurde deaktiviert.';

  @override
  String get wrongCredentials =>
      'E-Mail oder Passwort ist falsch. Nutze den Link unten, wenn du dein Passwort vergessen hast.';

  @override
  String get tooManyAttempts =>
      'Zu viele Versuche. Bitte warte und versuche es erneut.';

  @override
  String get networkError => 'Keine Internetverbindung.';

  @override
  String loginFailed(Object error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get joinMyFin => 'MyFin beitreten';

  @override
  String get registerSubtitle =>
      'Verwalte deine finanzielle Zukunft an einem Ort';

  @override
  String get fullName => 'Vollständiger Name';

  @override
  String get repeatPassword => 'Passwort wiederholen';

  @override
  String get fillAllFields => 'Bitte alle Felder ausfüllen.';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get passwordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen lang sein.';

  @override
  String accountCreated(Object email) {
    return 'Dein Konto wurde erstellt. Bestätige es über den Link an $email. Prüfe auch den Spam-Ordner.';
  }

  @override
  String get unexpectedRegisterError =>
      'Beim Erstellen des Kontos ist ein unerwarteter Fehler aufgetreten.';

  @override
  String get emailAlreadyInUse =>
      'Diese E-Mail-Adresse ist bereits registriert.';

  @override
  String get weakPassword => 'Das Passwort ist zu schwach.';

  @override
  String registerFailed(Object error) {
    return 'Registrierung fehlgeschlagen: $error';
  }

  @override
  String get register => 'Registrieren';

  @override
  String get backToLogin => 'Zurück zur Anmeldung';

  @override
  String get resetYourPassword => 'Passwort zurücksetzen';

  @override
  String get resetPasswordSubtitle =>
      'Wir senden dir einen Link für den erneuten Kontozugriff';

  @override
  String get enterValidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get resetLinkSent =>
      'Link zum Zurücksetzen wurde gesendet. Prüfe Posteingang und Spam-Ordner.';

  @override
  String get tooManyRequests =>
      'Zu viele Anfragen. Bitte warte und versuche es erneut.';

  @override
  String get resetLinkFailed =>
      'Der Link konnte nicht gesendet werden. Prüfe deine E-Mail-Adresse.';

  @override
  String get sendResetLink => 'Link zum Zurücksetzen senden';

  @override
  String get smartInvestmentTracking => 'Intelligente Anlageübersicht';

  @override
  String get portfolioSummary => 'Portfolioübersicht';

  @override
  String get totalPortfolio => 'Gesamtportfolio';

  @override
  String costWithValue(Object value) {
    return 'Kosten: $value';
  }

  @override
  String get financialAssets => 'Finanzvermögen';

  @override
  String get cashManagement => 'Bargeld verwalten';

  @override
  String get investments => 'Anlagen';

  @override
  String get tryCash => 'TRY-Bargeld';

  @override
  String get totalAssets => 'Gesamtvermögen';

  @override
  String get currentValue => 'Aktueller Wert';

  @override
  String get investmentAndCash => 'Anlagen + Bargeld';

  @override
  String get askMyFinAi => 'MyFin AI fragen';

  @override
  String get talkAboutPortfolioOrMarket => 'Über Portfolio oder Markt sprechen';

  @override
  String get aiPoweredPortfolioCenter => 'KI-gestütztes Portfoliozentrum';

  @override
  String get quickPerformance => 'Schnellübersicht';

  @override
  String get detail => 'Details';

  @override
  String get lastSevenDaysPerformance => 'Performance der letzten 7 Tage';

  @override
  String get trend => 'Trend';

  @override
  String get portfolioDistribution => 'Portfolioverteilung';

  @override
  String get portfolioPulse => 'Portfolio-Puls';

  @override
  String get smartInsights => 'Intelligente Einblicke';

  @override
  String get watchlist => 'Beobachtungsliste';

  @override
  String get watch => 'Ansehen';

  @override
  String get transactions => 'Transaktionen';

  @override
  String get all => 'Alle';

  @override
  String get newItem => 'Neu';

  @override
  String get market => 'Markt';

  @override
  String get history => 'Verlauf';

  @override
  String get best => 'Beste';

  @override
  String get weakest => 'Schwächste';

  @override
  String get noData => 'Keine Daten';

  @override
  String get momentum => 'Momentum';

  @override
  String get risk => 'Risiko';

  @override
  String get dailyTrend => 'Tagestendenz';

  @override
  String get positive => 'Positiv';

  @override
  String get low => 'Niedrig';

  @override
  String get waiting => 'Ausstehend';

  @override
  String get distributionNoData => 'Keine Verteilungsdaten';

  @override
  String get distributionNoDataDescription =>
      'Fügen Sie Anlagen hinzu, um die Verteilung zu sehen.';

  @override
  String get portfolioPulseWaiting => 'Portfolio-Puls ausstehend';

  @override
  String get portfolioPulseWaitingDescription =>
      'Fügen Sie Anlagen für eine Portfolioanalyse hinzu.';

  @override
  String get smartInsightsWaiting => 'Einblicke ausstehend';

  @override
  String get smartInsightsWaitingDescription =>
      'Einblicke erscheinen, sobald Portfoliodaten vorliegen.';

  @override
  String get portfolioBalanceStrong => 'Portfolio ist gut ausgewogen';

  @override
  String get portfolioBalanceWatch => 'Portfolioverteilung beobachten';

  @override
  String get highRiskConcentration => 'Hohes Konzentrationsrisiko';

  @override
  String get other => 'Sonstige';

  @override
  String get aiPositiveOutlook => 'Positiver KI-Ausblick';

  @override
  String get aiAttentionAlert => 'KI-Warnhinweis';

  @override
  String get aiBalancedOutlook => 'Ausgewogener KI-Ausblick';

  @override
  String get newTransaction => 'Neue Transaktion';

  @override
  String get transactionHistory => 'Transaktionsverlauf';

  @override
  String get priceAlert => 'Preisalarm';

  @override
  String get liveMarket => 'Live-Markt';

  @override
  String get profitLoss => 'Gewinn / Verlust';

  @override
  String get cost => 'Kosten';

  @override
  String get diversity => 'Diversifikation';

  @override
  String get sector => 'Sektor';

  @override
  String get currency => 'Währung';

  @override
  String get gold => 'Gold';

  @override
  String get stock => 'Aktien';

  @override
  String get foreignCurrency => 'Devisen';

  @override
  String get crypto => 'Krypto';

  @override
  String get current => 'Aktuell';

  @override
  String get reportCreate => 'Bericht erstellen';

  @override
  String get searchAsset => 'Anlage suchen...';

  @override
  String get myFinUserFallback => 'MyFin-Nutzer';

  @override
  String get notSignedIn => 'Nicht angemeldet';

  @override
  String get guestUser => 'Gast';

  @override
  String get myAccountSettings => 'Kontoeinstellungen';

  @override
  String get signIn => 'Anmelden';

  @override
  String get portfolioEmpty => 'Ihr Portfolio ist leer.';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get performanceHistoryBuilding =>
      'Der tatsächliche Performanceverlauf wird aufgebaut.';

  @override
  String get distributionWaiting => 'Verteilungsdaten werden erwartet.';

  @override
  String assetCountDistributionTracked(Object count) {
    return '$count Anlagen • Verteilung überwacht';
  }

  @override
  String get fund => 'Fonds';

  @override
  String get index => 'Index';

  @override
  String get commodity => 'Rohstoff';

  @override
  String get trendChartWaiting => 'Trenddiagramm ausstehend';

  @override
  String get trendChartWaitingDescription =>
      'Nach dem Hinzufügen von Anlagen wird ein 7-Tage-Verlauf erstellt.';

  @override
  String get historyBuilding => 'Verlauf wird aufgebaut';

  @override
  String get directionPositive => 'Positive Entwicklung';

  @override
  String get directionWeakening => 'Entwicklung schwächt sich ab';

  @override
  String get actualSevenDayCloses =>
      'Tatsächliche Portfolioschlusswerte der letzten 7 Tage.';

  @override
  String get firstDailyCloseSaved =>
      'Der erste Tagesschluss wurde gespeichert.';

  @override
  String dominantControlledStrong(Object category) {
    return 'Der Anteil $category ist unter Kontrolle. Der KI-Ausblick ist stark.';
  }

  @override
  String dominantPercentWatch(Object category, Object percent) {
    return 'Der Anteil $category beträgt $percent %. Beobachten Sie die Verteilung regelmäßig.';
  }

  @override
  String get portfolioWatchBalanced =>
      'Das Portfolio ist gut überschaubar. Achten Sie bei neuen Käufen auf Balance.';

  @override
  String dominantCategoryHigh(Object category) {
    return '$category dominiert das Portfolio. Erwägen Sie mehr Diversifikation.';
  }

  @override
  String get portfolioRiskSignalHigh =>
      'Die Risikosignale sind hoch. Prüfen Sie Verteilung und Positionsgrößen.';

  @override
  String aiEvidence(
    Object category,
    Object count,
    Object percent,
    Object score,
  ) {
    return '$category $percent % • $count Anlagen • KI-Wert $score';
  }

  @override
  String actionReduceConcentration(Object category, Object percent) {
    return 'Der Anteil $category beträgt $percent %. Verbessern Sie die Balance bei neuen Käufen.';
  }

  @override
  String get actionKeepDiversification =>
      'Die Verteilung wirkt ausgewogen. Behalten Sie die Diversifikation bei.';

  @override
  String get actionReviewProfitTargets =>
      'Die Gewinnzone ist stark. Prüfen Sie Top-Gewinner und Gewinnziele.';

  @override
  String get actionReviewLossRisk =>
      'Es besteht Verlustdruck. Prüfen Sie Einstand, Stopps und Positionsgrößen.';

  @override
  String get actionWaitForDirection =>
      'Die Performance ist neutral. Beobachten Sie die Marktrichtung noch einige Tage.';

  @override
  String get actionAddAlternatives =>
      'Das Portfolio enthält wenige Anlagen. Weitere Alternativen können das Risiko senken.';

  @override
  String actionCompareWeekly(Object count) {
    return '$count Anlagen werden verfolgt. Vergleichen Sie Änderungen im Wochenchart.';
  }

  @override
  String get strong => 'Stark';

  @override
  String get attention => 'Achtung';

  @override
  String get balanced => 'Ausgewogen';

  @override
  String get aiHealthyMessage =>
      'Das Portfolio zeigt bei Performance und Verteilung gesunde Signale.';

  @override
  String aiConcentrationMessage(Object category) {
    return 'Konzentration und Performance von $category sollten gemeinsam beobachtet werden.';
  }

  @override
  String get aiBalancedMessage =>
      'Es gibt keinen klaren Alarm; Beobachtung und Verteilungskontrolle reichen aus.';

  @override
  String get addFirstAssetForAnalysis =>
      'Fügen Sie Ihre erste Anlage hinzu, damit MyFin Ihr Portfolio analysiert.';

  @override
  String get portfolioConcentrationHighSummary =>
      'Die Portfoliokonzentration ist hoch. Die Diversifikation kann verbessert werden.';

  @override
  String get portfolioHealthySummary =>
      'Das Portfolio wirkt ausgewogen. Die Risikoverteilung ist unter Kontrolle.';

  @override
  String get portfolioMediumSummary =>
      'Das Portfolio ist mäßig ausgewogen. Beobachten Sie größere Konzentrationen.';

  @override
  String get todayFocusReduceConcentration =>
      'Heutiger Fokus: Konzentration senken';

  @override
  String get todayFocusKeepBalance => 'Heutiger Fokus: Balance halten';

  @override
  String get largestShare => 'Größter Anteil';

  @override
  String get whatsOnYourMind => 'Was beschäftigt Sie?';

  @override
  String get riskAnalysis => 'Risikoanalyse';

  @override
  String get reviewDistribution => 'Verteilung prüfen';

  @override
  String get marketAgenda => 'Marktüberblick';

  @override
  String get balancePlan => 'Balanceplan';

  @override
  String get riskAnalysisQuestion =>
      'Erkläre die wichtigsten Risiken in meinem Portfolio und drei Schritte, um sie zu senken.';

  @override
  String get distributionQuestion =>
      'Prüfe meine Portfolioverteilung und nenne Konzentrationen sowie Alternativen zur Balance.';

  @override
  String get marketAgendaQuestion =>
      'Fasse die heutige Marktlage und wichtige Einflüsse auf mein Portfolio zusammen.';

  @override
  String get balancePlanQuestion =>
      'Erstelle einen kurzen priorisierten Plan, um die unausgewogene Verteilung zu verbessern.';

  @override
  String get addFavoriteFromLiveMarket =>
      'Fügen Sie Favoriten über den Live-Markt hinzu.';

  @override
  String get recentTransactionsError =>
      'Die letzten Transaktionen konnten nicht geladen werden.';

  @override
  String get noTransactionsYet => 'Noch keine Transaktionen';

  @override
  String get noTransactionsDescription =>
      'Kauf- und Verkaufstransaktionen erscheinen hier.';

  @override
  String unitsWithDate(Object date, Object quantity) {
    return '$quantity Stück • $date';
  }

  @override
  String get buy => 'Kauf';

  @override
  String get sell => 'Verkauf';

  @override
  String confidencePercent(Object percent) {
    return '$percent % Konfidenz';
  }

  @override
  String get myAssets => 'Meine Anlagen';

  @override
  String get asset => 'Anlage';

  @override
  String get assets => 'Anlagen';

  @override
  String get portfolioAssets => 'Portfolioanlagen';

  @override
  String get pdfReport => 'PDF-Bericht';

  @override
  String get excelReport => 'Excel-Bericht';

  @override
  String get reportDataWaiting =>
      'Portfoliodaten für den Bericht werden geladen.';

  @override
  String get reportCouldNotBeCreated =>
      'Der Bericht konnte nicht erstellt werden.';

  @override
  String get portfolioLoadError =>
      'Beim Laden der Portfoliodaten ist ein Fehler aufgetreten.';

  @override
  String get clear => 'Löschen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get sort => 'Sortieren';

  @override
  String get selectSort => 'Sortierung wählen';

  @override
  String get assetsTitle => 'Anlagen';

  @override
  String get allAssets => 'Alle Anlagen';

  @override
  String get noMatchingAssets => 'Keine passenden Anlagen gefunden.';

  @override
  String get noPortfolioAssets => 'Noch keine Portfolioanlagen vorhanden.';

  @override
  String get noAssetsInCategory => 'Keine Anlagen in dieser Kategorie.';

  @override
  String get quantity => 'Menge';

  @override
  String get livePrice => 'Live-Kurs';

  @override
  String get assetDetails => 'Anlagendetails';

  @override
  String get category => 'Kategorie';

  @override
  String get purchaseDate => 'Kaufdatum';

  @override
  String get unitCost => 'Einstandspreis';

  @override
  String get totalCost => 'Gesamtkosten';

  @override
  String get paymentSource => 'Zahlungsquelle';

  @override
  String get tryCashSource => 'TRY-Bargeld';

  @override
  String get externalSource => 'Externe Quelle';

  @override
  String get unspecified => 'Nicht angegeben';

  @override
  String get viewTransactionHistory => 'Transaktionsverlauf anzeigen';

  @override
  String get dateUnavailable => 'Datum nicht verfügbar';

  @override
  String get marketOpen => 'Markt geöffnet';

  @override
  String get marketClosed => 'Markt geschlossen';

  @override
  String get preMarket => 'Vorbörslich';

  @override
  String get afterHours => 'Nachbörslich';

  @override
  String get alwaysOpen => '24/7 geöffnet';

  @override
  String get marketStatusUnknown => 'Marktstatus unbekannt';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get lastUpdate => 'Letzte Aktualisierung';

  @override
  String get cashTitle => 'TRY-Bargeld';

  @override
  String get availableCash => 'Verfügbares TRY-Bargeld';

  @override
  String get cashDescription =>
      'Von der Anlageperformance getrennt; im Gesamtvermögen enthalten.';

  @override
  String get addMoney => 'Geld einzahlen';

  @override
  String get withdrawMoney => 'Geld abheben';

  @override
  String get cashMovements => 'Bargeldbewegungen';

  @override
  String get deposit => 'Einzahlung';

  @override
  String get withdrawal => 'Auszahlung';

  @override
  String get assetPurchase => 'Anlagenkauf';

  @override
  String get assetSale => 'Anlagenverkauf';

  @override
  String get balanceAdjustment => 'Saldoanpassung';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get enterValidAmount => 'Geben Sie einen gültigen Betrag ein.';

  @override
  String get movementActions => 'Bewegungsaktionen';

  @override
  String get deleteCashMovement => 'Bargeldbewegung löschen';

  @override
  String get deleteCashMovementQuestion =>
      'Diese Bargeldbewegung löschen? Der Saldo wird neu berechnet.';

  @override
  String get cashMovementEdited => 'Bearbeitet';

  @override
  String get editCashMovement => 'Bargeldbewegung bearbeiten';

  @override
  String get addTryCash => 'TRY-Bargeld einzahlen';

  @override
  String get withdrawTryCash => 'TRY-Bargeld abheben';

  @override
  String get amount => 'Betrag';

  @override
  String get optionalNote => 'Notiz (optional)';

  @override
  String get addToBalance => 'Zum Saldo hinzufügen';

  @override
  String get withdrawFromBalance => 'Vom Saldo abheben';

  @override
  String get noCashMovements =>
      'Noch keine Bargeldbewegungen. Erstellen Sie Ihr erstes TRY-Guthaben mit „Geld einzahlen“.';

  @override
  String get mixed => 'Gemischt';

  @override
  String get liveMarketDataLoading => 'Live-Marktdaten werden geladen...';

  @override
  String get livePriceUnavailable =>
      'Für diese Anlage ist noch kein Live-Kurs verfügbar.';

  @override
  String get currencyMismatch =>
      'Kosten und Live-Kurs verwenden unterschiedliche Währungen.';

  @override
  String get priceLoading => 'Kurs wird geladen...';

  @override
  String get noLivePrice => 'Kein Live-Kurs';

  @override
  String get sevenDays => '7 Tage';

  @override
  String get oneMonth => '1 Monat';

  @override
  String get threeMonths => '3 Monate';

  @override
  String get sixMonths => '6 Monate';

  @override
  String get custom => 'Benutzerdefiniert';

  @override
  String get dateRange => 'Datumsbereich wählen';

  @override
  String get start => 'Start';

  @override
  String get end => 'Ende';

  @override
  String get notSelected => 'Nicht ausgewählt';

  @override
  String get applyDateRange => 'Datumsbereich anwenden';

  @override
  String transactionRecordsFound(Object count) {
    return '$count Transaktionen gefunden.';
  }

  @override
  String get noTransactionRecords => 'Keine Transaktionen gefunden.';

  @override
  String get view => 'Anzeigen';

  @override
  String get transactionAmount => 'Transaktionsbetrag';

  @override
  String get unitPrice => 'Stückpreis';

  @override
  String get transactionDate => 'Transaktionsdatum';

  @override
  String get transactionType => 'Transaktionstyp';

  @override
  String get note => 'Notiz';

  @override
  String get editTransaction => 'Transaktion bearbeiten';

  @override
  String get deleteTransaction => 'Transaktion löschen';

  @override
  String get deleteTransactionQuestion =>
      'Diese Transaktion wird dauerhaft gelöscht. Möchten Sie fortfahren?';

  @override
  String get transactionDeleted => 'Transaktion gelöscht.';

  @override
  String get changeHistory => 'Änderungsverlauf';

  @override
  String get lastEdit => 'Letzte Bearbeitung';

  @override
  String get editedWithoutHistory =>
      'Diese Transaktion wurde bearbeitet. Frühere Änderungsdetails wurden nicht gespeichert.';

  @override
  String get previousTransactionVersion => 'Vorherige Transaktionsversion';

  @override
  String get newTransactionVersion => 'Neue Transaktionsversion';

  @override
  String get transactionDetail => 'Transaktionsdetails';

  @override
  String get myPortfolio => 'Mein Portfolio';

  @override
  String get assetSearchLabel => 'Anlage suchen';

  @override
  String get assetSearchHint => 'Z. B. ASELS, USD, Gold...';

  @override
  String get clearAsset => 'Anlage löschen';

  @override
  String get requiredField => 'Dieses Feld ist erforderlich.';

  @override
  String get enterValidNumber => 'Geben Sie eine gültige Zahl ein.';

  @override
  String get salesProceeds => 'Verkaufserlös';

  @override
  String get transferToTryCash => 'In TRY-Bargeld übertragen';

  @override
  String get outsidePortfolio => 'Außerhalb des Portfolios';

  @override
  String get currentTryCash => 'Aktuelles TRY-Bargeld';

  @override
  String get insufficient => 'Nicht ausreichend';

  @override
  String get afterTransaction => 'Danach';

  @override
  String get externalSourceNoCashImpact =>
      'Externe Quelle ausgewählt; TRY-Bargeld bleibt unverändert.';

  @override
  String get calculatingTryEquivalent =>
      'TRY-Gegenwert zum aktuellen Kurs wird berechnet…';

  @override
  String get approximateCashDeduction => 'Ungefährer Abzug vom TRY-Bargeld';

  @override
  String get addNoteHint => 'Notiz hinzufügen...';

  @override
  String get saving => 'Wird gespeichert...';

  @override
  String get transactionSaved => 'Transaktion gespeichert';

  @override
  String get saveTransaction => 'Transaktion speichern';

  @override
  String get transactionCouldNotBeSaved =>
      'Transaktion konnte nicht gespeichert werden';

  @override
  String get selectTransactionDate => 'Transaktionsdatum wählen';

  @override
  String get applyDate => 'Datum übernehmen';

  @override
  String get priceAlerts => 'Preisalarme';

  @override
  String get deleteAlertQuestion => 'Alarm löschen?';

  @override
  String get deleteAlertDescription =>
      'Der Preisalarm für diese Anlage wird entfernt.';

  @override
  String get checkPricesNow => 'Preise jetzt prüfen';

  @override
  String get noPriceAlerts => 'Noch keine Preisalarme';

  @override
  String get noPriceAlertsDescription =>
      'Wählen Sie eine Anlage und erstellen Sie getrennte Alarme für obere und untere Preisniveaus.';

  @override
  String get addFirstAlert => 'Ersten Alarm hinzufügen';

  @override
  String get myAlerts => 'Meine Alarme';

  @override
  String get alertCheckingInfo =>
      'Alarme werden beim Öffnen der App und bei Preisaktualisierungen geprüft. Die kontinuierliche Hintergrundüberwachung wird später per Serverbenachrichtigung aktiviert.';

  @override
  String get addAlert => 'Alarm hinzufügen';

  @override
  String get priceTracking => 'Preisüberwachung';

  @override
  String get activeAlerts => 'aktiv';

  @override
  String get totalAlerts => 'Alarme insgesamt';

  @override
  String get aboveTarget => 'Steigt über';

  @override
  String get belowTarget => 'Fällt unter';

  @override
  String get once => 'Einmalig';

  @override
  String get everyThresholdCrossing =>
      'Bei jeder neuen Schwellenüberschreitung';

  @override
  String get deleteAlert => 'Alarm löschen';

  @override
  String get newPriceAlert => 'Neuer Preisalarm';

  @override
  String get selectAssetFromList => 'Wählen Sie eine Anlage aus der Liste.';

  @override
  String get checkAssetAndTargetPrice => 'Prüfen Sie Anlage und Zielpreis.';

  @override
  String get alertCouldNotBeSaved => 'Alarm konnte nicht gespeichert werden';

  @override
  String get livePriceLoading => 'Live-Preis wird geladen...';

  @override
  String get manualTargetPrice =>
      'Live-Preis nicht verfügbar; Sie können das Ziel manuell eingeben.';

  @override
  String get currentPrice => 'Aktueller Preis';

  @override
  String get targetPrice => 'Zielpreis';

  @override
  String get enterValidTargetPrice => 'Geben Sie einen gültigen Zielpreis ein.';

  @override
  String get notificationFrequency => 'Benachrichtigungshäufigkeit';

  @override
  String get notifyOnceAndDisable =>
      'Einmal benachrichtigen und Alarm deaktivieren';

  @override
  String get notifyEveryCrossing =>
      'Bei jeder neuen Schwellenüberschreitung benachrichtigen';

  @override
  String get saveAlert => 'Alarm speichern';

  @override
  String get categories => 'Kategorien';

  @override
  String get totalCategoryValue => 'Gesamtwert der Kategorie';

  @override
  String get quantityDescending => 'Menge ↓: Absteigend';

  @override
  String get quantityAscending => 'Menge ↑: Aufsteigend';

  @override
  String get costDescending => 'Kosten ↓: Absteigend';

  @override
  String get costAscending => 'Kosten ↑: Aufsteigend';

  @override
  String get liveData => 'Live-Daten';

  @override
  String get catalogReady => 'Katalog verfügbar';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String get marketsMoving => 'Die Märkte sind in Bewegung';

  @override
  String get marketInformationNotice =>
      'Dieser Bildschirm dient nur zur Information. Weitere Anlageinstrumente und Transaktionen finden Sie über die Suche im Transaktionsbereich.';

  @override
  String get dataUpdating => 'Daten werden aktualisiert';

  @override
  String get refreshMarket => 'Markt aktualisieren';

  @override
  String get favorites => 'Favoriten';

  @override
  String get usa => 'USA';

  @override
  String get metal => 'Metalle';

  @override
  String get removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get portfolioAiScore => 'Portfolio-KI-Score';

  @override
  String get attentionRequired => 'Aufmerksamkeit erforderlich';

  @override
  String get good => 'Gut';

  @override
  String get stable => 'Stabil';

  @override
  String get aiStrongMessage =>
      'Die KI bewertet Ihr Portfolio heute als stark.';

  @override
  String get aiImprovementMessage =>
      'Die KI erkennt Verbesserungspotenzial in Ihrem Portfolio.';

  @override
  String get aiRiskMessage =>
      'Die KI erkennt Risiken in Ihrem Portfolio, die Aufmerksamkeit erfordern.';

  @override
  String get reviewPortfolioTogether =>
      'Lassen Sie uns Ihr Portfolio gemeinsam bewerten';

  @override
  String get distributionBalance => 'Verteilungsbalance';

  @override
  String get askAiToBalancePortfolio =>
      'Fragen Sie MyFin AI nach einer besseren Portfoliobalance';

  @override
  String get reduceConcentrationQuestion =>
      'Wie kann ich die Konzentration reduzieren?';

  @override
  String get balancedDistributionQuestion =>
      'Wie sähe eine ausgewogenere Verteilung aus?';

  @override
  String get searchResults => 'Suchergebnisse';

  @override
  String get minimumTwoCharacters =>
      'Geben Sie mindestens 2 Zeichen für die Suche ein.';

  @override
  String get noAssetsToDisplay =>
      'In diesem Bereich sind keine Anlagen verfügbar.';

  @override
  String get marketMood => 'Marktstimmung';

  @override
  String get marketRiskAppetite => 'Globale und lokale Risikobereitschaft';

  @override
  String get marketIndicatorsLoading => 'Marktindikatoren werden geladen...';

  @override
  String get marketBreadth => 'Marktbreite';

  @override
  String get dataConfidence => 'Datenvertrauen';

  @override
  String get coverage => 'Abdeckung';

  @override
  String indicatorCount(int count) {
    return '$count Indikatoren';
  }

  @override
  String get featuredIndicators => 'Wichtige Indikatoren';

  @override
  String get limitedDataNotice =>
      'Die Datenabdeckung ist begrenzt; das Ergebnis ist vorläufig.';

  @override
  String get marketMoodMethod =>
      'Berechnet aus BIST, globalen Indizes, Krypto-, Gold- und Währungssignalen.';

  @override
  String get aiDecision => 'KI-Entscheidung';

  @override
  String get strengths => 'Stärken';

  @override
  String get riskLevel => 'Risikostufe';

  @override
  String get investmentStyle => 'Anlagestil';

  @override
  String get aiTimeline => 'KI-Zeitleiste';

  @override
  String get noTimelineData => 'Noch keine Zeitleistendaten verfügbar.';

  @override
  String get aiRecommendations => 'KI-Empfehlungen';

  @override
  String get noRecommendations => 'Keine Empfehlungen.';

  @override
  String get priceUnavailable => 'Preis nicht verfügbar';

  @override
  String get dataUnavailable => 'Daten nicht verfügbar';

  @override
  String get marketDataLoadError => 'Marktdaten konnten nicht geladen werden.';

  @override
  String anomalousDataExcluded(String indicators) {
    return 'Für $indicators wurden ungewöhnliche Tagesdaten erkannt und von der Bewertung ausgeschlossen.';
  }

  @override
  String get strongRiskAppetite => 'Starke Risikobereitschaft';

  @override
  String get riskAppetite => 'Risikobereitschaft';

  @override
  String get neutral => 'Neutral';

  @override
  String get cautious => 'Vorsichtig';

  @override
  String get riskOff => 'Risikoscheu';

  @override
  String get insufficientData => 'Unzureichende Daten';

  @override
  String get myProfile => 'Mein Profil';

  @override
  String get emailNotFound => 'E-Mail nicht gefunden';

  @override
  String get standardMembership => 'Standardmitgliedschaft';

  @override
  String get personalInformation => 'Persönliche Angaben';

  @override
  String get profileUpdated => 'Deine Profildaten wurden aktualisiert.';

  @override
  String get profileUpdateFailed =>
      'Dein Profil konnte nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get fullNameTooShort =>
      'Der vollständige Name muss mindestens 2 Zeichen enthalten.';

  @override
  String get fullNameTooLong =>
      'Der vollständige Name darf höchstens 60 Zeichen enthalten.';

  @override
  String get emailIdentityDescription =>
      'Deine E-Mail-Adresse wird als Kontoidentität verwendet.';

  @override
  String get newPortfolioProfile => 'Neues Portfolioprofil';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get profileName => 'Profilname';

  @override
  String get profileNameExample => 'z. B. Konto meines Partners';

  @override
  String get icon => 'Symbol';

  @override
  String get color => 'Farbe';

  @override
  String get lockThisProfile => 'Dieses Profil sperren';

  @override
  String get optionalSixDigitPin => 'Optionale 6-stellige PIN';

  @override
  String get sixDigitPin => '6-stellige PIN';

  @override
  String get repeatPin => 'PIN erneut eingeben';

  @override
  String get allowBiometricUnlock => 'Biometrisches Entsperren erlauben';

  @override
  String get pinMustBeSixDigits => 'Die PIN muss 6 Ziffern enthalten.';

  @override
  String get pinsDoNotMatch => 'Die PINs stimmen nicht überein.';

  @override
  String get createProfile => 'Profil erstellen';

  @override
  String get save => 'Speichern';

  @override
  String get portfolioProfilesDescription =>
      'Portfolio, Bargeld, Transaktionen und Analysen jedes Profils sind vollständig getrennt.';

  @override
  String get defaultProfile => 'Standardprofil';

  @override
  String get activeProfileStatus => 'Aktives Profil';

  @override
  String get independentPortfolio => 'Unabhängiges Portfolio';

  @override
  String get profileLock => 'Profilsperre';

  @override
  String get createNewProfile => 'Neues Profil erstellen';

  @override
  String get performanceReport => 'Performancebericht';

  @override
  String get today => 'Heute';

  @override
  String get threeDays => '3 Tage';

  @override
  String get sevenDayRange => '7 Tage';

  @override
  String get oneMonthRange => '1 Monat';

  @override
  String get performanceDateRange => 'Performance-Zeitraum';

  @override
  String reportCreateFailed(String error) {
    return 'Bericht konnte nicht erstellt werden: $error';
  }

  @override
  String rangePerformance(String range) {
    return '$range Performance';
  }

  @override
  String get actualDailyPortfolioCloses =>
      'Tatsächliche tägliche Portfolioschlusswerte.';

  @override
  String get totalProfitLoss => 'Gesamtgewinn / -verlust';

  @override
  String get returnRate => 'Rendite';

  @override
  String get netCapitalMovement => 'Nettokapitalbewegung';

  @override
  String get trackedAssets => 'Beobachtete Anlagen';

  @override
  String get smartFinanceChat => 'Intelligenter Finanzchat';

  @override
  String get smartFinanceChatDescription =>
      'Analysiere dein Portfolio, erkenne Risiken, vereinfache Marktentwicklungen und triff fundiertere Entscheidungen.';

  @override
  String get scanPortfolioNews => 'Portfolio-Nachrichten durchsuchen';

  @override
  String get tapToAsk => 'Zum Fragen tippen';

  @override
  String get distributionChart => 'Verteilungsdiagramm';

  @override
  String get profitLossChart => 'Gewinn-/Verlustdiagramm';

  @override
  String get askMyFinAiHint => 'MyFin AI fragen...';

  @override
  String get profitLossDetail => 'Gewinn-/Verlustdetails';

  @override
  String get portfolioDataUnavailable =>
      'Portfoliodaten konnten nicht geladen werden.';

  @override
  String get noAssetsForPerformance =>
      'Es sind keine Vermögenswerte mit anzeigbarer Performance vorhanden.';

  @override
  String get winners => 'Gewinner';

  @override
  String get losers => 'Verlierer';

  @override
  String get assetPerformance => 'Wertentwicklung';

  @override
  String get price => 'Preis';

  @override
  String get sortHighestToLowest => 'Absteigend';

  @override
  String get sortLowestToHighest => 'Aufsteigend';

  @override
  String get noAssetsForFilter =>
      'Keine Vermögenswerte entsprechen diesem Filter.';

  @override
  String currentPortfolioValue(String value) {
    return 'Aktueller Portfoliowert $value';
  }

  @override
  String get edited => 'Bearbeitet';

  @override
  String profileSaveFailed(String error) {
    return 'Profil konnte nicht gespeichert werden: $error';
  }

  @override
  String deleteProfileQuestion(String name) {
    return '$name löschen?';
  }

  @override
  String get deleteProfileWarning =>
      'Portfolio, Transaktionen, Bargeld und Verlaufsdaten dieses Profils werden gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get deleteProfile => 'Profil löschen';

  @override
  String profileLockTitle(String name) {
    return 'Profilsperre für $name';
  }

  @override
  String get profileLockDescription =>
      'Sie können die PIN ändern oder die Sperre dieses Profils entfernen.';

  @override
  String get forgotPin => 'PIN vergessen';

  @override
  String get removeLock => 'Sperre entfernen';

  @override
  String get changePin => 'PIN ändern';

  @override
  String get profileLockRemoved => 'Profilsperre entfernt.';

  @override
  String get setNewPin => 'Neue PIN festlegen';

  @override
  String get addProfileLock => 'Profilsperre hinzufügen';

  @override
  String setPinForProfile(String name) {
    return 'Legen Sie eine 6-stellige PIN für $name fest.';
  }

  @override
  String get saveLock => 'Sperre speichern';

  @override
  String get profileLockEnabled => 'Profilsperre aktiviert.';

  @override
  String profileLocked(String name) {
    return '$name ist gesperrt';
  }

  @override
  String get invalidPin => 'Falsche PIN.';

  @override
  String get profilePin => 'Profil-PIN';

  @override
  String get unlockProfile => 'Profil öffnen';

  @override
  String get resetPin => 'PIN zurücksetzen';

  @override
  String quantityWithUnit(String quantity) {
    return '$quantity Einheiten';
  }

  @override
  String get couldNotCalculate => 'Berechnung nicht möglich';

  @override
  String get contactUs => 'Kontakt';

  @override
  String get contactSettingsSubtitle =>
      'Sende uns eine Frage, Idee oder ein Problem';

  @override
  String get contactTitle => 'Wie können wir helfen?';

  @override
  String get contactDescription =>
      'Sende deine Nachricht sicher an unser Team. Wir antworten an die unten angegebene E-Mail-Adresse.';

  @override
  String get contactReplyEmail => 'Antwort-E-Mail';

  @override
  String get contactSubject => 'Betreff';

  @override
  String get contactCategoryFeedback => 'Allgemeines Feedback';

  @override
  String get contactCategoryTechnical => 'Technisches Problem';

  @override
  String get contactCategoryAccount => 'Konto und Sicherheit';

  @override
  String get contactCategorySuggestion => 'Vorschlag oder Funktionswunsch';

  @override
  String get contactMessage => 'Deine Nachricht';

  @override
  String get contactNameRequired => 'Bitte gib deinen vollständigen Namen ein.';

  @override
  String get contactMessageRequired =>
      'Die Nachricht muss mindestens 10 Zeichen lang sein.';

  @override
  String get contactPrivacyNote =>
      'Deine Kontaktdaten werden nur zur Beantwortung dieser Anfrage verwendet. Die Empfängeradresse bleibt aus Sicherheitsgründen verborgen.';

  @override
  String get contactSend => 'Nachricht senden';

  @override
  String get contactSending => 'Wird gesendet...';

  @override
  String get contactSent =>
      'Deine Nachricht ist angekommen. Wir melden uns in Kürze.';

  @override
  String get contactSendFailed =>
      'Die Nachricht konnte nicht gesendet werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get contactServiceUnavailable =>
      'Der Kontaktdienst ist noch nicht aktiviert. Bitte versuche es später erneut.';

  @override
  String get contactRateLimited =>
      'Bitte warte eine Minute, bevor du eine weitere Nachricht sendest.';

  @override
  String get exploreDemo => 'Mit einem Beispielportfolio ansehen';

  @override
  String get demoStartFailed =>
      'Die Demo konnte nicht gestartet werden. Bitte versuche es erneut.';

  @override
  String get demoSaveTitle =>
      'Du kannst jetzt dein eigenes Portfolio erstellen';

  @override
  String get demoSaveDescription =>
      'Erstelle ein kostenloses Konto, um Transaktionen sicher zu speichern und geräteübergreifend zu synchronisieren.';

  @override
  String get demoCreateAccount => 'Kostenloses Konto erstellen';

  @override
  String get demoPortfolioBanner => 'Du siehst das Demo-Portfolio';

  @override
  String get deleteAccountQuestion => 'Konto dauerhaft löschen?';

  @override
  String get deleteAccountWarning =>
      'Portfolios, Transaktionen, Kontobewegungen, Profile und Konto werden dauerhaft gelöscht. Gib SİL ein, um fortzufahren.';

  @override
  String get deleteAccountConfirmation => 'Zur Bestätigung SİL eingeben';

  @override
  String get deleteAccountSubtitle => 'Konto und alle Daten dauerhaft löschen';

  @override
  String get deletingAccount => 'Konto und Daten werden gelöscht...';

  @override
  String get deleteAccountFailed =>
      'Das Konto konnte nicht gelöscht werden. Bitte versuche es später erneut.';

  @override
  String get premiumTitle => 'MyFin Premium';

  @override
  String get premiumSubtitle =>
      'Verfolge dein Portfolio ohne Limits und nutze erweiterte Analysen und mehr KI.';

  @override
  String get premiumMonthly => 'Monatlich';

  @override
  String get premiumYearly => 'Jährlich';

  @override
  String get premiumMonthlyPrice => '4,99 € / Monat';

  @override
  String get premiumYearlyPrice => '39,99 € / Jahr';

  @override
  String get premiumYearlySaving => 'Vorteilspreis im Jahresabo';

  @override
  String get premiumSubscribe => 'Premium freischalten';

  @override
  String get premiumRestore => 'Käufe wiederherstellen';

  @override
  String get premiumComingSoon => 'Die Store-Abonnements werden vorbereitet.';

  @override
  String get premiumProcessing => 'Wird verarbeitet...';

  @override
  String get premiumSignInRequired =>
      'Melde dich bei deinem kostenlosen Konto an oder erstelle eines, um Premium zu kaufen.';

  @override
  String get premiumPurchaseSuccess =>
      'Deine Premium-Mitgliedschaft ist jetzt aktiv.';

  @override
  String get premiumActive => 'Premium aktiv';

  @override
  String get premiumActiveSubtitle =>
      'Alle Premium-Funktionen sind für dein Konto aktiv.';

  @override
  String get premiumPurchaseCancelled => 'Der Kauf wurde abgebrochen.';

  @override
  String get premiumPurchaseFailed =>
      'Der Kauf konnte nicht abgeschlossen werden. Bitte versuche es erneut.';

  @override
  String get premiumRestoreSuccess =>
      'Dein Premium-Kauf wurde wiederhergestellt.';

  @override
  String get premiumRestoreEmpty =>
      'Für dieses Apple-Konto wurde kein aktiver Kauf gefunden.';

  @override
  String get premiumFeatureAssets => 'Unbegrenzte aktive Anlagen';

  @override
  String get premiumFeatureProfiles => '5 separate Portfolioprofile';

  @override
  String get premiumFeatureAi => '60 KI-Credits pro Monat';

  @override
  String get premiumFeatureReports => 'PDF- und Excel-Berichte';

  @override
  String get premiumFeatureAlerts => '20 Preisalarme';

  @override
  String get premiumRequiredTitle => 'Diese Funktion ist in Premium enthalten';

  @override
  String get premiumAssetLimit =>
      'Im kostenlosen Plan sind bis zu 10 aktive Anlagen möglich.';

  @override
  String get premiumProfileLimit =>
      'Im kostenlosen Plan ist ein Portfolioprofil möglich.';

  @override
  String get premiumAlertLimit =>
      'Im kostenlosen Plan sind bis zu 3 Preisalarme möglich.';

  @override
  String get premiumReportRequired =>
      'Wechsle zu Premium, um PDF- oder Excel-Berichte zu exportieren.';

  @override
  String aiCreditsRemaining(int count) {
    return 'Diesen Monat verbleiben $count KI-Credits';
  }
}
