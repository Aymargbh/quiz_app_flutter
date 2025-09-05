import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/exceptions.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/features/data/datasources/quiz_remote_data_source.dart';
import 'package:quiz_app/features/domain/entities/quiz.dart';
import 'package:quiz_app/features/domain/repositories/quiz_repository.dart';

class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource remoteDataSource;

  QuizRepositoryImpl({
    required this.remoteDataSource,
  });

  Future<Either<Failure, List<Quiz>>> getQuizzes() async {
    try {
      final remoteQuizzes = await remoteDataSource.getQuizzes();
      return Right(remoteQuizzes);
    } on ServerException {
      return Left(ServerFailure());
    } on NotFoundException {
      return Left(NotFoundFailure());
    } on UnauthorizedException {
      return Left(UnauthorizedFailure());
    } on ForbiddenException {
      return Left(ForbiddenFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, Quiz>> getQuiz(int id) async {
    try {
      final remoteQuiz = await remoteDataSource.getQuiz(id);
      return Right(remoteQuiz);
    } on ServerException {
      return Left(ServerFailure());
    } on NotFoundException {
      return Left(NotFoundFailure());
    } on UnauthorizedException {
      return Left(UnauthorizedFailure());
    } on ForbiddenException {
      return Left(ForbiddenFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(UnknownFailure());
    }
  }
}