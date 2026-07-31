import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';

class IntelligenceAIDecisionCard extends StatelessWidget {
  final List<String> strengths;
  final List<String> warnings;
  final String riskLevel;
  final String investmentStyle;

  const IntelligenceAIDecisionCard({
    super.key,
    required this.strengths,
    required this.warnings,
    required this.riskLevel,
    required this.investmentStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.psychology, color: Colors.indigo),
                const SizedBox(width: 8),
                Text(
                  context.l10n.aiDecision,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            if (strengths.isNotEmpty) ...[
              Text(
                '🟢 ${context.l10n.strengths}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),

              ...strengths
                  .take(2)
                  .map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        "• $e",
                        style: const TextStyle(fontSize: 14, height: 1.3),
                      ),
                    ),
                  ),

              const SizedBox(height: 18),
            ],

            if (warnings.isNotEmpty) ...[
              Text(
                '🟡 ${context.l10n.attention}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),

              ...warnings
                  .take(2)
                  .map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        "• $e",
                        style: const TextStyle(fontSize: 14, height: 1.3),
                      ),
                    ),
                  ),

              const SizedBox(height: 18),
            ],

            const Divider(),

            const SizedBox(height: 12),

            Text(
              '${context.l10n.riskLevel}: $riskLevel',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),

            const SizedBox(height: 6),

            Text(
              '${context.l10n.investmentStyle}: $investmentStyle',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}
