import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';

class UnitModel {
  final String id;
  final String title;
  final String subtitle;
  final String iconEmoji;
  final List<LessonModel> lessons;

  UnitModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconEmoji,
    required this.lessons,
  });
}