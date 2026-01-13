import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../config/app_theme.dart';

class RiskScoreWidget extends StatelessWidget {
  final int score;
  final double size;
  final bool showLabel;

  const RiskScoreWidget({
    super.key,
    required this.score,
    this.size = 80,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getScoreColor(score);
    final percentage = score / 100;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularPercentIndicator(
          radius: size / 2,
          lineWidth: size * 0.1,
          percent: percentage.clamp(0.0, 1.0),
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$score',
                style: TextStyle(
                  fontSize: size * 0.3,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              if (showLabel && size > 60)
                Text(
                  'Score',
                  style: TextStyle(
                    fontSize: size * 0.12,
                    color: AppTheme.textSecondary,
                  ),
                ),
            ],
          ),
          progressColor: color,
          backgroundColor: color.withOpacity(0.2),
          circularStrokeCap: CircularStrokeCap.round,
          animation: true,
          animationDuration: 1000,
        ),
      ],
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 80) {
      return AppTheme.lowRiskColor;
    } else if (score >= 60) {
      return AppTheme.mediumRiskColor;
    }
    return AppTheme.highRiskColor;
  }
}