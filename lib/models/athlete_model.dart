class AthleteModel {
  final String id;
  final String name;
  final int age;
  final String team;
  final String position;
  final String imageUrl;
  final DateTime createdAt;
  final String? lastAssessmentId;
  final DateTime? lastAssessmentDate;
  final String? riskLevel;

  AthleteModel({
    required this.id,
    required this.name,
    required this.age,
    required this.team,
    required this.position,
    required this.imageUrl,
    required this.createdAt,
    this.lastAssessmentId,
    this.lastAssessmentDate,
    this.riskLevel,
  });

  AthleteModel copyWith({
    String? id,
    String? name,
    int? age,
    String? team,
    String? position,
    String? imageUrl,
    DateTime? createdAt,
    String? lastAssessmentId,
    DateTime? lastAssessmentDate,
    String? riskLevel,
  }) {
    return AthleteModel(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      team: team ?? this.team,
      position: position ?? this.position,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      lastAssessmentId: lastAssessmentId ?? this.lastAssessmentId,
      lastAssessmentDate: lastAssessmentDate ?? this.lastAssessmentDate,
      riskLevel: riskLevel ?? this.riskLevel,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'team': team,
      'position': position,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'lastAssessmentId': lastAssessmentId,
      'lastAssessmentDate': lastAssessmentDate?.toIso8601String(),
      'riskLevel': riskLevel,
    };
  }

  factory AthleteModel.fromJson(Map<String, dynamic> json) {
    return AthleteModel(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      team: json['team'],
      position: json['position'],
      imageUrl: json['imageUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      lastAssessmentId: json['lastAssessmentId'],
      lastAssessmentDate: json['lastAssessmentDate'] != null
          ? DateTime.parse(json['lastAssessmentDate'])
          : null,
      riskLevel: json['riskLevel'],
    );
  }
}