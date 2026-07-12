import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';
import 'package:kingdom_kids/features/dashboard/dashboard_screen.dart';

class QuizResultScreen extends StatefulWidget {
  final int score;
  final int totalQuestions;

  const QuizResultScreen({
    Key? key,
    required this.score,
    required this.totalQuestions,
  }) : super(key: key);

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen> {
  @override
  void initState() {
    super.initState();
    _updateUserPoints();
  }

  Future<void> _updateUserPoints() async {
    final box = Hive.box<UserModel>('userBox');
    final user = box.get('currentUser');

    if (user != null) {
      final updatedUser = UserModel(
        id: user.id,
        name: user.name,
        ageGroup: user.ageGroup,
        totalPoints: user.totalPoints + widget.score,
        avatarEmoji: user.avatarEmoji,         // <-- Safely preserved!
        picturePassword: user.picturePassword, // <-- Safely preserved!
      );
      await box.put('currentUser', updatedUser);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primarySkyBlue, 
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10))],
                  ),
                  child: const Text('🏆', style: TextStyle(fontSize: 80)),
                ),
                const SizedBox(height: 32),
                const Text('Great Job!', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 16),
                Text('You scored ${widget.score} points!', style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const DashboardScreen()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGold,
                      foregroundColor: AppTheme.textDark,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      elevation: 5,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text('Back to Home 🏠', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}