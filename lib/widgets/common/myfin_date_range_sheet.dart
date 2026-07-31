import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';

class MyFinDateRangeSheet extends StatefulWidget {
  final DateTimeRange? initialRange;
  final DateTime firstDate;
  final DateTime lastDate;

  MyFinDateRangeSheet({
    super.key,
    this.initialRange,
    DateTime? firstDate,
    DateTime? lastDate,
  }) : firstDate = firstDate ?? DateTime(2000),
       lastDate = lastDate ?? DateTime.now();

  @override
  State<MyFinDateRangeSheet> createState() => _MyFinDateRangeSheetState();
}

class _MyFinDateRangeSheetState extends State<MyFinDateRangeSheet> {
  DateTime? _start;
  DateTime? _end;

  @override
  void initState() {
    super.initState();
    _start = widget.initialRange?.start;
    _end = widget.initialRange?.end;
  }

  void _selectDay(DateTime date) {
    setState(() {
      if (_start == null || _end != null || date.isBefore(_start!)) {
        _start = date;
        _end = null;
      } else {
        _end = date;
      }
    });
  }

  String _dateLabel(DateTime? date) {
    if (date == null) return context.l10n.notSelected;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final initialDate = _end ?? _start ?? widget.lastDate;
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
                      context.l10n.dateRange,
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
              child: Row(
                children: [
                  Expanded(
                    child: _DateValue(
                      label: context.l10n.start,
                      value: _dateLabel(_start),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _DateValue(
                      label: context.l10n.end,
                      value: _dateLabel(_end),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 380,
                  height: 310,
                  child: Theme(
                    data: _compactCalendarTheme(context),
                    child: CalendarDatePicker(
                      initialDate: initialDate,
                      firstDate: widget.firstDate,
                      lastDate: widget.lastDate,
                      onDateChanged: _selectDay,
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
                  onPressed: _start != null && _end != null
                      ? () => Navigator.pop(
                          context,
                          DateTimeRange(start: _start!, end: _end!),
                        )
                      : null,
                  child: Text(context.l10n.applyDateRange),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ThemeData _compactCalendarTheme(BuildContext context) {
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
}

class _DateValue extends StatelessWidget {
  final String label;
  final String value;

  const _DateValue({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
