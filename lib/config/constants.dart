class AppConstants {
  static const String appName = 'Saving The Athletic Elbow';
  static const String tagline = 'Made With BrainBox';
  static const int splashDuration = 3;
  
  static const List<String> movementPatterns = [
    'Shoulder External Rotation',
    'Shoulder Internal Rotation',
    'Elbow Flexion',
    'Forearm Pronation/Supination',
    'Wrist Extension',
  ];

  static const Map<String, String> movementDescriptions = {
    'Shoulder External Rotation': 'Assess the range of motion when rotating the shoulder externally with the arm at 90 degrees.',
    'Shoulder Internal Rotation': 'Measure the internal rotation capability of the shoulder joint.',
    'Elbow Flexion': 'Check the full range of elbow bending motion.',
    'Forearm Pronation/Supination': 'Evaluate the rotation of the forearm palm-down and palm-up.',
    'Wrist Extension': 'Assess the backward bending capability of the wrist.',
  };

  static const Map<String, int> normalRanges = {
    'Shoulder External Rotation': 90,
    'Shoulder Internal Rotation': 70,
    'Elbow Flexion': 145,
    'Forearm Pronation/Supination': 85,
    'Wrist Extension': 70,
  };

  static const List<String> riskLevels = ['Low', 'Medium', 'High'];
  
  static const Map<String, List<String>> exerciseRecommendations = {
    'Shoulder External Rotation': [
      'External Rotation Stretch with Resistance Band',
      'Sleeper Stretch',
      'Cross-Body Shoulder Stretch',
    ],
    'Shoulder Internal Rotation': [
      'Internal Rotation Stretch',
      'Doorway Stretch',
      'Posterior Capsule Stretch',
    ],
    'Elbow Flexion': [
      'Bicep Curls with Light Weight',
      'Elbow Flexion Stretch',
      'Prayer Stretch',
    ],
    'Forearm Pronation/Supination': [
      'Wrist Rotations with Dumbbell',
      'Pronation/Supination with Hammer',
      'Forearm Twist Stretch',
    ],
    'Wrist Extension': [
      'Wrist Extensor Stretch',
      'Reverse Wrist Curls',
      'Tennis Ball Squeeze',
    ],
  };
}