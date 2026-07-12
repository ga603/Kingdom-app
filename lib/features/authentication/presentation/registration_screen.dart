import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';
import 'package:kingdom_kids/features/dashboard/dashboard_screen.dart';
import 'package:kingdom_kids/features/teacher_portal/presentation/teacher_dashboard_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _selectedAgeGroup = '7-10';
  String _selectedAvatar = '🦁';
  final List<String> _selectedPassword = [];

  final List<String> _avatars = ['🦁', '🐑', '🕊️', '👑', '🚀', '🌈', '⛵', '🛡️'];
  final List<String> _passwordEmojis = ['🍎', '⭐', '🐶', '🚗', '🎈', '🍕'];

  void _togglePasswordEmoji(String emoji) {
    setState(() {
      if (_selectedPassword.length < 3) {
        _selectedPassword.add(emoji);
      } else {
        // Reset if they tap more than 3
        _selectedPassword.clear();
        _selectedPassword.add(emoji);
      }
    });
  }

  Future<void> _registerUser() async {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a fun Explorer Name!')),
      );
      return;
    }

    if (_selectedPassword.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tap 3 secret emojis to make your password!')),
      );
      return;
    }

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      ageGroup: _selectedAgeGroup,
      totalPoints: 0,
      avatarEmoji: _selectedAvatar,
      picturePassword: _selectedPassword,
    );

    final userBox = Hive.box<UserModel>('userBox');
    await userBox.put('currentUser', newUser);

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

void _showTeacherPinDialog() {
    final TextEditingController pinController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.lock_rounded, color: AppTheme.textDark),
            SizedBox(width: 8),
            Text('Educator Verification'),
          ],
        ),
        content: TextField(
          controller: pinController,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter Admin PIN (Demo: 1234)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.textDark, foregroundColor: Colors.white),
            onPressed: () {
              if (pinController.text.trim() == '1234') {
                Navigator.pop(context); // Close dialog
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const TeacherDashboardScreen()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid PIN!')));
              }
            },
            child: const Text('Access Portal'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text(
                'Create Profile 🎨',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'No emails needed! 100% Safe for Kids.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),

              // 1. Name
              const Text('1. Explorer Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'e.g. Brave_David or Sarah42',
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                  prefixIcon: const Icon(Icons.person_outline_rounded, color: AppTheme.primarySkyBlue),
                ),
              ),
              const SizedBox(height: 24),

              // 2. Avatar Picker
              const Text('2. Pick your Character!', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _avatars.map((avatar) {
                  final isSelected = _selectedAvatar == avatar;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAvatar = avatar),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primarySkyBlue.withOpacity(0.25) : Colors.grey[100],
                        shape: BoxShape.circle,
                        border: Border.all(color: isSelected ? AppTheme.primarySkyBlue : Colors.transparent, width: 3),
                      ),
                      child: Text(avatar, style: const TextStyle(fontSize: 32)),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // 3. Picture Password
              const Text('3. Tap 3 Secret Emojis (Your Password)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    final hasEmoji = index < _selectedPassword.length;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.primaryGold, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: Text(hasEmoji ? _selectedPassword[index] : '❓', style: const TextStyle(fontSize: 24)),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _passwordEmojis.map((emoji) {
                  return ElevatedButton(
                    onPressed: () => _togglePasswordEmoji(emoji),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(14),
                      backgroundColor: Colors.white,
                      elevation: 2,
                    ),
                    child: Text(emoji, style: const TextStyle(fontSize: 22)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 36),

              ElevatedButton(
                onPressed: _registerUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentGrassGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text('Start Adventure 🚀', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
              
            ],
          ),
        ),
      ),
    );
  }
}