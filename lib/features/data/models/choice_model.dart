import 'package:quiz_app/features/domain/entities/choice.dart';

class ChoiceModel extends Choice {
  const ChoiceModel({
    required super.id,
    required super.text,
    required super.isCorrect,
  });

  factory ChoiceModel.fromJson(Map<String, dynamic> json) {
    return ChoiceModel(
      id: json["id"],
      text: json["text"],
      isCorrect: json["is_correct"] ?? json["isCorrect"] ?? false,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "text": text,
      "is_correct": isCorrect,
    };
  }
}