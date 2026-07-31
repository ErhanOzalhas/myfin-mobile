import 'package:flutter/material.dart';
import 'package:myfin_mobile/widgets/profile/active_profile_bar.dart';
import 'package:myfin_mobile/widgets/navigation/myfin_back_button.dart';

import '../../models/dashboard_summary.dart';
import '../../l10n/ai_text_localizer.dart';
import '../../l10n/l10n.dart';
import '../../models/portfolio_item.dart';
import '../../models/portfolio_performance.dart';
import '../../repositories/dashboard_repository.dart';
import '../../repositories/portfolio_repository.dart';
import '../../services/portfolio_performance_service.dart';
import '../../services/report_export_service.dart';
import '../../services/subscription_service.dart';
import '../../utils/premium_gate.dart';
import '../../widgets/common/report_row.dart';
import '../../widgets/common/myfin_date_range_sheet.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/dashboard/weekly_performance_card.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';
import '../../utils/myfin_formatters.dart';

class PerformanceReportPage extends StatefulWidget {
  const PerformanceReportPage({super.key});

  @override
  State<PerformanceReportPage> createState() => _PerformanceReportPageState();
}

enum _PerformanceRange { today, threeDays, sevenDays, oneMonth, custom }

class _PerformanceReportPageState extends State<PerformanceReportPage> {
  _PerformanceRange _range = _PerformanceRange.sevenDays;
  DateTimeRange? _customRange;
  PortfolioPerformance? _lastPerformance;

  static const List<_PerformanceRange> _ranges = _PerformanceRange.values;

  String _rangeLabel(BuildContext context, _PerformanceRange range) =>
      switch (range) {
        _PerformanceRange.today => context.l10n.today,
        _PerformanceRange.threeDays => context.l10n.threeDays,
        _PerformanceRange.sevenDays => context.l10n.sevenDayRange,
        _PerformanceRange.oneMonth => context.l10n.oneMonthRange,
        _PerformanceRange.custom => context.l10n.custom,
      };

  Future<DashboardSummary> _loadDashboardSummary(List<PortfolioItem> items) {
    return DashboardRepository.instance.calculate(items);
  }

  DashboardSummary _fallbackSummary(List<PortfolioItem> items) {
    final totalCost = items.fold<double>(
      0,
      (sum, item) => sum + item.totalCost,
    );

    return DashboardSummary(
      totalCost: totalCost,
      currentValue: totalCost,
      profitLoss: 0,
      profitPercent: 0,
      bestPerformer: null,
      bestPerformance: 0,
      worstPerformer: null,
      worstPerformance: 0,
    );
  }

  DateTimeRange _selectedDateRange() {
    final end = DateTime.now();
    if (_range == _PerformanceRange.custom && _customRange != null) {
      return _customRange!;
    }
    final days = switch (_range) {
      _PerformanceRange.today => 1,
      _PerformanceRange.threeDays => 3,
      _PerformanceRange.oneMonth => 30,
      _ => 7,
    };
    return DateTimeRange(
      start: DateTime(
        end.year,
        end.month,
        end.day,
      ).subtract(Duration(days: days - 1)),
      end: end,
    );
  }

  Future<void> _selectRange(_PerformanceRange range) async {
    if (range != _PerformanceRange.custom) {
      setState(() => _range = range);
      return;
    }
    final now = DateTime.now();
    final selected = await showModalBottomSheet<DateTimeRange>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: .62),
      backgroundColor: Colors.transparent,
      builder: (_) => MyFinDateRangeSheet(
        initialRange:
            _customRange ??
            DateTimeRange(
              start: now.subtract(const Duration(days: 29)),
              end: now,
            ),
        firstDate: DateTime(now.year - 5),
        lastDate: now,
      ),
    );
    if (selected == null || !mounted) return;
    setState(() {
      _customRange = selected;
      _range = range;
    });
  }

  Future<void> _exportReport(ReportFileType type) async {
    final plan = await SubscriptionService.instance.refresh(force: true);
    if (!mounted) return;
    if (!plan.isPremium) {
      await showPremiumPaywall(
        context,
        reason: context.l10n.premiumReportRequired,
      );
      return;
    }
    final performance = _lastPerformance;
    if (performance == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.reportDataWaiting)));
      return;
    }
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null
        ? const Rect.fromLTWH(0, 0, 1, 1)
        : box.localToGlobal(Offset.zero) & box.size;
    try {
      await ReportExportService.instance.sharePerformance(
        performance: performance,
        rangeLabel: _rangeLabel(context, _range),
        type: type,
        shareOrigin: origin,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.reportCreateFailed('$error'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(context.l10n.performanceReport),
        ),
        centerTitle: false,
        actions: [
          PopupMenuButton<ReportFileType>(
            tooltip: context.l10n.reportCreate,
            onSelected: _exportReport,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: ReportFileType.pdf,
                child: Row(
                  children: [
                    Icon(
                      Icons.picture_as_pdf_rounded,
                      color: Color(0xFFDC2626),
                    ),
                    const SizedBox(width: 12),
                    Text(context.l10n.pdfReport),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ReportFileType.excel,
                child: Row(
                  children: [
                    const Icon(
                      Icons.table_chart_rounded,
                      color: Color(0xFF16A34A),
                    ),
                    const SizedBox(width: 12),
                    Text(context.l10n.excelReport),
                  ],
                ),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.only(left: 6, right: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.l10n.reportCreate,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF087EA4),
                    ),
                  ),
                  const SizedBox(width: 1),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 17,
                    color: Color(0xFF087EA4),
                  ),
                  const SizedBox(width: 5),
                  const Icon(Icons.ios_share_rounded),
                ],
              ),
            ),
          ),
        ],
        bottom: const ActiveProfileBar(),
      ),
      body: SafeArea(
        child: StreamBuilder<List<PortfolioItem>>(
          stream: PortfolioRepository.instance.watchPortfolio(),
          builder: (context, snapshot) {
            final items = snapshot.data ?? <PortfolioItem>[];

            return FutureBuilder<DashboardSummary>(
              future: _loadDashboardSummary(items),
              builder: (context, summarySnapshot) {
                final summary = summarySnapshot.data ?? _fallbackSummary(items);
                final selectedRange = _selectedDateRange();
                return FutureBuilder<PortfolioPerformance>(
                  future: PortfolioPerformanceService.instance.load(
                    items: items,
                    start: selectedRange.start,
                    end: selectedRange.end,
                  ),
                  builder: (context, performanceSnapshot) {
                    final performance = performanceSnapshot.data;
                    if (performance != null) _lastPerformance = performance;
                    final hasHistory = performance?.hasHistory ?? false;
                    final isPositive = performance?.isPositive ?? true;
                    final color = isPositive
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFDC2626);
                    return ListView(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: _ranges.map((range) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(_rangeLabel(context, range)),
                                  selected: range == _range,
                                  showCheckmark: false,
                                  selectedColor: const Color(0xFF0F73C5),
                                  backgroundColor: Colors.white,
                                  labelStyle: TextStyle(
                                    color: range == _range
                                        ? Colors.white
                                        : const Color(0xFF475569),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  onSelected: (_) => _selectRange(range),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 14),
                        WeeklyPerformanceCard(
                          title: context.l10n.rangePerformance(
                            _rangeLabel(context, _range),
                          ),
                          subtitle: hasHistory
                              ? context.l10n.actualDailyPortfolioCloses
                              : context.l10n.performanceHistoryBuilding,
                          changeText: formatPercent(
                            performance?.totalReturnPercent ?? 0,
                          ),
                          values: performance?.chartValues ?? const [],
                          dates:
                              performance?.snapshots
                                  .map((snapshot) => snapshot.capturedAt)
                                  .toList() ??
                              const [],
                          isPositive: isPositive,
                          color: color,
                          momentumLabel: performance == null
                              ? context.l10n.waiting
                              : AiTextLocalizer.text(
                                  context,
                                  performance.momentumLabel,
                                ),
                          riskLabel: performance == null
                              ? context.l10n.waiting
                              : AiTextLocalizer.text(
                                  context,
                                  performance.riskLabel,
                                ),
                          riskColor: _riskColor(performance),
                          dailyLabel: formatPercent(
                            performance?.averageDailyReturnPercent ?? 0,
                          ),
                          hasHistory: hasHistory,
                        ),
                        const SizedBox(height: 14),
                        SurfaceCard(
                          child: Column(
                            children: [
                              ReportRow(
                                label: context.l10n.totalPortfolio,
                                value: formatCurrency(summary.currentValue),
                              ),
                              ReportRow(
                                label: context.l10n.totalProfitLoss,
                                value:
                                    '${summary.profitLoss >= 0 ? '+' : ''}${formatCurrency(summary.profitLoss)}',
                              ),
                              ReportRow(
                                label: context.l10n.returnRate,
                                value: formatPercent(
                                  performance?.totalReturnPercent ?? 0,
                                ),
                              ),
                              ReportRow(
                                label: context.l10n.netCapitalMovement,
                                value: formatCurrency(
                                  performance?.netContribution ?? 0,
                                ),
                              ),
                              ReportRow(
                                label: context.l10n.trackedAssets,
                                value: '${items.length}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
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

Color _riskColor(PortfolioPerformance? performance) {
  if (performance == null || !performance.hasHistory) {
    return const Color(0xFF64748B);
  }
  if (performance.volatilityPercent >= 3) return const Color(0xFFDC2626);
  if (performance.volatilityPercent >= 1.25) {
    return const Color(0xFFF59E0B);
  }
  return const Color(0xFF16A34A);
}
