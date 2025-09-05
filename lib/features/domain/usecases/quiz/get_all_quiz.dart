import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/core/usecases/usecase.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/repositories/quiz_repository.dart';

class GetQuizs implements Usecase<List<Quiz>, NoParams> {
  final QuizRepository repository;

  GetQuizs(this.repository);

  @override
  Future<Either<Failure, List<Quiz>>> call(NoParams params) async {
    return await repository.getQuizs();
  }
}