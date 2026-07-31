import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

enum RevenueCatPurchaseStatus { purchased, cancelled, entitlementNotActive }

class LocalizedStorePrice {
  const LocalizedStorePrice({
    required this.displayPrice,
    required this.currencyCode,
  });

  final String displayPrice;
  final String currencyCode;
}

class RevenueCatService {
  RevenueCatService._();

  static final instance = RevenueCatService._();
  static const entitlementIdentifier = 'premium';

  final ValueNotifier<bool> premiumActive = ValueNotifier(false);
  final ValueNotifier<Offering?> currentOffering = ValueNotifier(null);
  final ValueNotifier<Map<String, LocalizedStorePrice>> localizedPrices =
      ValueNotifier({});
  static const _storePriceChannel = MethodChannel(
    'com.mobile.myfin/store_prices',
  );

  StreamSubscription<User?>? _authSubscription;
  bool _configured = false;
  String? _identifiedUserId;
  Future<void>? _initializing;

  bool get isConfigured => _configured;
  Package? get monthlyPackage => currentOffering.value?.monthly;
  Package? get yearlyPackage => currentOffering.value?.annual;

  Future<void> initialize() {
    return _initializing ??= _initialize().whenComplete(
      () => _initializing = null,
    );
  }

  Future<void> _initialize() async {
    if (_configured) return;

    final apiKey = switch (defaultTargetPlatform) {
      TargetPlatform.iOS ||
      TargetPlatform.macOS => dotenv.env['REVENUECAT_IOS_API_KEY']?.trim(),
      TargetPlatform.android =>
        dotenv.env['REVENUECAT_ANDROID_API_KEY']?.trim(),
      _ => null,
    };
    if (apiKey == null || apiKey.isEmpty) {
      debugPrint(
        'RevenueCat: Bu platform için public API anahtarı bulunamadı.',
      );
      return;
    }

    if (kDebugMode) await Purchases.setLogLevel(LogLevel.debug);

    final userId = _purchasableUserId(FirebaseAuth.instance.currentUser);
    final configuration = PurchasesConfiguration(apiKey)..appUserID = userId;
    await Purchases.configure(configuration);
    _configured = true;
    _identifiedUserId = userId;
    Purchases.addCustomerInfoUpdateListener(_handleCustomerInfo);
    _authSubscription ??= FirebaseAuth.instance.authStateChanges().listen(
      _handleAuthChange,
    );

    await Future.wait([loadOffering(), refreshCustomerInfo()]);
  }

  Future<void> _handleAuthChange(User? user) async {
    if (!_configured) return;
    final userId = _purchasableUserId(user);
    if (userId == _identifiedUserId) return;
    try {
      if (userId == null) {
        if (_identifiedUserId != null) {
          _handleCustomerInfo(await Purchases.logOut());
        }
      } else {
        final result = await Purchases.logIn(userId);
        _handleCustomerInfo(result.customerInfo);
      }
      _identifiedUserId = userId;
    } catch (error) {
      debugPrint('RevenueCat kullanıcı eşleştirme hatası: $error');
    }
  }

  String? _purchasableUserId(User? user) {
    if (user == null || user.isAnonymous) return null;
    return user.uid;
  }

  Future<Offering?> loadOffering() async {
    if (!_configured) return null;
    try {
      final offerings = await Purchases.getOfferings();
      currentOffering.value =
          offerings.current ?? offerings.getOffering('default');
      await _loadLocalizedStorePrices(currentOffering.value);
      return currentOffering.value;
    } catch (error) {
      debugPrint('RevenueCat ürünleri yüklenemedi: $error');
      return currentOffering.value;
    }
  }

  Future<void> _loadLocalizedStorePrices(Offering? offering) async {
    if (defaultTargetPlatform != TargetPlatform.iOS || offering == null) return;
    final productIds = <String>{
      if (offering.monthly != null) offering.monthly!.storeProduct.identifier,
      if (offering.annual != null) offering.annual!.storeProduct.identifier,
    };
    if (productIds.isEmpty) return;

    try {
      final response = await _storePriceChannel
          .invokeMapMethod<String, dynamic>('getLocalizedPrices', {
            'productIds': productIds.toList(),
          });
      if (response != null && response.isNotEmpty) {
        final prices = <String, LocalizedStorePrice>{};
        for (final entry in response.entries) {
          final value = entry.value;
          if (value is! Map) continue;
          final displayPrice = value['displayPrice'];
          final currencyCode = value['currencyCode'];
          if (displayPrice is String && currencyCode is String) {
            prices[entry.key] = LocalizedStorePrice(
              displayPrice: displayPrice,
              currencyCode: currencyCode,
            );
          }
        }
        if (prices.isNotEmpty) {
          localizedPrices.value = Map.unmodifiable(prices);
        }
      }
    } on PlatformException catch (error) {
      debugPrint('StoreKit yerel fiyatları alınamadı: ${error.message}');
    } on MissingPluginException {
      // Android ve eski istemciler RevenueCat fiyatını kullanmaya devam eder.
    }
  }

  LocalizedStorePrice? localizedPriceFor(Package? package) {
    if (package == null) return null;
    return localizedPrices.value[package.storeProduct.identifier];
  }

  Future<bool> refreshCustomerInfo() async {
    if (!_configured) return false;
    try {
      _handleCustomerInfo(await Purchases.getCustomerInfo());
    } catch (error) {
      debugPrint('RevenueCat müşteri bilgisi alınamadı: $error');
    }
    return premiumActive.value;
  }

  Future<RevenueCatPurchaseStatus> purchase({required bool yearly}) async {
    if (!_configured) throw StateError('RevenueCat yapılandırılmadı.');
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      throw StateError('Premium satın almak için kalıcı hesap gerekir.');
    }

    await _handleAuthChange(user);
    if ((yearly ? yearlyPackage : monthlyPackage) == null) {
      await loadOffering();
    }
    final selectedPackage = yearly ? yearlyPackage : monthlyPackage;
    if (selectedPackage == null) {
      throw StateError('Seçilen abonelik ürünü bulunamadı.');
    }

    try {
      final result = await Purchases.purchase(
        PurchaseParams.package(selectedPackage),
      );
      _handleCustomerInfo(result.customerInfo);
      return premiumActive.value
          ? RevenueCatPurchaseStatus.purchased
          : RevenueCatPurchaseStatus.entitlementNotActive;
    } on PlatformException catch (error) {
      if (PurchasesErrorHelper.getErrorCode(error) ==
          PurchasesErrorCode.purchaseCancelledError) {
        return RevenueCatPurchaseStatus.cancelled;
      }
      rethrow;
    }
  }

  Future<bool> restorePurchases() async {
    if (!_configured) throw StateError('RevenueCat yapılandırılmadı.');
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.isAnonymous) {
      throw StateError(
        'Satın alımları geri yüklemek için kalıcı hesap gerekir.',
      );
    }
    await _handleAuthChange(user);
    _handleCustomerInfo(await Purchases.restorePurchases());
    return premiumActive.value;
  }

  void _handleCustomerInfo(CustomerInfo info) {
    premiumActive.value =
        info.entitlements.active[entitlementIdentifier]?.isActive == true;
  }
}
