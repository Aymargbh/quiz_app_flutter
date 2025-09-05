abstract class QuizEvent {}

class LoadQuizzesEvent extends QuizEvent {
  final int id; // ou String selon votre besoin

  LoadQuizzesEvent(this.id);
}

class StartQuizSessionEvent extends QuizEvent {}

class SelectAnswerEvent extends QuizEvent {
  final int choiceId;

  SelectAnswerEvent(this.choiceId);
}

class SubmitAnswerEvent extends QuizEvent {}

class NextQuestionEvent extends QuizEvent {}

class CompleteQuizEvent extends QuizEvent {}

class RestartQuizEvent extends QuizEvent {}
