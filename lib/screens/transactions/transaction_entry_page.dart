import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:myfin_mobile/widgets/profile/active_profile_bar.dart';
import 'package:flutter/services.dart';
import 'package:myfin_mobile/widgets/navigation/myfin_back_button.dart';

import '../../l10n/l10n.dart';
import '../../auth/demo_conversion_page.dart';
import '../../models/portfolio_item.dart';
import '../../models/cash_movement.dart';
import '../../repositories/portfolio_repository.dart';
import '../../repositories/cash_repository.dart';
import '../../services/market/models/asset_category.dart';
import '../../services/market/registry/asset_info.dart';
import '../../services/market/market_service.dart';
import '../../services/market/currency_conversion_service.dart';
import '../../services/market/registry/asset_registry.dart';
import '../../services/market/search/coingecko_coin_index.dart';
import '../../services/market/search/unified_asset_search_service.dart';
import '../../services/portfolio_rebuild_service.dart';
import '../../services/subscription_service.dart';
import '../../utils/myfin_formatters.dart';
import '../../utils/premium_gate.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';
import '../../utils/no_animation_route.dart';
import '../portfolio/portfolio_page.dart';

import 'transaction_history_page.dart';

class TransactionEntryPage extends StatefulWidget {
  final bool showBottomNav;
  final String? transactionId;
  final Map<String, dynamic>? transactionData;
  final String? formattedDate;
  final AssetInfo? initialAsset;
  final double? initialPrice;

  const TransactionEntryPage({
    super.key,
    this.showBottomNav = true,
    this.transactionId,
    this.transactionData,
    this.formattedDate,
    this.initialAsset,
    this.initialPrice,
  });

  bool get isEdit => transactionId != null && transactionData != null;

  @override
  State<TransactionEntryPage> createState() => _TransactionEntryPageState();
}

class _TransactionEntryPageState extends State<TransactionEntryPage> {
  final _formKey = GlobalKey<FormState>();
  final _symbolController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _assetSearchController = TextEditingController();
  final _noteController = TextEditingController();
  final _assetSearchFocusNode = FocusNode();
  final _quantityFocusNode = FocusNode();
  final _priceFocusNode = FocusNode();
  final _remoteAssetSearch = UnifiedAssetSearchService();
  List<AssetInfo> _suggestions = const [];
  AssetInfo? _selectedAsset;
  bool _isLoadingLivePrice = false;
  String? _livePriceMessage;
  int _searchRequestId = 0;
  Timer? _searchDebounce;
  bool _isSearching = false;
  bool _isSaving = false;
  bool _isSaved = false;

  String _assetName = '';
  String _assetType = 'Hisse';
  String _transactionType = 'Alış';
  String _currency = 'TRY';
  String _cashFlowMode = 'external';
  DateTime _transactionDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _assetSearchController.addListener(_handleFormChanged);
    _quantityController.addListener(_handleFormChanged);
    _priceController.addListener(_handleFormChanged);
    _assetSearchFocusNode.addListener(_handleAssetSearchFocusChanged);
    _quantityFocusNode.addListener(_handleQuantityFocusChanged);
    _priceFocusNode.addListener(_handlePriceFocusChanged);

    final data = widget.transactionData;
    if (data == null) {
      final asset = widget.initialAsset;
      if (asset != null) {
        _selectedAsset = asset;
        _symbolController.text = asset.symbol;
        _assetSearchController.text = '${asset.symbol} • ${asset.name}';
        _assetName = asset.name;
        _assetType = _assetTypeFor(asset);
        _currency = asset.currency;

        final initialPrice = widget.initialPrice;
        if (initialPrice != null && initialPrice > 0) {
          _priceController.text = _formatPriceInput(initialPrice);
          _livePriceMessage =
              'Canlı fiyat: ${formatCurrency(initialPrice, asset.currency)}';
        }
      }
      return;
    }

    final symbol = (data['symbol'] ?? '').toString();
    final assetName = (data['assetName'] ?? '').toString();
    final type = (data['type'] ?? 'Alış').toString();
    final quantity = (data['quantity'] as num?)?.toDouble() ?? 0;
    final price = (data['price'] as num?)?.toDouble() ?? 0;
    final currency = (data['currency'] ?? 'TRY').toString();
    final note = (data['note'] ?? '').toString();

    _transactionType = type;
    _cashFlowMode = (data['cashFlowMode'] ?? 'external').toString();
    _currency = currency;
    _assetName = assetName;
    _assetType = (data['assetType'] ?? _assetType).toString();
    _symbolController.text = symbol;
    _selectedAsset = AssetRegistry.find(symbol);
    _assetSearchController.text = assetName.isEmpty || assetName == symbol
        ? symbol
        : '$symbol • $assetName';
    _quantityController.text = formatQuantity(quantity);
    _priceController.text = _formatPriceInput(price);
    _noteController.text = note;

    final rawDate = data['transactionDate'];
    if (rawDate is Timestamp) {
      _transactionDate = rawDate.toDate();
    }
  }

  @override
  void dispose() {
    _assetSearchController.removeListener(_handleFormChanged);
    _quantityController.removeListener(_handleFormChanged);
    _priceController.removeListener(_handleFormChanged);
    _searchDebounce?.cancel();
    _assetSearchFocusNode.removeListener(_handleAssetSearchFocusChanged);
    _quantityFocusNode.removeListener(_handleQuantityFocusChanged);
    _priceFocusNode.removeListener(_handlePriceFocusChanged);
    _assetSearchFocusNode.dispose();
    _quantityFocusNode.dispose();
    _priceFocusNode.dispose();
    _assetSearchController.dispose();
    _symbolController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _noteController.dispose();
    _remoteAssetSearch.close();
    super.dispose();
  }

  void _handleFormChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _handleAssetSearchFocusChanged() {
    if (!_assetSearchFocusNode.hasFocus || _selectedAsset == null) return;
    _clearSelectedAsset(keepFocus: true);
  }

  void _handleQuantityFocusChanged() {
    if (_quantityFocusNode.hasFocus) return;
    _quantityController.text = _formatQuantityText(_quantityController.text);
  }

  void _handlePriceFocusChanged() {
    if (_priceFocusNode.hasFocus) return;
    _priceController.text = _formatCurrencyText(_priceController.text);
  }

  bool get _isFormReady {
    return _assetSearchController.text.trim().isNotEmpty &&
        _parseDouble(_quantityController.text) > 0 &&
        _parseDouble(_priceController.text) > 0;
  }

  void _resetForm() {
    _symbolController.clear();
    _quantityController.clear();
    _priceController.clear();
    _assetSearchController.clear();
    _noteController.clear();

    setState(() {
      _suggestions = const [];
      _selectedAsset = null;
      _isSearching = false;
      _isSaving = false;
      _isSaved = false;
      _assetName = '';
      _assetType = 'Hisse';
      _transactionType = 'Alış';
      _currency = 'TRY';
      _cashFlowMode = 'external';
      _transactionDate = DateTime.now();
    });
  }

  Future<void> _goBack() async {
    FocusScope.of(context).unfocus();
    if (!mounted) return;

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    try {
      await navigator.pushNamedAndRemoveUntil('/', (route) => false);
    } catch (_) {
      if (!mounted) return;
      navigator.popUntil((route) => route.isFirst);
    }
  }

  String _formatPriceInput(num value) {
    final raw = value.toStringAsFixed(2).replaceAll('.', ',');
    return _TurkishDecimalTextInputFormatter(
      decimalDigits: 2,
      dotAsDecimal: false,
    ).formatString(raw);
  }

  String _formatQuantityText(String value) {
    final formatted = const _TurkishDecimalTextInputFormatter(
      decimalDigits: 8,
      dotAsDecimal: false,
    ).formatString(value);

    if (formatted.isEmpty) return '';

    final separatorIndex = formatted.indexOf(',');
    if (separatorIndex == -1) return formatted;

    final integerPart = formatted.substring(0, separatorIndex);
    var decimalPart = formatted.substring(separatorIndex + 1);

    decimalPart = decimalPart.replaceFirst(RegExp(r'0+$'), '');

    if (decimalPart.isEmpty) return integerPart;

    return '$integerPart,$decimalPart';
  }

  String _formatCurrencyText(String value) {
    final formatted = const _TurkishDecimalTextInputFormatter(
      decimalDigits: 2,
      dotAsDecimal: true,
    ).formatString(value);

    if (formatted.isEmpty) return '';
    final separatorIndex = formatted.indexOf(',');

    if (separatorIndex == -1) return '$formatted,00';

    final integer = formatted.substring(0, separatorIndex);
    final decimal = formatted.substring(separatorIndex + 1);
    final normalizedDecimal = decimal.padRight(2, '0');
    return '$integer,${normalizedDecimal.substring(0, 2)}';
  }

  Future<void> _showSuccessAndClose({required bool popTwice}) async {
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _isSaved = true;
    });

    await Future.delayed(const Duration(milliseconds: 320));

    if (!mounted) return;
    if (!widget.isEdit) {
      _resetForm();
    }
    final navigator = Navigator.of(context);

    if (navigator.canPop()) {
      navigator.pop();
    }

    if (popTwice && mounted && navigator.canPop()) {
      navigator.pop();
    }
  }

  void _onAssetSearchChanged(String value) {
    _searchDebounce?.cancel();

    final query = value.trim();
    if (query.length < 2) {
      _searchRequestId++;
      if (!mounted) return;
      setState(() {
        _suggestions = const [];
        _isSearching = false;
        _livePriceMessage = null;
      });
      return;
    }

    _searchDebounce = Timer(
      const Duration(milliseconds: 220),
      () => _searchAssets(query),
    );
  }

  void _clearSelectedAsset({bool keepFocus = false}) {
    _searchDebounce?.cancel();
    _searchRequestId++;
    _symbolController.clear();
    _assetSearchController.clear();
    _quantityController.clear();
    _priceController.clear();

    setState(() {
      _selectedAsset = null;
      _suggestions = const [];
      _assetName = '';
      _assetType = 'Hisse';
      _currency = 'TRY';
      _isSearching = false;
      _isLoadingLivePrice = false;
      _livePriceMessage = null;
    });

    if (keepFocus) {
      _assetSearchFocusNode.requestFocus();
    }
  }

  Future<void> _searchAssets(String value) async {
    final query = value.trim();
    final requestId = ++_searchRequestId;

    if (query.length < 2) {
      setState(() {
        _suggestions = const [];
        _selectedAsset = null;
        _livePriceMessage = null;
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _selectedAsset = null;
      _livePriceMessage = null;
    });

    final results = await _remoteAssetSearch.search(query, limit: 18);

    if (!mounted || requestId != _searchRequestId) {
      return;
    }

    // Only offer assets that can currently be priced. A selected asset still
    // keeps the manual-price fallback if its provider becomes unavailable
    // after selection.
    final pricedResults = await Future.wait(
      results.map((asset) async {
        try {
          final quote = await MarketService.instance.getQuote(
            asset.symbol,
            exchange: asset.exchange,
          );
          return quote.price > 0 ? asset : null;
        } catch (_) {
          return null;
        }
      }),
    );

    if (!mounted || requestId != _searchRequestId) {
      return;
    }

    setState(() {
      _suggestions = pricedResults.whereType<AssetInfo>().toList();
      _isSearching = false;
    });
  }

  Future<void> _selectAsset(AssetInfo asset) async {
    setState(() {
      _selectedAsset = asset;
      _symbolController.text = asset.symbol;
      _assetSearchController.text = '${asset.symbol} • ${asset.name}';
      _assetName = asset.name;
      _assetType = _assetTypeFor(asset);
      _currency = asset.currency;
      _suggestions = const [];
      _isSearching = false;
      _isLoadingLivePrice = true;
      _livePriceMessage = 'Canlı fiyat alınıyor...';
    });

    FocusScope.of(context).unfocus();

    if (asset.provider == 'CoinGecko' && asset.providerAssetId != null) {
      CoinGeckoCoinIndex.instance.rememberPreferred(
        symbol: asset.symbol,
        coinId: asset.providerAssetId!,
      );
    }

    try {
      final quote = await MarketService.instance.getQuote(
        asset.symbol,
        exchange: asset.exchange,
        forceRefresh: true,
      );

      if (!mounted || _selectedAsset?.symbol != asset.symbol) return;

      setState(() {
        _currency = quote.currency;
        _priceController.text = _formatPriceInput(quote.price);
        _isLoadingLivePrice = false;
        _livePriceMessage =
            'Canlı fiyat: ${formatCurrency(quote.price, quote.currency)}';
      });
    } catch (error) {
      if (!mounted || _selectedAsset?.symbol != asset.symbol) return;

      setState(() {
        _isLoadingLivePrice = false;
        _livePriceMessage = 'Canlı fiyat alınamadı. Fiyatı elle girebilirsin.';
      });

      debugPrint('AUTO PRICE ERROR (${asset.symbol}): $error');
    }
  }

  String _assetTypeFor(AssetInfo asset) {
    final category = asset.category;

    if (category == AssetCategory.crypto) {
      return 'Kripto';
    }

    if (category == AssetCategory.currency) {
      return 'Döviz';
    }

    if (category == AssetCategory.commodity) {
      final normalized = '${asset.symbol} ${asset.name}'.toUpperCase();
      if (normalized.contains('ALTIN') ||
          normalized.contains('XAU') ||
          normalized.contains('GOLD')) {
        return 'Altın';
      }
      return 'Emtia';
    }

    if (category == AssetCategory.etf) {
      return 'ETF';
    }

    if (category == AssetCategory.marketIndex) {
      return 'Endeks';
    }

    if (category == AssetCategory.fund) {
      return 'Fon';
    }

    return 'Hisse';
  }

  double _parseDouble(String value) {
    final normalized = value.trim().replaceAll('.', '').replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0;
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  Future<void> _pickDate() async {
    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: .62),
      backgroundColor: Colors.transparent,
      builder: (_) => _TransactionDateSheet(initialDate: _transactionDate),
    );

    if (picked == null) return;

    setState(() => _transactionDate = picked);
  }

  Future<void> _saveTransaction() async {
    if (_isSaving || !_isFormReady) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
      _isSaved = false;
    });

    final symbol = _symbolController.text.trim().toUpperCase();
    final quantity = _parseDouble(_quantityController.text);
    final price = _parseDouble(_priceController.text);
    final resolvedAssetType = _resolveAssetType(symbol, _assetType);
    final resolvedAssetName = _assetName.trim().isEmpty
        ? _resolveAssetName(symbol)
        : _assetName.trim();
    final usesCash = _cashFlowMode == 'cash';
    final transactionTotal = quantity * price;

    try {
      final transactionAmountTry = usesCash
          ? await CurrencyConversionService.instance.convert(
              amount: transactionTotal,
              from: _currency,
              to: 'TRY',
              forceRefresh: _currency != 'TRY',
            )
          : transactionTotal;
      if (usesCash && _transactionType == 'Alış') {
        final cash = await CashRepository.instance.getBalance();
        final originalCashAmount = widget.isEdit
            ? ((widget.transactionData?['cashFlowMode'] == 'cash' &&
                      widget.transactionData?['type'] == 'Alış')
                  ? (widget.transactionData?['cashAmountTry'] as num?)
                            ?.toDouble() ??
                        ((widget.transactionData?['currency'] == 'TRY')
                            ? (widget.transactionData?['total'] as num?)
                                      ?.toDouble() ??
                                  0
                            : 0)
                  : 0)
            : 0;
        if (cash.balance + originalCashAmount < transactionAmountTry - .005) {
          throw StateError(
            'TL nakit bakiyesi yetersiz. Kullanılabilir bakiye: '
            '${formatCurrency(cash.balance + originalCashAmount, 'TRY')}',
          );
        }
      }
      final items = await PortfolioRepository.instance.watchPortfolio().first;

      if (widget.isEdit) {
        if (_transactionType == 'Satış') {
          final availableQuantity = await _availableQuantityForEditedSale(
            symbol: symbol,
            transactionDate: _transactionDate,
          );
          if (quantity > availableQuantity + 0.000001) {
            throw Exception(
              '$symbol için bu tarihte satılabilir miktar '
              '${formatQuantity(availableQuantity)} adet. İşlem Satış olarak kaydedilemez.',
            );
          }
        }

        final original = widget.transactionData!;
        final previousHistory =
            (original['changeHistory'] as List?)
                ?.whereType<Map>()
                .map((entry) => Map<String, dynamic>.from(entry))
                .toList() ??
            <Map<String, dynamic>>[];
        previousHistory.add({
          'editedAt': Timestamp.now(),
          'before': {
            'symbol': original['symbol'],
            'assetName': original['assetName'],
            'assetType': original['assetType'],
            'type': original['type'],
            'quantity': original['quantity'],
            'price': original['price'],
            'total': original['total'],
            'currency': original['currency'],
            'transactionDate': original['transactionDate'],
            'note': original['note'],
          },
          'after': {
            'symbol': symbol,
            'assetName': resolvedAssetName,
            'assetType': resolvedAssetType,
            'type': _transactionType,
            'quantity': quantity,
            'price': price,
            'total': quantity * price,
            'currency': _currency,
            'transactionDate': Timestamp.fromDate(_transactionDate),
            'note': _noteController.text.trim(),
            'cashFlowMode': _cashFlowMode,
          },
        });

        await PortfolioRepository.instance
            .updateTransaction(widget.transactionId!, {
              'symbol': symbol,
              'assetName': resolvedAssetName,
              'assetType': resolvedAssetType,
              'type': _transactionType,
              'quantity': quantity,
              'price': price,
              'total': quantity * price,
              'currency': _currency,
              'transactionDate': Timestamp.fromDate(_transactionDate),
              'note': _noteController.text.trim(),
              'wasEdited': true,
              'changeHistory': previousHistory,
              'cashFlowMode': _cashFlowMode,
              'cashAmountTry': usesCash ? transactionAmountTry : null,
            });

        await CashRepository.instance.syncTransactionMovement(
          transactionId: widget.transactionId!,
          transactionType: _transactionType,
          usesCash: usesCash,
          amountTry: transactionAmountTry,
          date: _transactionDate,
          symbol: symbol,
        );

        await PortfolioRebuildService().rebuildFromTransactions();

        if (!mounted) return;

        await _showSuccessAndClose(popTwice: true);
        return;
      }

      PortfolioItem? existingItem;
      for (final item in items) {
        final itemSymbol = item.symbol.trim().toUpperCase();
        final itemName = item.name.trim().toUpperCase();
        final assetName = _assetName.trim().toUpperCase();

        if (itemSymbol == symbol ||
            itemName == symbol ||
            itemName == assetName) {
          existingItem = item;
          break;
        }
      }

      if (_transactionType == 'Alış') {
        if (existingItem == null) {
          final plan = await SubscriptionService.instance.refresh(force: true);
          final assetLimit = plan.activeAssetLimit;
          if (!plan.isPremium &&
              assetLimit != null &&
              items.length >= assetLimit) {
            if (!mounted) return;
            await showPremiumPaywall(
              context,
              reason: context.l10n.premiumAssetLimit,
            );
            return;
          }
          await PortfolioRepository.instance.addPortfolioItem(
            PortfolioItem(
              id: '',
              name: resolvedAssetName,
              symbol: symbol,
              type: resolvedAssetType,
              quantity: quantity,
              averagePrice: price,
              currency: _currency,
            ),
          );
        } else {
          final oldTotalCost = existingItem.totalCost;
          final newTotalCost = quantity * price;
          final newQuantity = existingItem.quantity + quantity;
          final newAveragePrice = (oldTotalCost + newTotalCost) / newQuantity;

          await PortfolioRepository.instance.updatePortfolioItem(
            existingItem.copyWith(
              quantity: newQuantity,
              averagePrice: newAveragePrice,
              currency: _currency,
              type: resolvedAssetType,
            ),
          );
        }
      } else {
        if (existingItem == null) {
          throw Exception('Bu varlık portföyde bulunamadı.');
        }

        if (quantity > existingItem.quantity) {
          throw Exception('Satış adedi portföydeki adetten büyük olamaz.');
        }

        final remainingQuantity = existingItem.quantity - quantity;

        if (remainingQuantity <= 0) {
          await PortfolioRepository.instance.deletePortfolioItem(
            existingItem.id,
          );
        } else {
          await PortfolioRepository.instance.updatePortfolioItem(
            existingItem.copyWith(quantity: remainingQuantity),
          );
        }
      }

      final transactionId = await PortfolioRepository.instance.addTransaction({
        'symbol': symbol,
        'assetName': resolvedAssetName,
        'assetType': resolvedAssetType,
        'type': _transactionType,
        'quantity': quantity,
        'price': price,
        'total': quantity * price,
        'currency': _currency,
        'transactionDate': Timestamp.fromDate(_transactionDate),
        'note': _noteController.text.trim(),
        'cashFlowMode': _cashFlowMode,
        'cashAmountTry': usesCash ? transactionAmountTry : null,
      });

      await CashRepository.instance.syncTransactionMovement(
        transactionId: transactionId,
        transactionType: _transactionType,
        usesCash: usesCash,
        amountTry: transactionAmountTry,
        date: _transactionDate,
        symbol: symbol,
      );

      if (!mounted) return;

      await _showSuccessAndClose(popTwice: false);
    } catch (error, stackTrace) {
      debugPrint('TRANSACTION ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _isSaving = false;
        _isSaved = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${context.l10n.transactionCouldNotBeSaved}: $error'),
        ),
      );
    }
  }

  Future<double> _availableQuantityForEditedSale({
    required String symbol,
    required DateTime transactionDate,
  }) async {
    final snapshot = await PortfolioRepository.instance
        .watchTransactions()
        .first;
    final transactions =
        snapshot.docs.where((doc) {
          if (doc.id == widget.transactionId) return false;
          final data = doc.data();
          final itemSymbol = (data['symbol'] ?? '')
              .toString()
              .trim()
              .toUpperCase();
          final rawDate = data['transactionDate'];
          final date = rawDate is Timestamp
              ? rawDate.toDate()
              : DateTime.fromMillisecondsSinceEpoch(0);
          return itemSymbol == symbol && !date.isAfter(transactionDate);
        }).toList()..sort((a, b) {
          final aDate = a.data()['transactionDate'];
          final bDate = b.data()['transactionDate'];
          final aMillis = aDate is Timestamp ? aDate.millisecondsSinceEpoch : 0;
          final bMillis = bDate is Timestamp ? bDate.millisecondsSinceEpoch : 0;
          return aMillis.compareTo(bMillis);
        });

    var available = 0.0;
    for (final transaction in transactions) {
      final data = transaction.data();
      final itemQuantity = (data['quantity'] as num?)?.toDouble() ?? 0;
      if ((data['type'] ?? 'Alış').toString() == 'Satış') {
        available = math.max(0, available - itemQuantity);
      } else {
        available += itemQuantity;
      }
    }
    final currentData = widget.transactionData;
    Map<dynamic, dynamic>? original = currentData;
    final history = currentData?['changeHistory'];
    if (history is List && history.isNotEmpty && history.first is Map) {
      final before = (history.first as Map)['before'];
      if (before is Map) original = before;
    }
    if (original != null &&
        (original['type'] ?? '').toString() == 'Alış' &&
        (original['symbol'] ?? '').toString().trim().toUpperCase() == symbol) {
      available += (original['quantity'] as num?)?.toDouble() ?? 0;
    }
    return available;
  }

  String _resolveAssetType(String symbol, String currentType) {
    switch (symbol) {
      case 'USD':
      case 'EUR':
      case 'GBP':
      case 'CHF':
        return 'Döviz';
      case 'XAU':
      case 'ALTIN':
      case 'GAU':
      case 'XAUUSD':
        return 'Altın';
      case 'BTC':
      case 'ETH':
      case 'SOL':
        return 'Kripto';
      default:
        return currentType.trim().isEmpty ? 'Hisse' : currentType;
    }
  }

  String _resolveAssetName(String symbol) {
    switch (symbol) {
      case 'USD':
        return 'Amerikan Doları';
      case 'EUR':
        return 'Euro';
      case 'GBP':
        return 'İngiliz Sterlini';
      case 'CHF':
        return 'İsviçre Frangı';
      case 'XAU':
      case 'ALTIN':
      case 'GAU':
        return 'Gram Altın';
      case 'BTC':
        return 'Bitcoin';
      case 'ETH':
        return 'Ethereum';
      case 'SOL':
        return 'Solana';
      default:
        return symbol;
    }
  }

  String? _requiredText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.requiredField;
    }
    return null;
  }

  String? _requiredNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.requiredField;
    }
    final parsed = _parseDouble(value);
    if (parsed <= 0) return context.l10n.enterValidNumber;
    return null;
  }

  void _openTransactionHistory() {
    Navigator.of(context).push(
      noAnimationRoute(
        builder: (_) => const TransactionHistoryPage(showBottomNav: true),
      ),
    );
  }

  void _openPortfolio() {
    Navigator.of(
      context,
    ).push(noAnimationRoute(builder: (_) => const PortfolioPage()));
  }

  static const Color _brandBlue = Color(0xFF075DA8);
  static const Color _softBlue = Color(0xFFEAF4FF);
  static const Color _borderColor = Color(0xFFD7DEE8);

  InputDecoration _fieldDecoration({
    required String labelText,
    String? hintText,
    IconData? prefixIcon,
    IconData? suffixIcon,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      prefixIconConstraints: const BoxConstraints(minWidth: 48),
      suffixIconConstraints: const BoxConstraints(minWidth: 48),
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, size: 24, color: const Color(0xFF344052)),
      suffixIcon: suffixIcon == null
          ? null
          : Icon(suffixIcon, size: 22, color: const Color(0xFF344052)),
      labelStyle: const TextStyle(
        color: Color(0xFF111827),
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: const TextStyle(
        color: Color(0xFF7B8494),
        fontWeight: FontWeight.w400,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _borderColor, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _brandBlue, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
      ),
    );
  }

  ButtonStyle _segmentStyle(BuildContext context) {
    return ButtonStyle(
      minimumSize: WidgetStateProperty.all(const Size(0, 46)),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      textStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
      side: WidgetStateProperty.resolveWith((states) {
        return BorderSide(
          color: states.contains(WidgetState.selected)
              ? _brandBlue
              : const Color(0xFF6B7280),
          width: 1.2,
        );
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? _brandBlue
            : const Color(0xFF111827);
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected) ? _softBlue : Colors.white;
      }),
    );
  }

  Widget _buildSaveButton() {
    final isEnabled = _isFormReady && !_isSaving;
    final label = _isSaving
        ? context.l10n.saving
        : _isSaved
        ? context.l10n.transactionSaved
        : widget.isEdit
        ? context.l10n.saveChanges
        : context.l10n.saveTransaction;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        onPressed: isEnabled ? _saveTransaction : null,
        icon: _isSaving
            ? const SizedBox(
                width: 19,
                height: 19,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: Colors.white,
                ),
              )
            : Icon(
                _isSaved ? Icons.check_circle_rounded : Icons.check_rounded,
                size: 22,
              ),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: -.1,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: _isSaved ? const Color(0xFF16A34A) : _brandBlue,
          disabledBackgroundColor: const Color(0xFFCBD5E1),
          disabledForegroundColor: Colors.white,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser?.isAnonymous == true) {
      return const DemoConversionPage(showBackButton: true);
    }
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

    final currencies = <String>{
      'TRY',
      'USD',
      'EUR',
      'GBP',
      'CHF',
      'JPY',
      'CAD',
      'AUD',
      'NZD',
      'SEK',
      'NOK',
      'DKK',
      'INR',
      'CNY',
      'HKD',
      'SGD',
      'AED',
      'SAR',
      'KWD',
      'QAR',
      'RUB',
      if (_currency.trim().isNotEmpty) _currency.trim().toUpperCase(),
    }.toList()..sort();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: MyFinBackButton(onPressed: _goBack),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            widget.isEdit
                ? context.l10n.editTransaction
                : context.l10n.newTransaction,
          ),
        ),
        actions: [
          _HeaderShortcutButton(
            label: context.l10n.myPortfolio,
            icon: Icons.account_balance_wallet_rounded,
            color: const Color(0xFF0284C7),
            onPressed: _openPortfolio,
          ),
          const SizedBox(width: 7),
          _HeaderShortcutButton(
            label: context.l10n.history,
            icon: Icons.history_rounded,
            color: const Color(0xFF16A34A),
            onPressed: _openTransactionHistory,
          ),
          const SizedBox(width: 10),
        ],
        bottom: const ActiveProfileBar(),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              keyboardInset > 0 ? 92 : 20,
            ),
            children: [
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        segments: [
                          ButtonSegment(
                            value: 'Alış',
                            label: Text(context.l10n.buy),
                            icon: const Icon(Icons.check_rounded),
                          ),
                          ButtonSegment(
                            value: 'Satış',
                            label: Text(context.l10n.sell),
                          ),
                        ],
                        style: _segmentStyle(context),
                        selected: {_transactionType},
                        onSelectionChanged: (value) {
                          setState(() {
                            _transactionType = value.first;
                            _cashFlowMode =
                                _transactionType == 'Satış' &&
                                    _currency == 'TRY'
                                ? 'cash'
                                : 'external';
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _assetSearchController,
                      decoration:
                          _fieldDecoration(
                            labelText: context.l10n.assetSearchLabel,
                            hintText: context.l10n.assetSearchHint,
                            prefixIcon: Icons.search_rounded,
                          ).copyWith(
                            suffixIcon: _assetSearchController.text.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: context.l10n.clearAsset,
                                    onPressed: () =>
                                        _clearSelectedAsset(keepFocus: true),
                                    icon: const Icon(Icons.close_rounded),
                                  ),
                          ),
                      validator: _requiredText,
                      focusNode: _assetSearchFocusNode,
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.none,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.search,
                      onChanged: _onAssetSearchChanged,
                    ),
                    const SizedBox(height: 8),
                    if (_isSearching)
                      const LinearProgressIndicator(minHeight: 2),
                    if (_suggestions.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: _SuggestionPanel(
                          suggestions: _suggestions,
                          onSelected: _selectAsset,
                        ),
                      ),
                    if (_selectedAsset != null) ...[
                      const SizedBox(height: 10),
                      _SelectedAssetCard(
                        asset: _selectedAsset!,
                        isLoadingPrice: _isLoadingLivePrice,
                        livePriceMessage: _livePriceMessage,
                      ),
                    ],
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _quantityController,
                      focusNode: _quantityFocusNode,
                      decoration: _fieldDecoration(
                        labelText: context.l10n.quantity,
                        hintText: 'Örn: 10.000,00',
                        suffixIcon: Icons.trending_up_rounded,
                      ),
                      keyboardType: TextInputType.text,
                      inputFormatters: const [
                        _TurkishDecimalTextInputFormatter(
                          decimalDigits: 8,
                          dotAsDecimal: false,
                        ),
                      ],
                      textInputAction: TextInputAction.next,
                      onEditingComplete: () {
                        _quantityController.text = _formatQuantityText(
                          _quantityController.text,
                        );
                        FocusScope.of(context).nextFocus();
                      },
                      validator: _requiredNumber,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _priceController,
                      focusNode: _priceFocusNode,
                      decoration: _fieldDecoration(
                        labelText: '${context.l10n.unitPrice} ($_currency)',
                        hintText: 'Örn: 123,45',
                        suffixIcon: Icons.payments_outlined,
                      ),
                      keyboardType: TextInputType.text,
                      inputFormatters: const [
                        _TurkishDecimalTextInputFormatter(
                          decimalDigits: 2,
                          dotAsDecimal: true,
                        ),
                      ],
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) {
                        _priceController.text = _formatCurrencyText(
                          _priceController.text,
                        );
                        FocusScope.of(context).unfocus();
                      },
                      validator: _requiredNumber,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            key: ValueKey<String>('currency-$_currency'),
                            initialValue: _currency,
                            decoration: _fieldDecoration(
                              labelText: context.l10n.currency,
                            ),
                            items: currencies
                                .map(
                                  (currency) => DropdownMenuItem<String>(
                                    value: currency,
                                    child: Text(currency),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value == null) return;
                              setState(() => _currency = value);
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: _pickDate,
                            child: InputDecorator(
                              decoration: _fieldDecoration(
                                labelText: context.l10n.transactionDate,
                                suffixIcon: Icons.calendar_today_rounded,
                              ),
                              child: FittedBox(
                                alignment: Alignment.centerLeft,
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  _formatDate(_transactionDate),
                                  maxLines: 1,
                                  softWrap: false,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _transactionType == 'Alış'
                          ? context.l10n.paymentSource
                          : context.l10n.salesProceeds,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'cash',
                          label: Text(
                            _transactionType == 'Alış'
                                ? context.l10n.tryCashSource
                                : context.l10n.transferToTryCash,
                          ),
                          icon: const Icon(
                            Icons.account_balance_wallet_outlined,
                          ),
                          enabled: true,
                        ),
                        ButtonSegment(
                          value: 'external',
                          label: Text(
                            _transactionType == 'Alış'
                                ? context.l10n.externalSource
                                : context.l10n.outsidePortfolio,
                          ),
                          icon: const Icon(Icons.open_in_new_rounded),
                        ),
                      ],
                      selected: {_cashFlowMode},
                      onSelectionChanged: (value) {
                        setState(() => _cashFlowMode = value.first);
                      },
                    ),
                    if (_currency == 'TRY') ...[
                      const SizedBox(height: 8),
                      StreamBuilder<CashBalanceSnapshot>(
                        stream: CashRepository.instance.watchBalance(),
                        initialData: CashRepository.instance.latest,
                        builder: (context, cashSnapshot) {
                          final balance = cashSnapshot.data?.balance ?? 0;
                          final transactionAmount =
                              _parseDouble(_quantityController.text) *
                              _parseDouble(_priceController.text);
                          final usesCash = _cashFlowMode == 'cash';
                          final original = widget.transactionData;
                          final originalUsesCash =
                              widget.isEdit &&
                              original?['currency'] == 'TRY' &&
                              original?['cashFlowMode'] == 'cash';
                          final originalTotal = originalUsesCash
                              ? (original?['total'] as num?)?.toDouble() ?? 0
                              : 0.0;
                          final originalDelta = !originalUsesCash
                              ? 0.0
                              : original?['type'] == 'Alış'
                              ? -originalTotal
                              : originalTotal;
                          final balanceBeforeEditedMovement =
                              balance - originalDelta;
                          final after = !usesCash
                              ? balanceBeforeEditedMovement
                              : _transactionType == 'Alış'
                              ? balanceBeforeEditedMovement - transactionAmount
                              : balanceBeforeEditedMovement + transactionAmount;
                          final insufficient =
                              usesCash &&
                              _transactionType == 'Alış' &&
                              after < 0;
                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: insufficient
                                  ? const Color(0xFFFEF2F2)
                                  : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: insufficient
                                    ? const Color(0xFFFECACA)
                                    : const Color(0xFFBFDBFE),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet_rounded,
                                  size: 17,
                                  color: insufficient
                                      ? const Color(0xFFDC2626)
                                      : const Color(0xFF0284C7),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${context.l10n.currentTryCash}: '
                                    '${formatCurrency(balance, 'TRY')}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: insufficient
                                          ? const Color(0xFFB91C1C)
                                          : const Color(0xFF0369A1),
                                    ),
                                  ),
                                ),
                                if ((usesCash && transactionAmount > 0) ||
                                    originalDelta != 0)
                                  Text(
                                    insufficient
                                        ? context.l10n.insufficient
                                        : '${context.l10n.afterTransaction}: '
                                              '${formatCurrency(after, 'TRY')}',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: insufficient
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFF0284C7),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                    if (_currency != 'TRY') ...[
                      const SizedBox(height: 7),
                      FutureBuilder<double>(
                        future: CurrencyConversionService.instance.convert(
                          amount:
                              _parseDouble(_quantityController.text) *
                              _parseDouble(_priceController.text),
                          from: _currency,
                          to: 'TRY',
                        ),
                        builder: (context, snapshot) {
                          final amountTry = snapshot.data;
                          final message = _cashFlowMode != 'cash'
                              ? context.l10n.externalSourceNoCashImpact
                              : amountTry == null
                              ? context.l10n.calculatingTryEquivalent
                              : '${context.l10n.approximateCashDeduction}: '
                                    '${formatCurrency(amountTry, 'TRY')}';
                          return Text(
                            message,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF64748B),
                              height: 1.35,
                            ),
                          );
                        },
                      ),
                    ],
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _noteController,
                      decoration: _fieldDecoration(
                        labelText: context.l10n.optionalNote,
                        hintText: context.l10n.addNoteHint,
                      ),
                      minLines: 2,
                      maxLines: 2,
                      maxLength: 200,
                      buildCounter:
                          (
                            BuildContext context, {
                            required int currentLength,
                            required bool isFocused,
                            required int? maxLength,
                          }) {
                            return Text(
                              '$currentLength/${maxLength ?? 200}',
                              style: const TextStyle(
                                color: Color(0xFF596273),
                                fontWeight: FontWeight.w400,
                              ),
                            );
                          },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(bottom: keyboardInset),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                child: _buildSaveButton(),
              ),
              if (widget.showBottomNav && keyboardInset == 0)
                const MyFinBottomNav(selectedIndex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderShortcutButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _HeaderShortcutButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: FilledButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        elevation: 2,
        shadowColor: color.withValues(alpha: .28),
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        minimumSize: const Size(0, 38),
        textStyle: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w400),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      ),
    );
  }
}

class _TransactionDateSheet extends StatefulWidget {
  final DateTime initialDate;

  const _TransactionDateSheet({required this.initialDate});

  @override
  State<_TransactionDateSheet> createState() => _TransactionDateSheetState();
}

class _TransactionDateSheetState extends State<_TransactionDateSheet> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  String _dateLabel(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  ThemeData _calendarTheme(BuildContext context) {
    final base = Theme.of(context);
    return base.copyWith(
      datePickerTheme: base.datePickerTheme.copyWith(
        headerHeadlineStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
        weekdayStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        dayStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        yearStyle: const TextStyle(fontSize: 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Container(
      height: MediaQuery.sizeOf(context).height * .58,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD1D5DB),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 10, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.selectTransactionDate,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9FC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _dateLabel(_selectedDate),
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 380,
                  height: 310,
                  child: Theme(
                    data: _calendarTheme(context),
                    child: CalendarDatePicker(
                      initialDate: _selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: now.add(const Duration(days: 1)),
                      onDateChanged: (date) =>
                          setState(() => _selectedDate = date),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 10),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, _selectedDate),
                  child: Text(context.l10n.applyDate),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TurkishDecimalTextInputFormatter extends TextInputFormatter {
  final int decimalDigits;
  final bool dotAsDecimal;
  final bool trimTrailingZeroDecimals;

  const _TurkishDecimalTextInputFormatter({
    this.decimalDigits = 2,
    this.dotAsDecimal = true,
    this.trimTrailingZeroDecimals = false,
  });

  String formatString(String value) {
    return _format(value);
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final formatted = _format(newValue.text);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _format(String value) {
    final text = value.trim();
    if (text.isEmpty) return '';

    final sanitized = StringBuffer();
    for (final codeUnit in text.codeUnits) {
      final char = String.fromCharCode(codeUnit);
      final isDigit = codeUnit >= 48 && codeUnit <= 57;
      if (isDigit ||
          char == ',' ||
          char == '.' ||
          char == '/' ||
          char == ';' ||
          char == ':' ||
          char == '٫' ||
          char == '，' ||
          char == '．') {
        if (char == '/' ||
            char == ';' ||
            char == ':' ||
            char == '٫' ||
            char == '，') {
          sanitized.write(',');
        } else if (char == '．') {
          sanitized.write('.');
        } else {
          sanitized.write(char);
        }
      }
    }

    final raw = sanitized.toString();
    if (raw.isEmpty) return '';

    final separatorIndex = _decimalSeparatorIndex(raw);
    String integerSource;
    String decimalSource = '';

    if (separatorIndex == -1 || decimalDigits == 0) {
      integerSource = raw;
    } else {
      integerSource = raw.substring(0, separatorIndex);
      decimalSource = raw.substring(separatorIndex + 1);
    }

    var integerDigits = _digitsOnly(integerSource);
    if (integerDigits.isEmpty) integerDigits = '0';
    integerDigits = integerDigits.replaceFirst(RegExp(r'^0+(?=\d)'), '');

    var decimalText = _digitsOnly(decimalSource);
    if (decimalText.length > decimalDigits) {
      decimalText = decimalText.substring(0, decimalDigits);
    }

    if (trimTrailingZeroDecimals && decimalText.length > 2) {
      decimalText = decimalText.replaceFirst(RegExp(r'0+$'), '');
      if (decimalText.length < 2) {
        decimalText = decimalText.padRight(2, '0');
      }
    }

    final groupedInteger = _groupThousands(integerDigits);

    if (separatorIndex == -1 || decimalDigits == 0) return groupedInteger;
    return '$groupedInteger,$decimalText';
  }

  int _decimalSeparatorIndex(String raw) {
    final commaIndex = raw.lastIndexOf(',');
    final slashNormalizedCommaIndex = commaIndex;
    if (slashNormalizedCommaIndex != -1) return slashNormalizedCommaIndex;

    if (!dotAsDecimal) return -1;

    final dotMatches = RegExp(r'\.').allMatches(raw).toList();
    if (dotMatches.length != 1) return -1;

    final dotIndex = dotMatches.first.start;
    final digitsBeforeDot = _digitsOnly(raw.substring(0, dotIndex)).length;
    final digitsAfterDot = _digitsOnly(raw.substring(dotIndex + 1)).length;

    if (digitsAfterDot == 0) return dotIndex;

    // Mac / external keyboards often send '.' for decimals.
    // Treat a single dot as decimal when it clearly looks like decimal typing.
    if (digitsBeforeDot <= 2 && digitsAfterDot <= decimalDigits) {
      return dotIndex;
    }

    if (digitsAfterDot <= decimalDigits && digitsAfterDot != 3) {
      return dotIndex;
    }

    return -1;
  }

  String _digitsOnly(String value) {
    final buffer = StringBuffer();
    for (final codeUnit in value.codeUnits) {
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  String _groupThousands(String digits) {
    final reversed = digits.split('').reversed.toList();
    final grouped = <String>[];

    for (var i = 0; i < reversed.length; i++) {
      if (i > 0 && i % 3 == 0) grouped.add('.');
      grouped.add(reversed[i]);
    }

    return grouped.reversed.join();
  }
}

class _SuggestionPanel extends StatelessWidget {
  final List<AssetInfo> suggestions;
  final ValueChanged<AssetInfo> onSelected;

  const _SuggestionPanel({required this.suggestions, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFDCE7F1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .045),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var index = 0; index < suggestions.length; index++) ...[
              _AssetSuggestionTile(
                asset: suggestions[index],
                onTap: () => onSelected(suggestions[index]),
              ),
              if (index != suggestions.length - 1)
                const Divider(height: 1, indent: 62, color: Color(0xFFE8EEF5)),
            ],
          ],
        ),
      ),
    );
  }
}

class _AssetSuggestionTile extends StatelessWidget {
  final AssetInfo asset;
  final VoidCallback onTap;

  const _AssetSuggestionTile({required this.asset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final supportColor = asset.hasLiveData
        ? const Color(0xFF16A34A)
        : const Color(0xFFD97706);

    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      tileColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: const Color(0xFF008DB9).withValues(alpha: .12),
        child: Text(
          asset.symbol.characters.first,
          style: const TextStyle(
            color: Color(0xFF008DB9),
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      title: Text(
        asset.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFF0F172A),
          fontWeight: FontWeight.w400,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(
          '${asset.symbol} • ${asset.exchange} • ${asset.currency}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
      ),
      trailing: Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(color: supportColor, shape: BoxShape.circle),
      ),
      onTap: onTap,
    );
  }
}

class _SelectedAssetCard extends StatelessWidget {
  final AssetInfo asset;
  final bool isLoadingPrice;
  final String? livePriceMessage;

  const _SelectedAssetCard({
    required this.asset,
    required this.isLoadingPrice,
    required this.livePriceMessage,
  });

  @override
  Widget build(BuildContext context) {
    final live = asset.hasLiveData;
    final statusColor = live
        ? const Color(0xFF16A34A)
        : const Color(0xFFD97706);
    final statusText = switch (asset.supportStatus) {
      AssetSupportStatus.live => 'Canlı veri',
      AssetSupportStatus.delayed => 'Gecikmeli veri',
      AssetSupportStatus.catalogOnly => 'Katalog hazır',
      AssetSupportStatus.planned => 'Yakında',
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4FAFE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFE3F4)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFDDF2FC),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  asset.symbol.characters.first,
                  style: const TextStyle(
                    color: Color(0xFF0284C7),
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      asset.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${asset.symbol} • ${asset.exchange} • ${asset.currency}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w400,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 10.5,
                  ),
                ),
              ),
            ],
          ),
          if (isLoadingPrice || livePriceMessage != null) ...[
            const SizedBox(height: 10),
            const Divider(height: 1, color: Color(0xFFD8E7F1)),
            const SizedBox(height: 10),
            Row(
              children: [
                if (isLoadingPrice)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  Icon(
                    livePriceMessage?.startsWith('Canlı fiyat:') == true
                        ? Icons.check_circle_rounded
                        : Icons.info_outline_rounded,
                    size: 18,
                    color: livePriceMessage?.startsWith('Canlı fiyat:') == true
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFD97706),
                  ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    livePriceMessage ?? 'Canlı fiyat alınıyor...',
                    style: const TextStyle(
                      color: Color(0xFF334155),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
