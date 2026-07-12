import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';
import 'package:kingdom_kids/features/authentication/presentation/registration_screen.dart';
import 'package:kingdom_kids/features/dashboard/dashboard_screen.dart';

class ProfileSelectorScreen extends StatelessWidget {
  const ProfileSelectorScreen({Key? key}) : super(key: key);

  void _showEmojiLogin(BuildContext context, UserModel user) {
    final List<String> inputPassword = [];
    final List<String> passwordEmojis = ['🍎', '⭐', '🐶', '🚗', '🎈', '🍕'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext bottomSheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void toggleEmoji(String emoji) {
              setModalState(() {
                if (inputPassword.length < 3) {
                  inputPassword.add(emoji);
                }
                
                if (inputPassword.length == 3) {
                  bool isCorrect = true;
                  for (int i = 0; i < 3; i++) {
                    if (inputPassword[i] != user.picturePassword[i]) {
                      isCorrect = false;
                      break;
                    }
                  }

                  if (isCorrect) {
                    final userBox = Hive.box<UserModel>('userBox');
                    userBox.put('currentUser', user);
                    
                    Navigator.pop(context); 
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardScreen()));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Oops! Wrong password. Try again!')));
                    inputPassword.clear();
                  }
                }
              });
            }

            return Container(
              padding: const EdgeInsets.all(32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(user.avatarEmoji, style: const TextStyle(fontSize: 64)),
                  const SizedBox(height: 8),
                  Text('Welcome back, ${user.name}!', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Tap your 3 secret emojis to unlock!', style: TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 32),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      final hasEmoji = index < inputPassword.length;
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppTheme.primarySkyBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.primarySkyBlue, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: Text(hasEmoji ? inputPassword[index] : '❓', style: const TextStyle(fontSize: 32)),
                      );
                    }),
                  ),
                  const SizedBox(height: 48),

                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    alignment: WrapAlignment.center,
                    children: passwordEmojis.map((emoji) {
                      return ElevatedButton(
                        onPressed: () => toggleEmoji(emoji),
                        style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(20),
                          backgroundColor: Colors.grey[100],
                          elevation: 2,
                        ),
                        child: Text(emoji, style: const TextStyle(fontSize: 32)),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Text(
                'Who is playing today? 🎮',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Tap your character or create a new one!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: Hive.box<UserModel>('userBox').listenable(),
                  builder: (context, Box<UserModel> box, _) {
                    final users = box.values.where((u) => u.id != 'currentUser').toList();

                    return GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: users.length + 1,
                      itemBuilder: (context, index) {
                        if (index == users.length) {
                          return _buildAddProfileCard(context);
                        }
                        return _buildUserCard(context, users[index]);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserCard(BuildContext context, UserModel user) {
    return GestureDetector(
      onTap: () => _showEmojiLogin(context, user),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.primarySkyBlue.withOpacity(0.3), width: 2),
          boxShadow: [BoxShadow(color: AppTheme.primarySkyBlue.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.primarySkyBlue.withOpacity(0.15), shape: BoxShape.circle),
              child: Text(user.avatarEmoji, style: const TextStyle(fontSize: 48)),
            ),
            const SizedBox(height: 12),
            Text(user.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _buildAddProfileCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegistrationScreen()));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[300]!, style: BorderStyle.solid, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline_rounded, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text('New Explorer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}