class MovementResult {
  final String movementName;
  final bool? hasFullRange;
  final int? degrees;
  final int normalRange;
  final String status;
  final List<String> recommendations;

  MovementResult({
    required this.movementName,
    this.hasFullRange,
    this.degrees,
    required this.normalRange,
    required this.status,
    required this.recommendations,
  });

  Map<String, dynamic> toJson() {
    return {
      'movementName': movementName,
      'hasFullRange': hasFullRange,
      'degrees': degrees,
      'normalRange': normalRange,
      'status': status,
      'recommendations': recommendations,
    };
  }

  factory MovementResult.fromJson(Map<String, dynamic> json) {
    return MovementResult(
      movementName: json['movementName'],
      hasFullRange: json['hasFullRange'],
      degrees: json['degrees'],
      normalRange: json['normalRange'],
      status: json['status'],
      recommendations: List<String>.from(json['recommendations']),
    );
  }
}

class AssessmentModel {
  final String id;
  final String athleteId;
  final DateTime assessmentDate;
  final List<MovementResult> movementResults;
  final int overallScore;
  final String riskLevel;
  final List<String> generalRecommendations;
  final DateTime? nextAssessmentDate;

  AssessmentModel({
    required this.id,
    required this.athleteId,
    required this.assessmentDate,
    required this.movementResults,
    required this.overallScore,
    required this.riskLevel,
    required this.generalRecommendations,
    this.nextAssessmentDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'athleteId': athleteId,
      'assessmentDate': assessmentDate.toIso8601String(),
      'movementResults': movementResults.map((m) => m.toJson()).toList(),
      'overallScore': overallScore,
      'riskLevel': riskLevel,
      'generalRecommendations': generalRecommendations,
      'nextAssessmentDate': nextAssessmentDate?.toIso8601String(),
    };
  }

  factory AssessmentModel.fromJson(Map<String, dynamic> json) {
    return AssessmentModel(
      id: json['id'],
      athleteId: json['athleteId'],
      assessmentDate: DateTime.parse(json['assessmentDate']),
      movementResults: (json['movementResults'] as List)
          .map((m) => MovementResult.fromJson(m))
          .toList(),
      overallScore: json['overallScore'],
      riskLevel: json['riskLevel'],
      generalRecommendations: List<String>.from(json['generalRecommendations']),
      nextAssessmentDate: json['nextAssessmentDate'] != null
          ? DateTime.parse(json['nextAssessmentDate'])
          : null,
    );
  }
}