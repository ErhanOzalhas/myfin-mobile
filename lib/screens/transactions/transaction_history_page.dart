import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:myfin_mobile/widgets/profile/active_profile_bar.dart';
import 'package:myfin_mobile/widgets/navigation/myfin_back_button.dart';

import '../../l10n/l10n.dart';
import '../../repositories/portfolio_repository.dart';
import '../../services/portfolio_rebuild_service.dart';
import '../../utils/myfin_formatters.dart';
import '../../widgets/common/icon_box.dart';
import '../../widgets/common/myfin_date_range_sheet.dart';
import '../../widgets/common/surface_card.dart';
import '../../widgets/navigation/myfin_bottom_nav.dart';
import 'transaction_detail_page.dart';
import 'transaction_entry_page.dart';
import '../../utils/no_animation_route.dart';

enum _HistoryPeriod { sevenDays, oneMonth, threeMonths, sixMonths, custom }

class TransactionHistoryPage extends StatefulWidget {
  final bool showBottomNav;
  final String? symbolFilter;

  const TransactionHistoryPage({
    super.key,
    this.showBottomNav = true,
    this.symbolFilter,
  });

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  static bool _portfolioReconciledThisSession = false;
  _HistoryPeriod _period = _HistoryPeriod.oneMonth;
  DateTimeRange? _customRange;

  @override
  void initState() {
    super.initState();
    if (!_portfolioReconciledThisSession) {
      _portfolioReconciledThisSession = true;
      PortfolioRebuildService().rebuildFromTransactions().catchError((error) {
        debugPrint('İşlem geçmişi portföy mutabakatı yapılamadı: $error');
      });
    }
  }

  String _formatDate(dynamic value) {
    if (value is Timestamp) return _plainDate(value.toDate());
    return '-';
  }

  String _plainDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  DateTime _monthsAgo(DateTime date, int months) {
    final monthIndex = date.year * 12 + date.month - 1 - months;
    final year = monthIndex ~/ 12;
    final month = monthIndex % 12 + 1;
    final day = date.day.clamp(1, DateUtils.getDaysInMonth(year, month));
    return DateTime(year, month, day);
  }

  bool _isInSelectedPeriod(Map<String, dynamic> data) {
    final rawDate = data['transactionDate'] ?? data['createdAt'];
    if (rawDate is! Timestamp) return false;
    final date = rawDate.toDate();
    final now = DateTime.now();
    late DateTime start;
    var end = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

    switch (_period) {
      case _HistoryPeriod.sevenDays:
        start = DateTime(
          now.year,
          now.month,
          now.day,
        ).subtract(const Duration(days: 6));
      case _HistoryPeriod.oneMonth:
        start = _monthsAgo(now, 1);
      case _HistoryPeriod.threeMonths:
        start = _monthsAgo(now, 3);
      case _HistoryPeriod.sixMonths:
        start = _monthsAgo(now, 6);
      case _HistoryPeriod.custom:
        final range = _customRange;
        if (range == null) return true;
        start = DateTime(range.start.year, range.start.month, range.start.day);
        end = DateTime(
          range.end.year,
          range.end.month,
          range.end.day,
          23,
          59,
          59,
          999,
        );
    }
    return !date.isBefore(start) && !date.isAfter(end);
  }

  Future<void> _selectPeriod(_HistoryPeriod period) async {
    if (period != _HistoryPeriod.custom) {
      setState(() => _period = period);
      return;
    }
    final range = await showModalBottomSheet<DateTimeRange>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: .62),
      backgroundColor: Colors.transparent,
      builder: (_) => MyFinDateRangeSheet(initialRange: _customRange),
    );
    if (!mounted || range == null) return;
    setState(() {
      _period = _HistoryPeriod.custom;
      _customRange = range;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const MyFinBackButton(),
        title: Text(
          widget.symbolFilter == null || widget.symbolFilter!.isEmpty
              ? context.l10n.transactionHistory
              : '${widget.symbolFilter} ${context.l10n.transactionHistory}',
        ),
        centerTitle: false,
        bottom: const ActiveProfileBar(),
      ),
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: PortfolioRepository.instance.watchTransactions(),
          builder: (context, snapshot) {
            final docs = snapshot.data?.docs ?? [];
            final symbolDocs =
                widget.symbolFilter == null || widget.symbolFilter!.isEmpty
                ? docs
                : docs.where((doc) {
                    final symbol = (doc.data()['symbol'] ?? '').toString();
                    return symbol.toUpperCase() ==
                        widget.symbolFilter!.toUpperCase();
                  }).toList();
            final visibleDocs = symbolDocs
                .where((doc) => _isInSelectedPeriod(doc.data()))
                .toList(growable: false);

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
              children: [
                _PeriodSelector(selected: _period, onSelected: _selectPeriod),
                const SizedBox(height: 14),
                SurfaceCard(
                  child: Text(
                    visibleDocs.isEmpty
                        ? context.l10n.noTransactionRecords
                        : context.l10n.transactionRecordsFound(
                            visibleDocs.length,
                          ),
                    style: const TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w400,
                      height: 1.35,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final doc in visibleDocs)
                  _TransactionHistoryTile(
                    transactionId: doc.id,
                    data: doc.data(),
                    formattedDate: _formatDate(
                      doc.data()['transactionDate'] ?? doc.data()['createdAt'],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? const MyFinBottomNav(
              selectedIndex: 2,
              allowSelectedDestinationNavigation: true,
            )
          : null,
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final _HistoryPeriod selected;
  final ValueChanged<_HistoryPeriod> onSelected;

  const _PeriodSelector({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final periods = <(_HistoryPeriod, String)>[
      (_HistoryPeriod.sevenDays, context.l10n.sevenDays),
      (_HistoryPeriod.oneMonth, context.l10n.oneMonth),
      (_HistoryPeriod.threeMonths, context.l10n.threeMonths),
      (_HistoryPeriod.sixMonths, context.l10n.sixMonths),
      (_HistoryPeriod.custom, context.l10n.custom),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int index = 0; index < periods.length; index++) ...[
            InkWell(
              onTap: () => onSelected(periods[index].$1),
              borderRadius: BorderRadius.circular(12),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  color: selected == periods[index].$1
                      ? const Color(0xFF0F73C5)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected == periods[index].$1
                        ? const Color(0xFF0F73C5)
                        : const Color(0xFFD7DEE8),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      periods[index].$2,
                      style: TextStyle(
                        color: selected == periods[index].$1
                            ? Colors.white
                            : const Color(0xFF334155),
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (index != periods.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _TransactionHistoryTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final String formattedDate;
  final String transactionId;

  const _TransactionHistoryTile({
    required this.data,
    required this.formattedDate,
    required this.transactionId,
  });

  Future<void> _deleteTransaction(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.deleteTransaction),
        content: Text(dialogContext.l10n.deleteTransactionQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(dialogContext.l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(dialogContext.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await PortfolioRepository.instance.deleteTransaction(transactionId);
    await PortfolioRebuildService().rebuildFromTransactions();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.transactionDeleted)));
  }

  void _editTransaction(BuildContext context) {
    Navigator.of(context).push(
      noAnimationRoute(
        builder: (_) => TransactionEntryPage(
          transactionId: transactionId,
          transactionData: data,
          formattedDate: formattedDate,
        ),
      ),
    );
  }

  void _viewTransaction(BuildContext context) {
    Navigator.of(context).push(
      noAnimationRoute(
        builder: (_) => TransactionDetailPage(
          transactionId: transactionId,
          data: data,
          formattedDate: formattedDate,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final symbol = (data['symbol'] ?? '-').toString();
    final assetName = (data['assetName'] ?? '').toString();
    final type = (data['type'] ?? '-').toString();
    final quantity = (data['quantity'] as num?)?.toDouble() ?? 0;
    final price = (data['price'] as num?)?.toDouble() ?? 0;
    final total = (data['total'] as num?)?.toDouble() ?? 0;
    final currency = (data['currency'] ?? 'TRY').toString();
    final hasChanges =
        data['wasEdited'] == true ||
        data['updatedAt'] != null ||
        (data['changeHistory'] is List &&
            (data['changeHistory'] as List).isNotEmpty);

    final isSell = type == 'Satış';
    final color = isSell ? const Color(0xFFDC2626) : const Color(0xFF16A34A);
    final icon = isSell ? Icons.south_west_rounded : Icons.north_east_rounded;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SurfaceCard(
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconBox(icon: icon, color: color),
                    if (hasChanges)
                      Positioned(
                        right: -1,
                        top: -1,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        assetName.isEmpty || assetName == symbol
                            ? symbol
                            : '$symbol • $assetName',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: type,
                              style: TextStyle(color: color),
                            ),
                            TextSpan(
                              text:
                                  ' • ${formatQuantity(quantity)} ${context.l10n.quantity} • ${context.l10n.unitPrice}: ${formatCurrency(price, currency)} • $formattedDate',
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatCurrency(total, currency),
                      style: const TextStyle(
                        color: Color(0xFF0F3150),
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      context.l10n.transactionAmount,
                      style: const TextStyle(
                        color: Colors.black45,
                        fontWeight: FontWeight.w400,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (hasChanges) ...[
                  const Icon(
                    Icons.history_rounded,
                    size: 13,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    context.l10n.cashMovementEdited,
                    style: const TextStyle(
                      color: Colors.black45,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                ],
                _CompactAction(
                  label: context.l10n.view,
                  onTap: () => _viewTransaction(context),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    '·',
                    style: TextStyle(color: Colors.black38, fontSize: 12),
                  ),
                ),
                _CompactAction(
                  label: context.l10n.edit,
                  onTap: () => _editTransaction(context),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    '·',
                    style: TextStyle(color: Colors.black38, fontSize: 12),
                  ),
                ),
                _CompactAction(
                  label: context.l10n.delete,
                  color: const Color(0xFFDC2626),
                  onTap: () => _deleteTransaction(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactAction extends StatelessWidget {
  const _CompactAction({
    required this.label,
    required this.onTap,
    this.color = const Color(0xFF0E7490),
  });

  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
