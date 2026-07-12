import 'package:flutter/material.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';
import 'package:kingdom_kids/features/lessons/data/unit_model.dart';
import 'package:kingdom_kids/features/lessons/presentation/lesson_detail_screen.dart';
import 'package:kingdom_kids/shared/data/local_lessons.dart';

class LessonListScreen extends StatelessWidget {
  const LessonListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final units = LocalLessons.curriculumUnits;

    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bible Adventures 🗺️', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                    const SizedBox(height: 8),
                    Text('Choose a unit to begin exploring God\'s Word!', style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                  ],
                ),
              ),
            ),
            
            // Map through our Units
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final unit = units[index];
                  return _buildUnitSection(context, unit);
                },
                childCount: units.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)), // Bottom padding
          ],
        ),
      ),
    );
  }

  Widget _buildUnitSection(BuildContext context, UnitModel unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Unit Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppTheme.primarySkyBlue.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: Text(unit.iconEmoji, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(unit.subtitle.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primarySkyBlue, letterSpacing: 1.2)),
                    Text(unit.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Horizontal Lesson Scrolling Gallery
        SizedBox(
          height: 220,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: unit.lessons.length,
            itemBuilder: (context, index) {
              return _buildLessonCard(context, unit.lessons[index]);
            },
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildLessonCard(BuildContext context, LessonModel lesson) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: lesson)));
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[200]!),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.grey[50], shape: BoxShape.circle),
                child: Text(lesson.iconEmoji, style: const TextStyle(fontSize: 40)),
              ),
              const Spacer(),
              Text(
                lesson.title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                lesson.reference,
                style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}