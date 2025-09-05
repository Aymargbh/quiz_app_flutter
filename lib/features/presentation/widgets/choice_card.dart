import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quiz_app/features/domain/entities/choice.dart';

class ChoiceCard extends StatelessWidget {

  final Choice choice;

  const ChoiceCard({Key? key, required this.choice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      color: Colors.yellowAccent,
      child: Text(
        choice.text
      ),
    );
  }
}