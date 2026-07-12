import 'package:flutter/material.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';
import 'package:kingdom_kids/features/quizzes/presentation/quiz_screen.dart';
import 'package:kingdom_kids/features/exercises/presentation/verse_scrambler_screen.dart';

class LessonDetailScreen extends StatelessWidget {
  final LessonModel lesson;

  const LessonDetailScreen({Key? key, required this.lesson}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textDark),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.grey[50], shape: BoxShape.circle),
                child: Text(lesson.iconEmoji, style: const TextStyle(fontSize: 80)),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              lesson.title,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                lesson.reference,
                style: const TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 32),
            
            // This is the fix! We now use lesson.content instead of mapping over storyPages
            Text(
              lesson.content,
              style: const TextStyle(fontSize: 18, height: 1.6, color: AppTheme.textDark),
            ),
            
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primarySkyBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.primarySkyBlue.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.lightbulb_outline_rounded, color: AppTheme.primarySkyBlue),
                      SizedBox(width: 8),
                      Text('Discussion Prompt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primarySkyBlue)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(lesson.discussionPrompt, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            const SizedBox(height: 48),
            
            // The Drag and Drop Verse Scrambler button is right here!
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => VerseScramblerScreen(lesson: lesson)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentGrassGreen,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                icon: const Icon(Icons.extension_rounded, color: Colors.white),
                label: const Text('Play Verse Scrambler', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuizScreen(lesson: lesson)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primarySkyBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                icon: const Icon(Icons.help_outline_rounded, color: Colors.white),
                label: const Text('Take the Quiz', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}