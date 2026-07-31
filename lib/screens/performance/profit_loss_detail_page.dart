import 'package:flutter/material.dart';
import 'package:myfin_mobile/widgets/profile/active_profile_bar.dart';
import 'package:myfin_mobile/widgets/navigation/myfin_back_button.dart';

import '../../l10n/l10n.dart';
import '../../models/portfolio_item.dart';
import '../../repositories/portfolio_repository.dart';
import '../../services/portfolio_valuation_service.dart';
import '../../utils/myfin_formatters.dart';
import '../../utils/no_animation_route.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/common/thin_divider.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';
import '../portfolio/asset_detail_page.dart';

enum _PerformanceFilter { all, winners, losers }

const _allCategoriesKey = '__all__';

String _categoryKey(String type) {
  final normalized = type.trim().toLowerCase();
  return normalized.isEmpty ? 'diğer' : normalized;
}

String _categoryLabel(BuildContext context, String type) {
  final trimmed = type.trim();
  if (trimmed.isEmpty) return context.l10n.other;
  switch (trimmed.toLowerCase()) {
    case 'altın':
    case 'altin':
    case 'gold':
      return context.l10n.gold;
    case 'hisse':
    case 'stock':
      return context.l10n.stock;
    case 'döviz':
    case 'doviz':
    case 'fx':
      return context.l10n.foreignCurrency;
    case 'kripto':
    case 'crypto':
      return context.l10n.crypto;
    case 'emtia':
    case 'commodity':
      return context.l10n.commodity;
    case 'fon':
    case 'fund':
      return context.l10n.fund;
  }
  return '${trimmed.characters.first.toUpperCase()}${trimmed.characters.skip(1)}';
}

class ProfitLossDetailPage extends StatefulWidget {
  const ProfitLossDetailPage({super.key});

  @override
  State<ProfitLossDetailPage> createState() => _ProfitLossDetailPageState();
}

class _ProfitLossDetailPageState extends State<ProfitLossDetailPage> {
  Future<PortfolioValuation>? _valuationFuture;
  PortfolioValuation? _lastValuation;
  String? _valuationFingerprint;
  _PerformanceFilter _filter = _PerformanceFilter.all;
  String _selectedCategory = _allCategoriesKey;
  bool _sortDescending = true;

  String _fingerprint(List<PortfolioItem> items) {
    final sorted = [...items]..sort((a, b) => a.id.compareTo(b.id));
    return sorted
        .map(
          (item) => [
            item.id,
            item.symbol,
            item.type,
            item.quantity.toStringAsFixed(8),
            item.averagePrice.toStringAsFixed(8),
            item.currency,
          ].join('|'),
        )
        .join('::');
  }

  Future<PortfolioValuation> _valuationFor(
    List<PortfolioItem> items, {
    bool forceRefresh = false,
  }) {
    final fingerprint = _fingerprint(items);
    final cached = PortfolioValuationService.instance.peek(items);
    if (cached != null) _lastValuation = cached;

    if (!forceRefresh &&
        _valuationFuture != null &&
        _valuationFingerprint == fingerprint) {
      return _valuationFuture!;
    }

    _valuationFingerprint = fingerprint;
    return _valuationFuture = PortfolioValuationService.instance
        .calculate(items, forceRefresh: forceRefresh)
        .then((valuation) {
          _lastValuation = valuation;
          return valuation;
        });
  }

  Future<void> _refresh(List<PortfolioItem> items) async {
    late final Future<PortfolioValuation> refreshFuture;
    setState(() {
      refreshFuture = _valuationFor(items, forceRefresh: true);
      _valuationFuture = refreshFuture;
    });
    await refreshFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(context.l10n.profitLossDetail),
        centerTitle: false,
        bottom: const ActiveProfileBar(),
      ),
      body: SafeArea(
        child: StreamBuilder<List<PortfolioItem>>(
          stream: PortfolioRepository.instance.watchPortfolio(),
          builder: (context, portfolioSnapshot) {
            if (portfolioSnapshot.connectionState == ConnectionState.waiting &&
                !portfolioSnapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            if (portfolioSnapshot.hasError && !portfolioSnapshot.hasData) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: SurfaceCard(
                  child: Text(context.l10n.portfolioDataUnavailable),
                ),
              );
            }

            final items = portfolioSnapshot.data ?? <PortfolioItem>[];

            if (items.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: SurfaceCard(
                  child: Text(context.l10n.noAssetsForPerformance),
                ),
              );
            }

            return FutureBuilder<PortfolioValuation>(
              future: _valuationFor(items),
              initialData:
                  PortfolioValuationService.instance.peek(items) ??
                  _lastValuation,
              builder: (context, valuationSnapshot) {
                final valuation = valuationSnapshot.data ?? _lastValuation;

                if (valuation == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                final categoryLabels = <String, String>{};
                for (final item in valuation.items) {
                  categoryLabels.putIfAbsent(
                    _categoryKey(item.item.type),
                    () => _categoryLabel(context, item.item.type),
                  );
                }
                final categoryEntries = categoryLabels.entries.toList()
                  ..sort((a, b) => a.value.compareTo(b.value));
                final effectiveCategory =
                    categoryLabels.containsKey(_selectedCategory)
                    ? _selectedCategory
                    : _allCategoriesKey;

                final performanceItems = valuation.items.where((item) {
                  if (!item.hasLivePrice) {
                    return _filter == _PerformanceFilter.all;
                  }
                  return switch (_filter) {
                    _PerformanceFilter.all => true,
                    _PerformanceFilter.winners =>
                      item.profitLossInBaseCurrency > 0,
                    _PerformanceFilter.losers =>
                      item.profitLossInBaseCurrency < 0,
                  };
                }).toList();

                final visibleItems =
                    performanceItems
                        .where(
                          (item) =>
                              effectiveCategory == _allCategoriesKey ||
                              _categoryKey(item.item.type) == effectiveCategory,
                        )
                        .toList()
                      ..sort((a, b) {
                        final comparison = a.profitLossInBaseCurrency.compareTo(
                          b.profitLossInBaseCurrency,
                        );
                        return _sortDescending ? -comparison : comparison;
                      });

                final categorySummary = _CategoryPerformanceSummary.from(
                  visibleItems,
                );
                final selectedCategoryLabel =
                    effectiveCategory == _allCategoriesKey
                    ? context.l10n.all
                    : categoryLabels[effectiveCategory] ?? context.l10n.all;

                final winners = valuation.items
                    .where(
                      (item) =>
                          item.hasLivePrice &&
                          item.profitLossInBaseCurrency > 0,
                    )
                    .length;
                final losers = valuation.items
                    .where(
                      (item) =>
                          item.hasLivePrice &&
                          item.profitLossInBaseCurrency < 0,
                    )
                    .length;

                return RefreshIndicator(
                  onRefresh: () => _refresh(items),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
                    children: [
                      _ProfitLossSummary(valuation: valuation),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _FilterChip(
                              label: context.l10n.all,
                              count: valuation.items.length,
                              selected: _filter == _PerformanceFilter.all,
                              onTap: () => setState(
                                () => _filter = _PerformanceFilter.all,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _FilterChip(
                              label: context.l10n.winners,
                              count: winners,
                              selected: _filter == _PerformanceFilter.winners,
                              onTap: () => setState(
                                () => _filter = _PerformanceFilter.winners,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _FilterChip(
                              label: context.l10n.losers,
                              count: losers,
                              selected: _filter == _PerformanceFilter.losers,
                              onTap: () => setState(
                                () => _filter = _PerformanceFilter.losers,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _CategoryChip(
                              label: context.l10n.all,
                              selected: effectiveCategory == _allCategoriesKey,
                              onTap: () => setState(
                                () => _selectedCategory = _allCategoriesKey,
                              ),
                            ),
                            for (final entry in categoryEntries) ...[
                              const SizedBox(width: 8),
                              _CategoryChip(
                                label: entry.value,
                                selected: effectiveCategory == entry.key,
                                onTap: () => setState(
                                  () => _selectedCategory = entry.key,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _CategorySummaryCard(
                        label: selectedCategoryLabel,
                        summary: categorySummary,
                        baseCurrency: valuation.baseCurrency,
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              context.l10n.assetPerformance,
                              style: const TextStyle(
                                color: Color(0xFF0F172A),
                                fontSize: 19,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Text(
                            context.l10n.price,
                            style: const TextStyle(
                              color: Color(0xFF475569),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(width: 3),
                          _SortIconButton(
                            icon: Icons.arrow_downward_rounded,
                            tooltip: context.l10n.sortHighestToLowest,
                            selected: _sortDescending,
                            onTap: () => setState(() => _sortDescending = true),
                          ),
                          _SortIconButton(
                            icon: Icons.arrow_upward_rounded,
                            tooltip: context.l10n.sortLowestToHighest,
                            selected: !_sortDescending,
                            onTap: () =>
                                setState(() => _sortDescending = false),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (visibleItems.isEmpty)
                        SurfaceCard(
                          child: Text(
                            context.l10n.noAssetsForFilter,
                            textAlign: TextAlign.center,
                          ),
                        )
                      else
                        SurfaceCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              for (
                                var index = 0;
                                index < visibleItems.length;
                                index++
                              ) ...[
                                _PerformanceTile(
                                  valuation: visibleItems[index],
                                ),
                                if (index != visibleItems.length - 1)
                                  const ThinDivider(),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: const MyFinBottomNav(
        selectedIndex: 0,
        allowSelectedDestinationNavigation: true,
      ),
    );
  }
}

class _SortIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final bool selected;
  final VoidCallback onTap;

  const _SortIconButton({
    required this.icon,
    required this.tooltip,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        radius: 20,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
          child: Icon(
            icon,
            size: 24,
            color: selected ? const Color(0xFF0E7490) : const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }
}

class _ProfitLossSummary extends StatelessWidget {
  final PortfolioValuation valuation;

  const _ProfitLossSummary({required this.valuation});

  @override
  Widget build(BuildContext context) {
    final isPositive = valuation.totalProfit >= 0;
    final color = isPositive
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [0, .48, .62, 1],
          colors: [
            Color(0xFFFBEFEF),
            Color(0xFFFFF9F9),
            Colors.white,
            Color(0xFFFBEFEF),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24D98B8B),
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.totalProfitLoss,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            '${valuation.totalProfit >= 0 ? '+' : ''}${formatCurrency(valuation.totalProfit)}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w400,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            formatPercent(valuation.profitPercent),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.currentPortfolioValue(
              formatCurrency(valuation.totalValue),
            ),
            style: const TextStyle(
              color: Color(0xFF475569),
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0F73C5) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF0F73C5) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF475569),
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF64748B),
                fontWeight: FontWeight.w400,
                fontSize: 10.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        constraints: const BoxConstraints(minWidth: 76),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0F73C5) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? const Color(0xFF0F73C5) : const Color(0xFFD7E0EA),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF475569),
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

class _CategoryPerformanceSummary {
  final double totalCost;
  final double currentValue;
  final double profitLoss;
  final double profitPercent;

  const _CategoryPerformanceSummary({
    required this.totalCost,
    required this.currentValue,
    required this.profitLoss,
    required this.profitPercent,
  });

  factory _CategoryPerformanceSummary.from(List<PortfolioItemValuation> items) {
    final totalCost = items.fold<double>(
      0,
      (sum, item) => sum + item.costInBaseCurrency,
    );
    final currentValue = items.fold<double>(
      0,
      (sum, item) => sum + item.currentValueInBaseCurrency,
    );
    final profitLoss = currentValue - totalCost;
    return _CategoryPerformanceSummary(
      totalCost: totalCost,
      currentValue: currentValue,
      profitLoss: profitLoss,
      profitPercent: totalCost <= 0 ? 0 : (profitLoss / totalCost) * 100,
    );
  }
}

class _CategorySummaryCard extends StatelessWidget {
  final String label;
  final _CategoryPerformanceSummary summary;
  final String baseCurrency;

  const _CategorySummaryCard({
    required this.label,
    required this.summary,
    required this.baseCurrency,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = summary.profitLoss >= 0;
    final profitColor = isPositive
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);
    final prefix = isPositive ? '+' : '-';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEF5)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF475569),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SummaryValueLine(
                  label: context.l10n.cost,
                  value: formatCurrency(summary.totalCost, baseCurrency),
                ),
                const SizedBox(height: 4),
                _SummaryValueLine(
                  label: context.l10n.current,
                  value: formatCurrency(summary.currentValue, baseCurrency),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$prefix${formatCurrency(summary.profitLoss.abs(), baseCurrency)}',
                style: TextStyle(
                  color: profitColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                formatPercent(summary.profitPercent),
                style: TextStyle(
                  color: profitColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryValueLine extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryValueLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 47,
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _PerformanceTile extends StatelessWidget {
  final PortfolioItemValuation valuation;

  const _PerformanceTile({required this.valuation});

  @override
  Widget build(BuildContext context) {
    final item = valuation.item;
    final title = item.name.isNotEmpty ? item.name : item.symbol;
    final isPositive = valuation.profitLossInBaseCurrency >= 0;
    final color = isPositive
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);

    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).push(noAnimationRoute(builder: (_) => AssetDetailPage(item: item))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFBAE6FD),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                item.symbol.isEmpty ? '?' : item.symbol.characters.first,
                style: const TextStyle(
                  color: Color(0xFF075985),
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF0F172A),
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: context.l10n.quantityWithUnit(
                            formatQuantity(item.quantity),
                          ),
                          style: const TextStyle(
                            color: Color(0xFF0369A1),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: ' • ${_categoryLabel(context, item.type)}',
                        ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w400,
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 104, maxWidth: 145),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    valuation.hasLivePrice
                        ? '${valuation.profitLossInBaseCurrency >= 0 ? '+' : ''}${formatCurrency(valuation.profitLossInBaseCurrency)}'
                        : context.l10n.livePriceUnavailable,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: valuation.hasLivePrice
                          ? color
                          : const Color(0xFF64748B),
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (valuation.hasLivePrice)
                    Text(
                      formatPercent(valuation.profitPercent),
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                      ),
                    )
                  else
                    Text(
                      context.l10n.couldNotCalculate,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w400,
                        fontSize: 10.5,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 3),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF94A3B8),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
