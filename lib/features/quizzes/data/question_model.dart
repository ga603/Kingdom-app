enum QuestionType {
  multipleChoice,
  trueFalse,
}

class QuestionModel {
  final String id;
  final String questionText;
  final List<String> options;
  final int correctAnswerIndex;
  final QuestionType type;

  QuestionModel({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    required this.type,
  });
}