import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/subscription_plan.dart';
import 'revenue_cat_service.dart';

class SubscriptionService {
  SubscriptionService._();

  static final instance = SubscriptionService._();

  final ValueNotifier<SubscriptionPlan> plan = ValueNotifier(
    const SubscriptionPlan.free(),
  );
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(
    region: 'europe-west1',
  );

  String? _loadedUserId;
  Future<SubscriptionPlan>? _loading;

  SubscriptionPlan get current => plan.value;

  Future<SubscriptionPlan> refresh({bool force = false}) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      _loadedUserId = user?.uid;
      plan.value = const SubscriptionPlan.free();
      return Future.value(plan.value);
    }
    if (!force && _loadedUserId == user.uid && _loading == null) {
      return Future.value(plan.value);
    }
    return _loading ??= _load(user.uid).whenComplete(() => _loading = null);
  }

  Future<SubscriptionPlan> _load(String uid) async {
    try {
      final callable = _functions.httpsCallable('myFinPlanStatus');
      final result = await callable.call<Map<String, dynamic>>();
      final backendPlan = SubscriptionPlan.fromMap(result.data);
      final storePremium = await RevenueCatService.instance
          .refreshCustomerInfo();
      final loaded = storePremium && !backendPlan.isPremium
          ? _withStorePremium(backendPlan)
          : backendPlan;
      _loadedUserId = uid;
      plan.value = loaded;
      return loaded;
    } catch (error) {
      debugPrint('PLAN STATUS ERROR: $error');
      return plan.value;
    }
  }

  SubscriptionPlan _withStorePremium(SubscriptionPlan backendPlan) {
    return SubscriptionPlan(
      tier: 'premium',
      isPremium: true,
      aiCreditsLimit: 60,
      aiCreditsUsed: backendPlan.aiCreditsUsed,
      aiCreditsRemaining: (60 - backendPlan.aiCreditsUsed).clamp(0, 60),
      period: backendPlan.period,
      activeAssetLimit: null,
      portfolioProfileLimit: 5,
      priceAlertLimit: 20,
      premiumExpiresAt: backendPlan.premiumExpiresAt,
    );
  }

  void updateAiCredits({
    required int used,
    required int remaining,
    required int limit,
  }) {
    final currentPlan = plan.value;
    plan.value = SubscriptionPlan(
      tier: currentPlan.tier,
      isPremium: currentPlan.isPremium,
      aiCreditsLimit: limit,
      aiCreditsUsed: used,
      aiCreditsRemaining: remaining,
      period: currentPlan.period,
      activeAssetLimit: currentPlan.activeAssetLimit,
      portfolioProfileLimit: currentPlan.portfolioProfileLimit,
      priceAlertLimit: currentPlan.priceAlertLimit,
      premiumExpiresAt: currentPlan.premiumExpiresAt,
    );
  }

  void reset() {
    _loadedUserId = null;
    _loading = null;
    plan.value = const SubscriptionPlan.free();
  }
}
