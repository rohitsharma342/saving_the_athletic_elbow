import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_theme.dart';
import '../config/app_routes.dart';
import '../config/constants.dart';
import '../models/athlete_model.dart';
import '../controllers/assessment_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/movement_input_widget.dart';
import '../widgets/assessment_progress_indicator.dart';

class AssessmentScreen extends StatefulWidget {
  final AthleteModel athlete;

  const AssessmentScreen({super.key, required this.athlete});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final controller = context.read<AssessmentController>();
    final assessment = await controller.submitAssessment(widget.athlete);

    if (assessment != null && mounted) {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.summary,
        arguments: {
          'assessment': assessment,
          'athlete': widget.athlete,
        },
      );
    }
  }

  void _handleNext() {
    final controller = context.read<AssessmentController>();
    if (controller.nextStep()) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _handlePrevious() {
    final controller = context.read<AssessmentController>();
    controller.previousStep();
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit Assessment?'),
            content: const Text('Your progress will be lost if you exit now.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorColor,
                ),
                child: const Text('Exit'),
              ),
            ],
          ),
        );
        return shouldPop ?? false;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Assessment',
          showBackButton: true,
        ),
        body: Consumer<AssessmentController>(
          builder: (context, controller, _) {
            return Column(
              children: [
                _buildHeader(controller),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.totalSteps,
                    itemBuilder: (context, index) {
                      final movement = AppConstants.movementPatterns[index];
                      return _buildMovementPage(movement, controller);
                    },
                  ),
                ),
                _buildNavigationButtons(controller),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(AssessmentController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.athlete.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        color: AppTheme.primaryColor.withOpacity(0.5),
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
                      widget.athlete.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'Movement Assessment',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Text(
                '${controller.currentStep + 1}/${controller.totalSteps}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.primaryColor,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AssessmentProgressIndicator(
            currentStep: controller.currentStep,
            totalSteps: controller.totalSteps,
          ),
        ],
      ),
    );
  }

  Widget _buildMovementPage(String movement, AssessmentController controller) {
    final input = controller.currentInputs[movement];
    final description = AppConstants.movementDescriptions[movement] ?? '';
    final normalRange = AppConstants.normalRanges[movement] ?? 90;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            movement,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ).animate().fadeIn().slideY(begin: -0.1),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 100.ms),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Normal Range: $normalRange°',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 32),
          MovementInputWidget(
            movement: movement,
            hasFullRange: input?.hasFullRange,
            degrees: input?.degrees,
            onHasFullRangeChanged: (value) {
              controller.updateInput(movement, hasFullRange: value);
            },
            onDegreesChanged: (value) {
              controller.updateInput(movement, degrees: value);
            },
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
          if (controller.errorMessage != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.errorColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.errorColor.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: AppTheme.errorColor, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      controller.errorMessage!,
                      style: const TextStyle(color: AppTheme.errorColor, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().shake(),
          ],
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(AssessmentController controller) {
    final isFirstStep = controller.currentStep == 0;
    final isLastStep = controller.currentStep == controller.totalSteps - 1;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (!isFirstStep)
              Expanded(
                child: CustomButton(
                  text: 'Previous',
                  onPressed: _handlePrevious,
                  isOutlined: true,
                ),
              ),
            if (!isFirstStep) const SizedBox(width: 16),
            Expanded(
              flex: isFirstStep ? 1 : 1,
              child: isLastStep
                  ? CustomButton(
                      text: 'Submit',
                      onPressed: _handleSubmit,
                      isLoading: controller.isSubmitting,
                      icon: Icons.check,
                    )
                  : CustomButton(
                      text: 'Next',
                      onPressed: _handleNext,
                      icon: Icons.arrow_forward,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}