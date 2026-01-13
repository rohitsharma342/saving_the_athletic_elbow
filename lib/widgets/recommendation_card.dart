import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class RecommendationCard extends StatelessWidget {
  final String recommendation;
  final int index;
  final String riskLevel;

  const RecommendationCard({
    super.key,
    required this.recommendation,
    required this.index,
    required this.riskLevel,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getRiskColor(riskLevel);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                recommendation,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getRiskColor(String riskLevel) {
    switch (riskLevel) {
      case 'Low':
        return AppTheme.lowRiskColor;
      case 'Medium':
        return AppTheme.mediumRiskColor;
      case 'High':
        return AppTheme.highRiskColor;
      default:
        return AppTheme.primaryColor;
    }
  }
}