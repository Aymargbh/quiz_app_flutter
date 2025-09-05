

class UserAnswer {

  final int quizId;
  final int selectedChoiceId;
  final bool isCorrect;
  final DateTime answeredAt;

  UserAnswer({
    required this.quizId,
    required this.selectedChoiceId,
    required this.isCorrect,
    required this.answeredAt, int? choiceId,
  });
}