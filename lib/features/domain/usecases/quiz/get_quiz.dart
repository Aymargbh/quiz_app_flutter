import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/core/usecases/usecase.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/repositories/quiz_repository.dart';

class GetQuiz implements Usecase<Quiz, GetQuizParams> {
  final QuizRepository repository;

  GetQuiz(this.repository);

  @override
  Future<Either<Failure, Quiz>> call(GetQuizParams params) async {
    return await repository.getQuiz(params.id);
  }
}

class GetQuizParams extends Equatable {
  final int id;

  const GetQuizParams({required this.id});

  @override
  List<Object?> get props => [id];
}