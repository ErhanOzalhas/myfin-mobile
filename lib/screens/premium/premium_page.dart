import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/revenue_cat_service.dart';
import '../../services/subscription_service.dart';
import '../../widgets/navigation/myfin_back_button.dart';

class PremiumPage extends StatefulWidget {
  const PremiumPage({super.key, this.reason});

  final String? reason;

  @override
  State<PremiumPage> createState() => _PremiumPageState();
}

class _PremiumPageState extends State<PremiumPage> {
  bool _yearly = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    RevenueCatService.instance.loadOffering();
  }

  Future<void> _subscribe() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      _showMessage(context.l10n.premiumSignInRequired);
      return;
    }
    setState(() => _busy = true);
    try {
      final status = await RevenueCatService.instance.purchase(yearly: _yearly);
      if (!mounted) return;
      if (status == RevenueCatPurchaseStatus.cancelled) {
        _showMessage(context.l10n.premiumPurchaseCancelled);
        return;
      }
      if (status == RevenueCatPurchaseStatus.purchased) {
        await SubscriptionService.instance.refresh(force: true);
        if (mounted) {
          Navigator.of(context).pop();
        }
      } else {
        _showMessage(context.l10n.premiumPurchaseFailed);
      }
    } catch (error) {
      debugPrint('Premium satın alma hatası: $error');
      if (mounted) _showMessage(context.l10n.premiumPurchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      _showMessage(context.l10n.premiumSignInRequired);
      return;
    }
    setState(() => _busy = true);
    try {
      final restored = await RevenueCatService.instance.restorePurchases();
      if (restored) {
        await SubscriptionService.instance.refresh(force: true);
      }
      if (mounted) {
        _showMessage(
          restored
              ? context.l10n.premiumRestoreSuccess
              : context.l10n.premiumRestoreEmpty,
        );
      }
    } catch (error) {
      debugPrint('Premium geri yükleme hatası: $error');
      if (mounted) _showMessage(context.l10n.premiumPurchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final features = [
      context.l10n.premiumFeatureAssets,
      context.l10n.premiumFeatureProfiles,
      context.l10n.premiumFeatureAi,
      context.l10n.premiumFeatureReports,
      context.l10n.premiumFeatureAlerts,
    ];
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(context.l10n.premiumTitle),
      ),
      body: ValueListenableBuilder(
        valueListenable: SubscriptionService.instance.plan,
        builder: (context, plan, _) {
          if (plan.isPremium) {
            return SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
                children: [
                  _premiumHero(context),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF8EF),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFF9DDEB5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          color: Color(0xFF16A34A),
                          size: 34,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.premiumActive,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF166534),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                context.l10n.premiumActiveSubtitle,
                                style: const TextStyle(
                                  color: Color(0xFF3F6D50),
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  for (final feature in features)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF16A34A),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          }
          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
              children: [
                _premiumHero(context),
                const SizedBox(height: 20),
                for (final feature in features)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF16A34A),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            feature,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                SegmentedButton<bool>(
                  segments: [
                    ButtonSegment(
                      value: false,
                      label: Text(context.l10n.premiumMonthly),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text(context.l10n.premiumYearly),
                    ),
                  ],
                  selected: {_yearly},
                  onSelectionChanged: (selection) {
                    setState(() => _yearly = selection.first);
                  },
                ),
                const SizedBox(height: 14),
                ValueListenableBuilder(
                  valueListenable: RevenueCatService.instance.localizedPrices,
                  builder: (context, _, _) => ValueListenableBuilder(
                    valueListenable: RevenueCatService.instance.currentOffering,
                    builder: (context, offering, _) {
                      final package = _yearly
                          ? offering?.annual
                          : offering?.monthly;
                      final fallbackPrice = _yearly
                          ? context.l10n.premiumYearlyPrice
                          : context.l10n.premiumMonthlyPrice;
                      final storePrice = RevenueCatService.instance
                          .localizedPriceFor(package);
                      final isTurkish =
                          Localizations.localeOf(
                            context,
                          ).languageCode.toLowerCase() ==
                          'tr';
                      final price = isTurkish
                          ? switch (storePrice?.currencyCode.toUpperCase()) {
                              'TRY' => storePrice!.displayPrice,
                              _
                                  when package?.storeProduct.currencyCode
                                          .toUpperCase() ==
                                      'TRY' =>
                                package!.storeProduct.priceString,
                              _ => fallbackPrice,
                            }
                          : storePrice?.displayPrice ??
                                package?.storeProduct.priceString ??
                                fallbackPrice;
                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: const Color(0xFFDDE7F0)),
                        ),
                        child: Column(
                          children: [
                            Text(
                              price,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            if (_yearly) ...[
                              const SizedBox(height: 5),
                              Text(
                                context.l10n.premiumYearlySaving,
                                style: const TextStyle(
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _busy ? null : _subscribe,
                  icon: _busy
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.workspace_premium_rounded),
                  label: Text(
                    _busy
                        ? context.l10n.premiumProcessing
                        : context.l10n.premiumSubscribe,
                  ),
                ),
                TextButton(
                  onPressed: _busy ? null : _restore,
                  child: Text(context.l10n.premiumRestore),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _premiumHero(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF063B5C), Color(0xFF008DB9)],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            color: Color(0xFFFFD166),
            size: 58,
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.premiumTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.reason ?? context.l10n.premiumSubtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFD8F1FA), height: 1.45),
          ),
        ],
      ),
    );
  }
}
