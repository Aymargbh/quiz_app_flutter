import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quiz_app/core/error/failures.dart';
import 'package:quiz_app/core/usecases/usecase.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';
import 'package:quiz_app/features/domain/repositories/choice_repository.dart';

class GetChoice implements Usecase<Choice, GetChoiceParams> {
  final ChoiceRepository repository;

  GetChoice(this.repository);

  @override
  Future<Either<Failure, Choice>> call(GetChoiceParams params) async {
    return await repository.getChoice(params.id);
  }
}

class GetChoiceParams extends Equatable {
  final int id;

  const GetChoiceParams({required this.id});

  @override
  List<Object?> get props => [id];
}