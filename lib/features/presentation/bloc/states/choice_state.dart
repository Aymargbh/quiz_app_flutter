import 'package:equatable/equatable.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';

abstract class ChoiceState extends Equatable {
  const ChoiceState();

  @override
  List<Object?> get props => [];

}

class ChoiceInitial extends ChoiceState {}

class ChoiceLoading extends ChoiceState {}

class ChoicesLoaded extends ChoiceState {
  final List<Choice> choices;

  const ChoicesLoaded(this.choices);

  @override
  List<Object?> get props => [choices];
}

class ChoiceLoaded extends ChoiceState {
  final Choice choice;

  const ChoiceLoaded(this.choice);

  @override
  List<Object?> get props => [choice];
}

class ChoiceOperationSuccess extends ChoiceState {
  final String message;

  const ChoiceOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ChoiceError extends ChoiceState {
  final String message;

  const ChoiceError(this.message);

  @override
  List<Object?> get props => [message];
}