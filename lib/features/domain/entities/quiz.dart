import 'package:equatable/equatable.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';

class Quiz extends Equatable {
  final int id;
  final String question;
  final List<Choice> choices;

  const Quiz({
    required this.id,
    required this.question,
    required this.choices,
  });

  @override
  List<Object?> get props => [id, question, choices];
}