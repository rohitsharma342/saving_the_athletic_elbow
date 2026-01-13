import 'dart:math';
import '../models/assessment_model.dart';
import '../controllers/assessment_controller.dart';
import '../config/constants.dart';

class RiskCalculatorService {
  static AssessmentModel calculateRisk({
    required String athleteId,
    required Map<String, MovementInput> inputs,
  }) {
    List<MovementResult> results = [];
    int totalScore = 0;
    int movementCount = 0;

    for (var movement in AppConstants.movementPatterns) {
      final input = inputs[movement]!;
      final normalRange = AppConstants.normalRanges[movement]!;
      final recommendations = <String>[];
      String status;
      int movementScore;

      if (input.hasFullRange == true) {
        status = 'Normal';
        movementScore = 100;
      } else {
        final degrees = input.degrees ?? 0;
        final percentage = (degrees / normalRange * 100).round();
        
        if (percentage >= 90) {
          status = 'Normal';
          movementScore = 90 + (percentage - 90);
        } else if (percentage >= 75) {
          status = 'Slightly Limited';
          movementScore = 70 + ((percentage - 75) * 1.3).round();
          recommendations.add(AppConstants.exerciseRecommendations[movement]![0]);
        } else if (percentage >= 60) {
          status = 'Limited';
          movementScore = 50 + ((percentage - 60) * 1.3).round();
          recommendations.addAll(AppConstants.exerciseRecommendations[movement]!.take(2));
        } else {
          status = 'Significantly Limited';
          movementScore = max(20, (percentage * 0.8).round());
          recommendations.addAll(AppConstants.exerciseRecommendations[movement]!);
        }
      }

      totalScore += movementScore;
      movementCount++;

      results.add(MovementResult(
        movementName: movement,
        hasFullRange: input.hasFullRange,
        degrees: input.degrees,
        normalRange: normalRange,
        status: status,
        recommendations: recommendations,
      ));
    }

    final overallScore = (totalScore / movementCount).round();
    String riskLevel;
    List<String> generalRecommendations = [];

    if (overallScore >= 80) {
      riskLevel = 'Low';
      generalRecommendations = [
        'Continue current stretching routine',
        'Maintain proper warm-up before activities',
        'Monitor for any changes in mobility',
      ];
    } else if (overallScore >= 60) {
      riskLevel = 'Medium';
      generalRecommendations = [
        'Increase daily stretching frequency',
        'Consider physical therapy consultation',
        'Modify training intensity as needed',
        'Focus on areas with limited mobility',
      ];
    } else {
      riskLevel = 'High';
      generalRecommendations = [
        'Immediate physical therapy evaluation recommended',
        'Reduce or cease high-impact activities',
        'Daily comprehensive stretching program required',
        'Consider medical consultation for underlying issues',
        'Close monitoring and frequent reassessments needed',
      ];
    }

    int daysUntilNext;
    if (riskLevel == 'High') {
      daysUntilNext = 14;
    } else if (riskLevel == 'Medium') {
      daysUntilNext = 30;
    } else {
      daysUntilNext = 90;
    }

    return AssessmentModel(
      id: 'assessment_${DateTime.now().millisecondsSinceEpoch}',
      athleteId: athleteId,
      assessmentDate: DateTime.now(),
      movementResults: results,
      overallScore: overallScore,
      riskLevel: riskLevel,
      generalRecommendations: generalRecommendations,
      nextAssessmentDate: DateTime.now().add(Duration(days: daysUntilNext)),
    );
  }
}