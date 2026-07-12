import 'package:flutter/material.dart';
import 'package:kingdom_kids/core/theme/app_theme.dart';
import 'package:kingdom_kids/features/lessons/data/lesson_model.dart';
import 'package:kingdom_kids/features/quizzes/data/question_model.dart';
import 'package:kingdom_kids/features/quizzes/presentation/quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  final LessonModel lesson;

  const QuizScreen({Key? key, required this.lesson}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _hasAnswered = false;

  void _submitAnswer(int index) {
    if (_hasAnswered) return; 

    setState(() {
      _selectedAnswerIndex = index;
      _hasAnswered = true;

      if (index == widget.lesson.questions[_currentQuestionIndex].correctAnswerIndex) {
        _score += 10; 
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.lesson.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _hasAnswered = false;
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(
            score: _score,
            totalQuestions: widget.lesson.questions.length,
          ),
        ),
      );
    }
  }

  Color _getButtonColor(int buttonIndex, int correctIndex) {
    if (!_hasAnswered) {
      return _selectedAnswerIndex == buttonIndex
          ? AppTheme.primarySkyBlue.withOpacity(0.2)
          : Colors.white;
    }
    if (buttonIndex == correctIndex) {
      return AppTheme.accentGrassGreen; // Correct answer turns green
    }
    if (buttonIndex == _selectedAnswerIndex) {
      return Colors.redAccent; // Wrong selection turns red
    }
    return Colors.white;
  }

  Color _getTextColor(int buttonIndex, int correctIndex) {
    if (!_hasAnswered) return AppTheme.textDark;
    if (buttonIndex == correctIndex || buttonIndex == _selectedAnswerIndex) {
      return Colors.white;
    }
    return AppTheme.textDark;
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.lesson.questions[_currentQuestionIndex];
    final isTrueFalse = question.type == QuestionType.trueFalse;

    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textDark),
        title: Text('Quiz Time! 🧠', style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Question ${_currentQuestionIndex + 1} of ${widget.lesson.questions.length}',
                style: const TextStyle(color: AppTheme.primarySkyBlue, fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Question Box
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
                ),
                child: Text(
                  question.questionText,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),

              // Answer Area (Switches layout dynamically!)
              Expanded(
                child: isTrueFalse
                    ? _buildTrueFalseOptions(question)
                    : _buildMultipleChoiceOptions(question),
              ),

              if (_hasAnswered)
                ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGold,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text(
                    _currentQuestionIndex < widget.lesson.questions.length - 1 ? 'Next Question ➡️' : 'Finish Quiz 🏆',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 1. Standard Multiple Choice Layout
  Widget _buildMultipleChoiceOptions(QuestionModel question) {
    return ListView.builder(
      itemCount: question.options.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: ElevatedButton(
            onPressed: () => _submitAnswer(index),
            style: ElevatedButton.styleFrom(
              backgroundColor: _getButtonColor(index, question.correctAnswerIndex),
              foregroundColor: _getTextColor(index, question.correctAnswerIndex),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              alignment: Alignment.centerLeft,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: Text(question.options[index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ),
        );
      },
    );
  }

  // 2. Kid-Friendly True/False Side-by-Side Layout
  Widget _buildTrueFalseOptions(QuestionModel question) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildTFCard(0, '✅\nTrue', question.correctAnswerIndex),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTFCard(1, '❌\nFalse', question.correctAnswerIndex),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTFCard(int index, String label, int correctIndex) {
    return SizedBox(
      height: 160,
      child: ElevatedButton(
        onPressed: () => _submitAnswer(index),
        style: ElevatedButton.styleFrom(
          backgroundColor: _getButtonColor(index, correctIndex),
          foregroundColor: _getTextColor(index, correctIndex),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}