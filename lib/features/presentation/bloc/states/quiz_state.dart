import 'package:equatable/equatable.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/entities/quiz_session.dart';

abstract class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object?> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizListLoaded extends QuizState {
  final List<Quiz> quizzes;

  const QuizListLoaded(this.quizzes);
}

class QuizSessionActive extends QuizState {
  final QuizSession session;
  final int? selectedChoiceId;

  const QuizSessionActive(this.session, {this.selectedChoiceId});

  QuizSessionActive copyWith({
    QuizSession? session,
    int? selectedChoiceId,
  }) {
    return QuizSessionActive(
      session ?? this.session,
      selectedChoiceId: selectedChoiceId ?? this.selectedChoiceId,
    );
  }

}

class QuizSessionCompleted extends QuizState {
  final QuizSession completedSession;

  const QuizSessionCompleted(this.completedSession);
}

class QuizError extends QuizState {
  final String message;

  const QuizError(this.message);

  @override
  List<Object?> get props => [message];
}