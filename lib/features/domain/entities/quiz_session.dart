import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/entities/user_answer.dart';

class QuizSession {

  final List<Quiz> quizzes;
  final int currentQuestionIndex;
  final List<UserAnswer> userAnswers;
  final bool isCompleted;

  QuizSession({
    required this.quizzes,
    required this.currentQuestionIndex,
    required this.userAnswers,
    required this.isCompleted,
  });

  Quiz get currentQuiz => quizzes[currentQuestionIndex];
  bool get hasNextQuestion => currentQuestionIndex < quizzes.length - 1;
  int get totalQuestions => quizzes.length;
  int get score => userAnswers.where((answer) => answer.isCorrect).length;
  double get scorePercentage => (score / totalQuestions) * 100;

  QuizSession copyWith({
    List<Quiz>? quizzes,
    int? currentQuestionIndex,
    List<UserAnswer>? userAnswers,
    bool? isCompleted,
  }) {
    return QuizSession(
      quizzes: quizzes ?? this.quizzes,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      userAnswers: userAnswers ?? this.userAnswers,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}