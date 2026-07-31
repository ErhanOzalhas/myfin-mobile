class SubscriptionPlan {
  const SubscriptionPlan({
    required this.tier,
    required this.isPremium,
    required this.aiCreditsLimit,
    required this.aiCreditsUsed,
    required this.aiCreditsRemaining,
    required this.period,
    required this.activeAssetLimit,
    required this.portfolioProfileLimit,
    required this.priceAlertLimit,
    this.premiumExpiresAt,
  });

  const SubscriptionPlan.free()
    : tier = 'free',
      isPremium = false,
      aiCreditsLimit = 3,
      aiCreditsUsed = 0,
      aiCreditsRemaining = 3,
      period = '',
      activeAssetLimit = 10,
      portfolioProfileLimit = 1,
      priceAlertLimit = 3,
      premiumExpiresAt = null;

  final String tier;
  final bool isPremium;
  final int aiCreditsLimit;
  final int aiCreditsUsed;
  final int aiCreditsRemaining;
  final String period;
  final int? activeAssetLimit;
  final int portfolioProfileLimit;
  final int priceAlertLimit;
  final DateTime? premiumExpiresAt;

  factory SubscriptionPlan.fromMap(Map<String, dynamic> map) {
    final limits = Map<String, dynamic>.from(map['limits'] as Map? ?? const {});
    return SubscriptionPlan(
      tier: (map['tier'] ?? 'free').toString(),
      isPremium: map['isPremium'] == true,
      aiCreditsLimit: _asInt(map['aiCreditsLimit'], fallback: 3),
      aiCreditsUsed: _asInt(map['aiCreditsUsed']),
      aiCreditsRemaining: _asInt(map['aiCreditsRemaining'], fallback: 3),
      period: (map['period'] ?? '').toString(),
      activeAssetLimit: limits['activeAssets'] == null
          ? null
          : _asInt(limits['activeAssets'], fallback: 10),
      portfolioProfileLimit: _asInt(limits['portfolioProfiles'], fallback: 1),
      priceAlertLimit: _asInt(limits['priceAlerts'], fallback: 3),
      premiumExpiresAt: DateTime.tryParse(
        (map['premiumExpiresAt'] ?? '').toString(),
      ),
    );
  }

  static int _asInt(dynamic value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
