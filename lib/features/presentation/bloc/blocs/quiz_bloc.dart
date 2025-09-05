import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/entities/quiz_session.dart';
import 'package:quiz_app/features/domain/entities/user_answer.dart';
import 'package:quiz_app/features/domain/usecases/quiz/get_quiz.dart';
import 'package:quiz_app/features/presentation/bloc/events/quiz_event.dart';
import 'package:quiz_app/features/presentation/bloc/states/quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final GetQuiz getAllQuizzes;

  QuizBloc({required this.getAllQuizzes}) : super(QuizInitial()) {
    on<LoadQuizzesEvent>(_onLoadQuizzes);
    on<StartQuizSessionEvent>(_onStartQuizSession);
    on<SelectAnswerEvent>(_onSelectAnswer);
    on<SubmitAnswerEvent>(_onSubmitAnswer);
    on<NextQuestionEvent>(_onNextQuestion);
    on<CompleteQuizEvent>(_onCompleteQuiz);
    on<RestartQuizEvent>(_onRestartQuiz);
  }

  void _onLoadQuizzes(LoadQuizzesEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      final result = await getAllQuizzes(
        GetQuizParams(
          id: event.id,
        ), // Supposant que LoadQuizzesEvent a un champ id
      );

      result.fold(
        (failure) => emit(
          QuizError(
            'Erreur lors du chargement des quiz: ${failure.toString()}',
          ),
        ),
        (quizzes) => emit(QuizListLoaded(quizzes as List<Quiz>)),
      );
    } catch (e) {
      emit(QuizError('Erreur inattendue: ${e.toString()}'));
    }
  }

  void _onStartQuizSession(
    StartQuizSessionEvent event,
    Emitter<QuizState> emit,
  ) {
    if (state is QuizListLoaded) {
      final quizzes = (state as QuizListLoaded).quizzes;
      if (quizzes.isNotEmpty) {
        final session = QuizSession(
          quizzes: quizzes,
          currentQuestionIndex: 0,
          userAnswers: [],
          isCompleted: false,
        );
        emit(QuizSessionActive(session));
      } else {
        emit(QuizError('Aucun quiz disponible.'));
      }
    }
  }

  void _onSelectAnswer(SelectAnswerEvent event, Emitter<QuizState> emit) {
    if (state is QuizSessionActive) {
      final currentState = state as QuizSessionActive;
      emit(currentState.copyWith(selectedChoiceId: event.choiceId));
    }
  }


  void _onSubmitAnswer(SubmitAnswerEvent event, Emitter<QuizState> emit) {
  if (state is QuizSessionActive) {
    final currentState = state as QuizSessionActive;
    final selectedChoiceId = currentState.selectedChoiceId;

    if (selectedChoiceId == null) {
      emit(QuizError('Veuillez sélectionner une réponse.'));
      return;
    }

    final currentQuiz = currentState.session.currentQuiz;
    
    try {
      final selectedChoice = currentQuiz.choices.firstWhere(
        (choice) => choice.id == selectedChoiceId,
      );

      final userAnswer = UserAnswer(
        quizId: currentQuiz.id,
        selectedChoiceId: selectedChoiceId,
        isCorrect: selectedChoice.isCorrect,
        answeredAt: DateTime.now(),
      );

      final updatedAnswers = [...currentState.session.userAnswers, userAnswer];
      final updatedSession = currentState.session.copyWith(
        userAnswers: updatedAnswers,
      );

      emit(QuizSessionActive(updatedSession));

      Future.delayed(Duration(seconds: 2), () {
        if (updatedSession.hasNextQuestion) {
          add(NextQuestionEvent());
        } else {
          add(CompleteQuizEvent());
        }
      });
    } catch (e) {
      emit(QuizError('Réponse sélectionnée invalide'));
    }
  }
}


  void _onNextQuestion(NextQuestionEvent event, Emitter<QuizState> emit) {
    if (state is QuizSessionActive) {
      final currentState = state as QuizSessionActive;
      final nextIndex = currentState.session.currentQuestionIndex + 1;

      final updatedSession = currentState.session.copyWith(
        currentQuestionIndex: nextIndex,
      );

      emit(QuizSessionActive(updatedSession));
    }
  }

  void _onCompleteQuiz(CompleteQuizEvent event, Emitter<QuizState> emit) {
    if (state is QuizSessionActive) {
      final currentState = state as QuizSessionActive;
      final completedSession = currentState.session.copyWith(isCompleted: true);
      emit(QuizSessionCompleted(completedSession));
    }
  }

  void _onRestartQuiz(RestartQuizEvent event, Emitter<QuizState> emit) {
    if (state is QuizSessionActive) {
      final currentState = state as QuizSessionActive;
      final restartedSession = currentState.session.copyWith(
        currentQuestionIndex: 0,
        userAnswers: [],
        isCompleted: false,
      );
      emit(QuizSessionActive(restartedSession));
    }
  }
}
