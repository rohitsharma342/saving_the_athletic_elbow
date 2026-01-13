import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_theme.dart';
import '../config/app_routes.dart';
import '../models/assessment_model.dart';
import '../models/athlete_model.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/risk_score_widget.dart';
import '../widgets/recommendation_card.dart';

class SummaryScreen extends StatelessWidget {
  final AssessmentModel assessment;
  final AthleteModel athlete;

  const SummaryScreen({
    super.key,
    required this.assessment,
    required this.athlete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Assessment Summary',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export/Share feature coming soon')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildScoreHeader(context),
            const SizedBox(height: 16),
            _buildMovementResults(context),
            const SizedBox(height: 16),
            _buildRecommendations(context),
            const SizedBox(height: 16),
            _buildNextAssessment(context),
            const SizedBox(height: 24),
            _buildActionButtons(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    athlete.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        color: Colors.white.withOpacity(0.7),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      athlete.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                          ),
                    ),
                    Text(
                      DateFormat('MMMM d, yyyy').format(assessment.assessmentDate),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white70,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fadeIn(),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                RiskScoreWidget(
                  score: assessment.overallScore,
                  size: 120,
                  showLabel: true,
                ).animate().fadeIn(delay: 200.ms).scale(begin: const Offset(0.8, 0.8)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: _getRiskColor(assessment.riskLevel).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _getRiskColor(assessment.riskLevel),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    '${assessment.riskLevel} Risk',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: _getRiskColor(assessment.riskLevel),
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
              ],
            ),
          ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }

  Widget _buildMovementResults(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Movement Results',
            style: Theme.of(context).textTheme.headlineSmall,
          ).animate().fadeIn(delay: 500.ms),
          const SizedBox(height: 12),
          ...assessment.movementResults.asMap().entries.map((entry) {
            final index = entry.key;
            final result = entry.value;
            return _buildMovementResultCard(context, result, index);
          }),
        ],
      ),
    );
  }

  Widget _buildMovementResultCard(BuildContext context, MovementResult result, int index) {
    final percentage = result.hasFullRange == true
        ? 100
        : ((result.degrees ?? 0) / result.normalRange * 100).round().clamp(0, 100);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _getStatusColor(result.status).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              '$percentage%',
              style: TextStyle(
                color: _getStatusColor(result.status),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        title: Text(
          result.movementName,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: _getStatusColor(result.status),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              result.status,
              style: TextStyle(
                color: _getStatusColor(result.status),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Measured',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      result.hasFullRange == true
                          ? 'Full Range'
                          : '${result.degrees ?? 0}°',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Normal Range',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      '${result.normalRange}°',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
                if (result.recommendations.isNotEmpty) ...[
                  const Divider(height: 24),
                  Text(
                    'Recommended Exercises:',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  ...result.recommendations.map((rec) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.fitness_center,
                              size: 16,
                              color: AppTheme.accentColor,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                rec,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: 600 + (index * 100))).slideX(begin: 0.1);
  }

  Widget _buildRecommendations(BuildContext context) {
    if (assessment.generalRecommendations.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'General Recommendations',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          ...assessment.generalRecommendations.asMap().entries.map((entry) {
            final index = entry.key;
            final rec = entry.value;
            return RecommendationCard(
              recommendation: rec,
              index: index,
              riskLevel: assessment.riskLevel,
            ).animate().fadeIn(delay: Duration(milliseconds: 1100 + (index * 100))).slideY(begin: 0.1);
          }),
        ],
      ),
    );
  }

  Widget _buildNextAssessment(BuildContext context) {
    if (assessment.nextAssessmentDate == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        color: AppTheme.primaryColor.withOpacity(0.05),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.event,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Assessment Due',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      DateFormat('MMMM d, yyyy').format(assessment.nextAssessmentDate!),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          CustomButton(
            text: 'Back to Dashboard',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.dashboard,
                (route) => false,
              );
            },
            icon: Icons.dashboard,
          ),
          const SizedBox(height: 12),
          CustomButton(
            text: 'Export PDF',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('PDF export coming soon')),
              );
            },
            isOutlined: true,
            icon: Icons.picture_as_pdf,
          ),
        ],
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
        return AppTheme.textSecondary;
    }
  }

  Color _getStatusColor(String status) {
    if (status.contains('Significantly')) {
      return AppTheme.highRiskColor;
    } else if (status.contains('Limited') || status.contains('Slightly')) {
      return AppTheme.mediumRiskColor;
    }
    return AppTheme.lowRiskColor;
  }
}