class BadgeModel {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final int pointsRequired;

  const BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.pointsRequired,
  });

  // Our central MVP Badge Database
  static List<BadgeModel> get mvpBadges => [
        const BadgeModel(
          id: 'b1',
          title: 'First Step',
          description: 'Earn your first 10 points!',
          emoji: '⭐',
          pointsRequired: 10,
        ),
        const BadgeModel(
          id: 'b2',
          title: 'Bible Explorer',
          description: 'Reach 20 total points.',
          emoji: '🧭',
          pointsRequired: 20,
        ),
        const BadgeModel(
          id: 'b3',
          title: 'Super Scholar',
          description: 'Score 40 points in quizzes.',
          emoji: '👑',
          pointsRequired: 40,
        ),
        const BadgeModel(
          id: 'b4',
          title: 'Kingdom Champion',
          description: 'Master the MVP with 80 points!',
          emoji: '🏆',
          pointsRequired: 80,
        ),
      ];
}