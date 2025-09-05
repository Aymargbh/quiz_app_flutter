import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';

abstract class QuizRepository {
  Future<Either<Failure, List<Quiz>>> getQuizs();
  Future<Either<Failure, Quiz>> getQuiz(int id);  
}
