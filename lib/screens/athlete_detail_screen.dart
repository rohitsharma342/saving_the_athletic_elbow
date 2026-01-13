import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_theme.dart';
import '../config/app_routes.dart';
import '../models/athlete_model.dart';
import '../models/assessment_model.dart';
import '../controllers/assessment_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/risk_score_widget.dart';
import '../widgets/empty_state_widget.dart';

class AthleteDetailScreen extends StatefulWidget {
  final AthleteModel athlete;

  const AthleteDetailScreen({super.key, required this.athlete});

  @override
  State<AthleteDetailScreen> createState() => _AthleteDetailScreenState();
}

class _AthleteDetailScreenState extends State<AthleteDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssessmentController>().loadAssessmentHistory(widget.athlete.id);
    });
  }

  void _startAssessment() {
    context.read<AssessmentController>().startNewAssessment();
    Navigator.pushNamed(
      context,
      AppRoutes.assessment,
      arguments: widget.athlete,
    );
  }

  void _viewAssessment(AssessmentModel assessment) {
    Navigator.pushNamed(
      context,
      AppRoutes.summary,
      arguments: {
        'assessment': assessment,
        'athlete': widget.athlete,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Athlete Profile',
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit feature coming soon')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 16),
            _buildActionSection(),
            const SizedBox(height: 16),
            _buildAssessmentHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    widget.athlete.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        size: 40,
                        color: AppTheme.primaryColor.withOpacity(0.5),
                      );
                    },
                  ),
                ),
              ).animate().fadeIn().scale(begin: const Offset(0.8, 0.8)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.athlete.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.athlete.position} • ${widget.athlete.team}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                    const SizedBox(height: 4),
                    Text(
                      'Age: ${widget.athlete.age}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1),
                  ],
                ),
              ),
              if (widget.athlete.riskLevel != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getRiskColor(widget.athlete.riskLevel!).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _getRiskColor(widget.athlete.riskLevel!),
                    ),
                  ),
                  child: Text(
                    '${widget.athlete.riskLevel} Risk',
                    style: TextStyle(
                      color: _getRiskColor(widget.athlete.riskLevel!),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms).scale(begin: const Offset(0.8, 0.8)),
            ],
          ),
          if (widget.athlete.lastAssessmentDate != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Last Assessment',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  Text(
                    DateFormat('MMM d, yyyy').format(widget.athlete.lastAssessmentDate!),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.primaryColor,
                        ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ],
      ),
    );
  }

  Widget _buildActionSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomButton(
        text: 'Start New Assessment',
        icon: Icons.play_arrow_rounded,
        onPressed: _startAssessment,
      ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
    );
  }

  Widget _buildAssessmentHistory() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Assessment History',
            style: Theme.of(context).textTheme.headlineSmall,
          ).animate().fadeIn(delay: 700.ms),
          const SizedBox(height: 16),
          Consumer<AssessmentController>(
            builder: (context, controller, _) {
              final history = controller.getAssessmentHistory(widget.athlete.id);

              if (history.isEmpty) {
                return EmptyStateWidget(
                  icon: Icons.history,
                  title: 'No Assessments Yet',
                  message: 'Start your first assessment to track elbow health',
                  compact: true,
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final assessment = history[index];
                  return _buildHistoryCard(assessment, index);
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(AssessmentModel assessment, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _viewAssessment(assessment),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              RiskScoreWidget(
                score: assessment.overallScore,
                size: 56,
                showLabel: false,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('MMMM d, yyyy').format(assessment.assessmentDate),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _getRiskColor(assessment.riskLevel),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${assessment.riskLevel} Risk',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: _getRiskColor(assessment.riskLevel),
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: AppTheme.textSecondary.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: 800 + (index * 100))).slideX(begin: 0.1);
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
}