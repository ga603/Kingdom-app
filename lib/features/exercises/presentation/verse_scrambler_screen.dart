import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/authentication/data/user_model.dart';
import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';

class VerseScramblerScreen extends StatefulWidget {
  final LessonModel lesson;

  const VerseScramblerScreen({Key? key, required this.lesson}) : super(key: key);

  @override
  State<VerseScramblerScreen> createState() => _VerseScramblerScreenState();
}

class _VerseScramblerScreenState extends State<VerseScramblerScreen> {
  late List<String> _targetWords; // The correct, ordered words
  late List<String> _scrambledBank; // The scrambled puzzle pieces
  final List<String> _userArrangement = []; // The child's current built sentence
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _preparePuzzle();
  }

  void _preparePuzzle() {
    // Clean up punctuation and split verse into distinct words
    final rawVerse = widget.lesson.memoryVerse.replaceAll('"', '').split('-')[0].trim();
    _targetWords = rawVerse.split(' ');
    
    // Create a scrambled copy for the word bank
    _scrambledBank = List.from(_targetWords)..shuffle();
  }

  void _onWordTapped(String word) {
    if (_isCompleted) return;

    setState(() {
      _scrambledBank.remove(word);
      _userArrangement.add(word);
      _checkWinCondition();
    });
  }

  void _onArrangedWordTapped(String word) {
    if (_isCompleted) return;

    setState(() {
      _userArrangement.remove(word);
      _scrambledBank.add(word);
    });
  }

  Future<void> _checkWinCondition() async {
    if (_userArrangement.length == _targetWords.length) {
      final builtSentence = _userArrangement.join(' ');
      final correctSentence = _targetWords.join(' ');

      if (builtSentence.toLowerCase() == correctSentence.toLowerCase()) {
        setState(() => _isCompleted = true);
        await _awardBonusPoints();
      }
    }
  }

  Future<void> _awardBonusPoints() async {
    final box = Hive.box<UserModel>('userBox');
    final user = box.get('currentUser');

    if (user != null) {
      final updatedUser = UserModel(
        id: user.id,
        name: user.name,
        ageGroup: user.ageGroup,
        totalPoints: user.totalPoints + 20, // Award 20 points for mastering Scripture!
        avatarEmoji: user.avatarEmoji,
        picturePassword: user.picturePassword,
      );
      await box.put('currentUser', updatedUser);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textDark),
        title: Text('Verse Builder 🧩', style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tap the words in the correct order to rebuild the Memory Verse!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),

              // 1. The Target Sentence Box (Where the child builds the verse)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 140,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isCompleted ? AppTheme.accentGrassGreen.withOpacity(0.15) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isCompleted ? AppTheme.accentGrassGreen : AppTheme.primarySkyBlue,
                    width: 2,
                  ),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Center(
                  child: _userArrangement.isEmpty
                      ? Text(
                          'Tap puzzle words below to start building...',
                          style: TextStyle(color: Colors.grey[400], fontStyle: FontStyle.italic, fontSize: 16),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: _userArrangement.map((word) {
                            return ActionChip(
                              label: Text(word, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              backgroundColor: _isCompleted ? AppTheme.accentGrassGreen : AppTheme.primarySkyBlue,
                              labelStyle: const TextStyle(color: Colors.white),
                              onPressed: () => _onArrangedWordTapped(word),
                            );
                          }).toList(),
                        ),
                ),
              ),
              const SizedBox(height: 32),

              // 2. The Scrambled Word Bank
              const Text('Puzzle Pieces:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textDark)),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: _scrambledBank.map((word) {
                      return ElevatedButton(
                        onPressed: () => _onWordTapped(word),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.textDark,
                          elevation: 3,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Text(word, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // 3. Victory Celebration Banner!
              if (_isCompleted)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGold,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Text('🎉 Verse Mastered! +20 Points! 🎉', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(), // Return to story
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppTheme.textDark),
                          child: const Text('Awesome! 🚀', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}