import 'package:equatable/equatable.dart';

class Choice extends Equatable {
  final int id;
  final String text;
  final bool isCorrect;

  const Choice({
    required this.id,
    required this.text,
    required this.isCorrect,
  });

  factory Choice.fromJson(Map<String, dynamic> json) {
    return Choice(
      id: json["id"],
      text: json["text"],
      isCorrect: json["is_correct"] ?? json["isCorrect"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "text": text,
      "is_correct": isCorrect,
    };
  }

  @override
  List<Object?> get props => [id, text, isCorrect];
}