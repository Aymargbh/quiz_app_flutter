import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';

abstract class ChoiceRepository {
  Future<Either<Failure, List<Choice>>> getChoices();
  Future<Either<Failure, Choice>> getChoice(int id);
}