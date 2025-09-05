import 'package:dartz/dartz.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/core/usecases/usecase.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';
import 'package:quiz_app/features/domain/repositories/choice_repository.dart';

class GetChoices implements Usecase<List<Choice>, NoParams> {
  final ChoiceRepository repository;

  GetChoices(this.repository);

  @override
  Future<Either<Failure, List<Choice>>> call(NoParams params) async {
    return await repository.getChoices();
  }
}