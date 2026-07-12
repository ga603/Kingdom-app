import 'package:kingdom_kids/features/quizzes/data/question_model.dart';

class LessonModel {
  final String id;
  final String title;
  final String reference;
  final String iconEmoji;
  final String content; 
  final String memoryVerse;
  final String discussionPrompt; 
  final List<QuestionModel> questions;

  LessonModel({
    required this.id,
    required this.title,
    required this.reference,
    required this.iconEmoji,
    required this.content,
    required this.memoryVerse,
    required this.discussionPrompt,
    required this.questions,
  });
}