import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/achievements/data/badge_model.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userBox = Hive.box<UserModel>('userBox');
    final user = userBox.get('currentUser');
    final currentPoints = user?.totalPoints ?? 0;
    final badges = BadgeModel.mvpBadges;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Badges 🎖️',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Complete quizzes to unlock Kingdom rewards!',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey[700]),
          ),
          const SizedBox(height: 24),

          // Responsive Grid of Badges
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: badges.length,
            itemBuilder: (context, index) {
              final badge = badges[index];
              final isUnlocked = currentPoints >= badge.pointsRequired;

              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isUnlocked ? Colors.white : Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isUnlocked ? AppTheme.primaryGold : Colors.grey[300]!,
                    width: isUnlocked ? 2 : 1,
                  ),
                  boxShadow: isUnlocked
                      ? [BoxShadow(color: AppTheme.primaryGold.withOpacity(0.15), blurRadius: 10, offset: const Offset(0, 4))]
                      : [],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          badge.emoji,
                          style: TextStyle(fontSize: 48, color: isUnlocked ? null : Colors.transparent),
                        ),
                        if (!isUnlocked)
                          const Icon(Icons.lock_rounded, size: 40, color: Colors.grey),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      badge.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isUnlocked ? AppTheme.textDark : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUnlocked ? 'Unlocked!' : '${badge.pointsRequired} pts needed',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: isUnlocked ? AppTheme.accentGrassGreen : Colors.grey[600],
                        fontWeight: isUnlocked ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}