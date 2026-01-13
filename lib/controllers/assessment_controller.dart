import 'package:flutter/material.dart';
import '../models/assessment_model.dart';
import '../models/athlete_model.dart';
import '../services/static_data_service.dart';
import '../services/risk_calculator_service.dart';
import '../config/constants.dart';

class MovementInput {
  bool? hasFullRange;
  int? degrees;

  MovementInput({this.hasFullRange, this.degrees});
}

class AssessmentController extends ChangeNotifier {
  Map<String, List<AssessmentModel>> _assessmentHistory = {};
  int _currentStep = 0;
  Map<String, MovementInput> _currentInputs = {};
  bool _isSubmitting = false;
  String? _errorMessage;

  int get currentStep => _currentStep;
  Map<String, MovementInput> get currentInputs => _currentInputs;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  int get totalSteps => AppConstants.movementPatterns.length;
  String get currentMovement => AppConstants.movementPatterns[_currentStep];

  Future<void> loadAssessmentHistory(String athleteId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _assessmentHistory[athleteId] = StaticDataService.getStaticAssessments(athleteId);
    notifyListeners();
  }

  List<AssessmentModel> getAssessmentHistory(String athleteId) {
    return _assessmentHistory[athleteId] ?? [];
  }

  void startNewAssessment() {
    _currentStep = 0;
    _currentInputs = {};
    _errorMessage = null;
    for (var movement in AppConstants.movementPatterns) {
      _currentInputs[movement] = MovementInput();
    }
    notifyListeners();
  }

  void updateInput(String movement, {bool? hasFullRange, int? degrees}) {
    if (_currentInputs.containsKey(movement)) {
      _currentInputs[movement]!.hasFullRange = hasFullRange ?? _currentInputs[movement]!.hasFullRange;
      _currentInputs[movement]!.degrees = degrees ?? _currentInputs[movement]!.degrees;
      _errorMessage = null;
      notifyListeners();
    }
  }

  bool validateCurrentStep() {
    final input = _currentInputs[currentMovement];
    if (input == null) return false;
    
    if (input.hasFullRange == null) {
      _errorMessage = 'Please select Yes or No';
      notifyListeners();
      return false;
    }
    
    if (input.hasFullRange == false && (input.degrees == null || input.degrees! < 0 || input.degrees! > 180)) {
      _errorMessage = 'Please enter a valid degree (0-180)';
      notifyListeners();
      return false;
    }
    
    _errorMessage = null;
    notifyListeners();
    return true;
  }

  bool nextStep() {
    if (!validateCurrentStep()) return false;
    
    if (_currentStep < totalSteps - 1) {
      _currentStep++;
      notifyListeners();
      return true;
    }
    return false;
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      _errorMessage = null;
      notifyListeners();
    }
  }

  bool canSubmit() {
    for (var movement in AppConstants.movementPatterns) {
      final input = _currentInputs[movement];
      if (input == null || input.hasFullRange == null) return false;
      if (input.hasFullRange == false && (input.degrees == null || input.degrees! < 0 || input.degrees! > 180)) {
        return false;
      }
    }
    return true;
  }

  Future<AssessmentModel?> submitAssessment(AthleteModel athlete) async {
    if (!validateCurrentStep()) return null;
    if (!canSubmit()) {
      _errorMessage = 'Please complete all movement assessments';
      notifyListeners();
      return null;
    }

    _isSubmitting = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    try {
      final assessment = RiskCalculatorService.calculateRisk(
        athleteId: athlete.id,
        inputs: _currentInputs,
      );

      if (!_assessmentHistory.containsKey(athlete.id)) {
        _assessmentHistory[athlete.id] = [];
      }
      _assessmentHistory[athlete.id]!.insert(0, assessment);

      _isSubmitting = false;
      notifyListeners();
      return assessment;
    } catch (e) {
      _isSubmitting = false;
      _errorMessage = 'Failed to submit assessment. Please try again.';
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}