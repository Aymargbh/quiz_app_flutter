import 'package:equatable/equatable.dart';

abstract class ChoiceEvent extends Equatable {
  const ChoiceEvent();

  @override
  List<Object?> get props => [];
}

class GetChoicesEvent extends ChoiceEvent {}

class GetChoiceEvent extends ChoiceEvent {
  final int id;

  const GetChoiceEvent(this.id);

  @override
  List<Object?> get props => [id];
}