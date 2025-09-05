import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/exceptions.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/features/data/datasources/choice_remote_data_source.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';
import 'package:quiz_app/features/domain/repositories/choice_repository.dart';

class ChoiceRepositoryImpl implements ChoiceRepository {
  final ChoiceRemoteDataSource remoteDataSource;

  ChoiceRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, List<Choice>>> getChoices() async {
    try {
      final remoteChoices = await remoteDataSource.getChoices();
      return Right(remoteChoices);
    } on ServerException {
      return Left(ServerFailure());
    } on NotFoundException {
      return Left(NotFoundFailure());
    } on UnauthorizedExcption {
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
  Future<Either<Failure, Choice>> getChoice(int id) async {
    try {
      final remoteChoice = await remoteDataSource.getChoice(id);
      return Right(remoteChoice);
    } on ServerException {
      return Left(ServerFailure());
    } on NotFoundException {
      return Left(NotFoundFailure());
    } on UnauthorizedExcption {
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