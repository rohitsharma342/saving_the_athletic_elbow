import '../models/athlete_model.dart';
import '../models/assessment_model.dart';
import '../models/notification_model.dart';
import '../models/user_model.dart';

class StaticDataService {
  static UserModel getStaticUser() {
    return UserModel(
      id: 'user_001',
      email: 'coach@example.com',
      name: 'Coach Johnson',
      teamName: 'Thunder Bolts',
      profileImageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
    );
  }

  static List<AthleteModel> getStaticAthletes() {
    return [
      AthleteModel(
        id: 'athlete_001',
        name: 'Marcus Thompson',
        age: 19,
        team: 'Thunder Bolts',
        position: 'Pitcher',
        imageUrl: 'https://images.unsplash.com/photo-1599474924187-334a4ae5bd3c?w=150',
        createdAt: DateTime.now().subtract(const Duration(days: 180)),
        lastAssessmentDate: DateTime.now().subtract(const Duration(days: 7)),
        riskLevel: 'Low',
      ),
      AthleteModel(
        id: 'athlete_002',
        name: 'Jake Williams',
        age: 21,
        team: 'Thunder Bolts',
        position: 'Shortstop',
        imageUrl: 'https://images.unsplash.com/photo-1540479859555-17af45c78602?w=150',
        createdAt: DateTime.now().subtract(const Duration(days: 120)),
        lastAssessmentDate: DateTime.now().subtract(const Duration(days: 14)),
        riskLevel: 'Medium',
      ),
      AthleteModel(
        id: 'athlete_003',
        name: 'Tyler Rodriguez',
        age: 20,
        team: 'Thunder Bolts',
        position: 'Catcher',
        imageUrl: 'https://images.unsplash.com/photo-1519058082700-08a0b56da9b4?w=150',
        createdAt: DateTime.now().subtract(const Duration(days: 90)),
        lastAssessmentDate: DateTime.now().subtract(const Duration(days: 30)),
        riskLevel: 'High',
      ),
      AthleteModel(
        id: 'athlete_004',
        name: 'Chris Martinez',
        age: 18,
        team: 'Thunder Bolts',
        position: 'Outfielder',
        imageUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150',
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        lastAssessmentDate: null,
        riskLevel: null,
      ),
      AthleteModel(
        id: 'athlete_005',
        name: 'Brandon Lee',
        age: 22,
        team: 'Thunder Bolts',
        position: 'First Base',
        imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
        createdAt: DateTime.now().subtract(const Duration(days: 200)),
        lastAssessmentDate: DateTime.now().subtract(const Duration(days: 3)),
        riskLevel: 'Low',
      ),
    ];
  }

  static List<AssessmentModel> getStaticAssessments(String athleteId) {
    if (athleteId == 'athlete_001') {
      return [
        AssessmentModel(
          id: 'assessment_001',
          athleteId: athleteId,
          assessmentDate: DateTime.now().subtract(const Duration(days: 7)),
          movementResults: [
            MovementResult(
              movementName: 'Shoulder External Rotation',
              hasFullRange: true,
              degrees: 90,
              normalRange: 90,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Shoulder Internal Rotation',
              hasFullRange: true,
              degrees: 70,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Elbow Flexion',
              hasFullRange: true,
              degrees: 145,
              normalRange: 145,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Forearm Pronation/Supination',
              hasFullRange: true,
              degrees: 85,
              normalRange: 85,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Wrist Extension',
              hasFullRange: true,
              degrees: 70,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
          ],
          overallScore: 95,
          riskLevel: 'Low',
          generalRecommendations: [
            'Continue current stretching routine',
            'Maintain proper warm-up before activities',
          ],
          nextAssessmentDate: DateTime.now().add(const Duration(days: 23)),
        ),
        AssessmentModel(
          id: 'assessment_002',
          athleteId: athleteId,
          assessmentDate: DateTime.now().subtract(const Duration(days: 37)),
          movementResults: [
            MovementResult(
              movementName: 'Shoulder External Rotation',
              hasFullRange: false,
              degrees: 80,
              normalRange: 90,
              status: 'Limited',
              recommendations: ['External Rotation Stretch with Resistance Band'],
            ),
            MovementResult(
              movementName: 'Shoulder Internal Rotation',
              hasFullRange: true,
              degrees: 70,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Elbow Flexion',
              hasFullRange: true,
              degrees: 140,
              normalRange: 145,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Forearm Pronation/Supination',
              hasFullRange: true,
              degrees: 85,
              normalRange: 85,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Wrist Extension',
              hasFullRange: true,
              degrees: 65,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
          ],
          overallScore: 85,
          riskLevel: 'Low',
          generalRecommendations: [
            'Focus on shoulder external rotation exercises',
            'Increase stretching frequency',
          ],
          nextAssessmentDate: DateTime.now().subtract(const Duration(days: 7)),
        ),
      ];
    } else if (athleteId == 'athlete_002') {
      return [
        AssessmentModel(
          id: 'assessment_003',
          athleteId: athleteId,
          assessmentDate: DateTime.now().subtract(const Duration(days: 14)),
          movementResults: [
            MovementResult(
              movementName: 'Shoulder External Rotation',
              hasFullRange: false,
              degrees: 75,
              normalRange: 90,
              status: 'Limited',
              recommendations: ['External Rotation Stretch with Resistance Band', 'Sleeper Stretch'],
            ),
            MovementResult(
              movementName: 'Shoulder Internal Rotation',
              hasFullRange: false,
              degrees: 55,
              normalRange: 70,
              status: 'Limited',
              recommendations: ['Internal Rotation Stretch', 'Doorway Stretch'],
            ),
            MovementResult(
              movementName: 'Elbow Flexion',
              hasFullRange: true,
              degrees: 145,
              normalRange: 145,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Forearm Pronation/Supination',
              hasFullRange: true,
              degrees: 80,
              normalRange: 85,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Wrist Extension',
              hasFullRange: false,
              degrees: 55,
              normalRange: 70,
              status: 'Limited',
              recommendations: ['Wrist Extensor Stretch', 'Reverse Wrist Curls'],
            ),
          ],
          overallScore: 65,
          riskLevel: 'Medium',
          generalRecommendations: [
            'Daily shoulder mobility exercises required',
            'Consider physical therapy consultation',
            'Reduce throwing volume temporarily',
          ],
          nextAssessmentDate: DateTime.now().add(const Duration(days: 16)),
        ),
      ];
    } else if (athleteId == 'athlete_003') {
      return [
        AssessmentModel(
          id: 'assessment_004',
          athleteId: athleteId,
          assessmentDate: DateTime.now().subtract(const Duration(days: 30)),
          movementResults: [
            MovementResult(
              movementName: 'Shoulder External Rotation',
              hasFullRange: false,
              degrees: 60,
              normalRange: 90,
              status: 'Significantly Limited',
              recommendations: ['External Rotation Stretch with Resistance Band', 'Sleeper Stretch', 'Cross-Body Shoulder Stretch'],
            ),
            MovementResult(
              movementName: 'Shoulder Internal Rotation',
              hasFullRange: false,
              degrees: 45,
              normalRange: 70,
              status: 'Significantly Limited',
              recommendations: ['Internal Rotation Stretch', 'Doorway Stretch', 'Posterior Capsule Stretch'],
            ),
            MovementResult(
              movementName: 'Elbow Flexion',
              hasFullRange: false,
              degrees: 120,
              normalRange: 145,
              status: 'Limited',
              recommendations: ['Bicep Curls with Light Weight', 'Elbow Flexion Stretch'],
            ),
            MovementResult(
              movementName: 'Forearm Pronation/Supination',
              hasFullRange: false,
              degrees: 60,
              normalRange: 85,
              status: 'Limited',
              recommendations: ['Wrist Rotations with Dumbbell', 'Pronation/Supination with Hammer'],
            ),
            MovementResult(
              movementName: 'Wrist Extension',
              hasFullRange: false,
              degrees: 45,
              normalRange: 70,
              status: 'Significantly Limited',
              recommendations: ['Wrist Extensor Stretch', 'Reverse Wrist Curls', 'Tennis Ball Squeeze'],
            ),
          ],
          overallScore: 35,
          riskLevel: 'High',
          generalRecommendations: [
            'Immediate physical therapy evaluation recommended',
            'Cease throwing activities until cleared',
            'Daily comprehensive stretching program required',
            'Consider medical consultation for underlying issues',
          ],
          nextAssessmentDate: DateTime.now(),
        ),
      ];
    } else if (athleteId == 'athlete_005') {
      return [
        AssessmentModel(
          id: 'assessment_005',
          athleteId: athleteId,
          assessmentDate: DateTime.now().subtract(const Duration(days: 3)),
          movementResults: [
            MovementResult(
              movementName: 'Shoulder External Rotation',
              hasFullRange: true,
              degrees: 92,
              normalRange: 90,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Shoulder Internal Rotation',
              hasFullRange: true,
              degrees: 72,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Elbow Flexion',
              hasFullRange: true,
              degrees: 148,
              normalRange: 145,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Forearm Pronation/Supination',
              hasFullRange: true,
              degrees: 88,
              normalRange: 85,
              status: 'Normal',
              recommendations: [],
            ),
            MovementResult(
              movementName: 'Wrist Extension',
              hasFullRange: true,
              degrees: 72,
              normalRange: 70,
              status: 'Normal',
              recommendations: [],
            ),
          ],
          overallScore: 98,
          riskLevel: 'Low',
          generalRecommendations: [
            'Excellent mobility - maintain current routine',
            'Continue preventive stretching program',
          ],
          nextAssessmentDate: DateTime.now().add(const Duration(days: 27)),
        ),
      ];
    }
    return [];
  }

  static List<NotificationModel> getStaticNotifications() {
    return [
      NotificationModel(
        id: 'notif_001',
        title: 'Assessment Due',
        message: 'Tyler Rodriguez is due for a monthly reassessment.',
        type: NotificationType.assessmentDue,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        athleteId: 'athlete_003',
      ),
      NotificationModel(
        id: 'notif_002',
        title: 'High Risk Alert',
        message: 'Tyler Rodriguez has a high-risk assessment score. Immediate attention recommended.',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: false,
        athleteId: 'athlete_003',
      ),
      NotificationModel(
        id: 'notif_003',
        title: 'Assessment Complete',
        message: 'Brandon Lee\'s assessment has been completed successfully.',
        type: NotificationType.assessmentComplete,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        isRead: true,
        athleteId: 'athlete_005',
        assessmentId: 'assessment_005',
      ),
      NotificationModel(
        id: 'notif_004',
        title: 'Reminder',
        message: 'Jake Williams quarterly assessment is coming up in 2 weeks.',
        type: NotificationType.reminder,
        timestamp: DateTime.now().subtract(const Duration(days: 5)),
        isRead: true,
        athleteId: 'athlete_002',
      ),
      NotificationModel(
        id: 'notif_005',
        title: 'New Athlete Added',
        message: 'Chris Martinez has been added to your team roster.',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 7)),
        isRead: true,
      ),
    ];
  }
}