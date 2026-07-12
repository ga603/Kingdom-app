import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'features/authentication/data/user_model.dart';
import 'features/authentication/presentation/splash_screen.dart';
import 'features/authentication/presentation/profile_selector_screen.dart';

void main() async {
  // Ensure Flutter is ready before doing native initialization
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive Local Storage
  await Hive.initFlutter();
  
  // Register the adapter we just generated
  Hive.registerAdapter(UserModelAdapter());
  
  // Open the specific box (like a table) where we will store the user
  await Hive.openBox<UserModel>('userBox');
  
  runApp(const KingdomKidsApp());
}

class KingdomKidsApp extends StatelessWidget {
  const KingdomKidsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kingdom Kids',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const ProfileSelectorScreen(),
    );
  }
}