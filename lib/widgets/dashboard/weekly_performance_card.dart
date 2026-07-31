import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../l10n/l10n.dart';

class WeeklyPerformanceCard extends StatelessWidget {
  const WeeklyPerformanceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.changeText,
    required this.values,
    this.dates = const [],
    required this.isPositive,
    required this.color,
    required this.momentumLabel,
    required this.riskLabel,
    required this.riskColor,
    required this.dailyLabel,
    this.hasHistory = true,
  });

  final String title;
  final String subtitle;
  final String changeText;
  final List<double> values;
  final List<DateTime> dates;
  final bool isPositive;
  final Color color;
  final String momentumLabel;
  final String riskLabel;
  final Color riskColor;
  final String dailyLabel;
  final bool hasHistory;

  @override
  Widget build(BuildContext context) {
    return _SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _IconBox(
                icon: isPositive
                    ? Icons.trending_up_rounded
                    : Icons.trending_down_rounded,
                color: color,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              _TrendBadge(text: changeText, color: color),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 142,
            child: hasHistory
                ? TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 850),
                    curve: Curves.easeOutCubic,
                    builder: (context, progress, _) {
                      return CustomPaint(
                        painter: _WeeklyTrendPainter(
                          values: values,
                          dates: dates,
                          color: color,
                          progress: progress,
                        ),
                        child: const SizedBox.expand(),
                      );
                    },
                  )
                : Center(
                    child: Text(
                      context.l10n.performanceHistoryBuilding,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _PulseStat(
                  label: context.l10n.momentum,
                  value: momentumLabel,
                  color: color,
                ),
              ),
              Expanded(
                child: _PulseStat(
                  label: context.l10n.risk,
                  value: riskLabel,
                  color: riskColor,
                ),
              ),
              Expanded(
                child: _PulseStat(
                  label: context.l10n.dailyTrend,
                  value: dailyLabel,
                  color: const Color(0xFF008DB9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SurfaceCard extends StatelessWidget {
  const _SurfaceCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .045),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

class _TrendBadge extends StatelessWidget {
  const _TrendBadge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

class _PulseStat extends StatelessWidget {
  const _PulseStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black45,
            fontSize: 11,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _WeeklyTrendPainter extends CustomPainter {
  const _WeeklyTrendPainter({
    required this.values,
    required this.dates,
    required this.color,
    required this.progress,
  });

  final List<double> values;
  final List<DateTime> dates;
  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final gridPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..strokeWidth = 1;

    final chartBottom = size.height - 22;
    for (var i = 0; i < 4; i++) {
      final y = chartBottom * (i / 3);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);
    final range = (maxValue - minValue).abs() < .01 ? 1 : maxValue - minValue;

    Offset pointAt(int index) {
      final x = size.width * (index / (values.length - 1));
      final normalized = (values[index] - minValue) / range;
      final y =
          chartBottom - (normalized * chartBottom * .74) - (chartBottom * .13);
      return Offset(x, y);
    }

    final points = List<Offset>.generate(values.length, pointAt);
    final visibleSegments = ((points.length - 1) * progress).clamp(
      0,
      points.length - 1,
    );
    final fullSegments = visibleSegments.floor();
    final partial = visibleSegments - fullSegments;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i <= fullSegments; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    if (fullSegments < points.length - 1) {
      final a = points[fullSegments];
      final b = points[fullSegments + 1];
      path.lineTo(
        a.dx + (b.dx - a.dx) * partial,
        a.dy + (b.dy - a.dy) * partial,
      );
    }

    final areaPath = Path.from(path)
      ..lineTo(size.width * progress, chartBottom)
      ..lineTo(0, chartBottom)
      ..close();

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withValues(alpha: .18), color.withValues(alpha: .02)],
      ).createShader(Offset.zero & size);

    canvas.drawPath(areaPath, areaPaint);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 3.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = color;
    for (var i = 0; i < points.length; i++) {
      if (i / (points.length - 1) <= progress) {
        canvas.drawCircle(points[i], 4, dotPaint);
        canvas.drawCircle(
          points[i],
          7,
          Paint()..color = color.withValues(alpha: .12),
        );
        _drawCenteredText(
          canvas,
          '${values[i] >= 0 ? '+' : ''}${values[i].toStringAsFixed(1)}%',
          Offset(points[i].dx, (points[i].dy - 17).clamp(0, chartBottom - 16)),
          color,
          size: size,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        );
        final day = i < dates.length ? dates[i].day.toString() : '${i + 1}';
        _drawCenteredText(
          canvas,
          day,
          Offset(points[i].dx, chartBottom + 6),
          const Color(0xFF94A3B8),
          size: size,
          fontSize: 9,
          fontWeight: FontWeight.w500,
        );
      }
    }
  }

  void _drawCenteredText(
    Canvas canvas,
    String text,
    Offset center,
    Color color, {
    required Size size,
    required double fontSize,
    required FontWeight fontWeight,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    final x = (center.dx - painter.width / 2).clamp(
      0.0,
      size.width - painter.width,
    );
    painter.paint(canvas, Offset(x, center.dy));
  }

  @override
  bool shouldRepaint(covariant _WeeklyTrendPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.dates != dates ||
        oldDelegate.color != color ||
        oldDelegate.progress != progress;
  }
}
