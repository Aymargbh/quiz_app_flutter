import 'package:equatable/equatable.dart';

class QuizModel extends Equatable {
  final int id;
  final String question;
  final List<ChoiceModel> choices;

  const QuizModel({
    required this.id,
    required this.question,
    required this.choices,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      question: json['question'],
      choices: (json['choices'] as List)
          .map((choice) => ChoiceModel.fromJson(choice))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'choices': choices.map((choice) => choice.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [id, question, choices];
}

class ChoiceModel extends Equatable {
  final int id;
  final String text;
  final bool isCorrect;

  const ChoiceModel({
    required this.id,
    required this.text,
    required this.isCorrect,
  });

  factory ChoiceModel.fromJson(Map<String, dynamic> json) {
    return ChoiceModel(
      id: json['id'],
      text: json['text'],
      isCorrect: json['is_correct'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'is_correct': isCorrect,
    };
  }

  @override
  List<Object?> get props => [id, text, isCorrect];
}