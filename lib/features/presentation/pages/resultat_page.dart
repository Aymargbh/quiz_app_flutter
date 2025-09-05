import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/domain/entities/quiz_session.dart';
import 'package:quiz_app/features/presentation/bloc/blocs/quiz_bloc.dart';
import 'package:quiz_app/features/presentation/bloc/events/quiz_event.dart';

class ResultPage extends StatelessWidget {
  final QuizSession session;

  const ResultPage({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final score = session.score;
    final total = session.totalQuestions;
    final percentage = session.scorePercentage;

    String getMessage() {
      if (percentage >= 80) return 'Excellent';
      if (percentage >= 60) return 'Bien joué';
      if (percentage >= 40) return 'Pas mal';
      return 'Il te faut plus de culture générale';
    }

    Color getScoreColor() {
      if (percentage >= 80) return Colors.green;
      if (percentage >= 60) return Colors.orange;
      return Colors.red;
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_events, size: 100, color: getScoreColor()),
            Text(
              getMessage(),
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 32),

            Container(
              padding: EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: getScoreColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: getScoreColor(), width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    '$score/$total',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: getScoreColor(),
                    ),
                  ),

                  Text(
                    '${percentage.toInt()}%',
                    style: TextStyle(fontSize: 24, color: getScoreColor()),
                  ),

                  SizedBox(height: 32),

                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Bonnes réponses: '),
                            Text(
                              '$score',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 8),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Mauvaises réponses: '),
                                Text(
                                  '${total - score}',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 48),

                            Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      context.read<QuizBloc>().add(
                                        RestartQuizEvent(),
                                      );
                                    },
                                    label: Icon(Icons.refresh),
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(height: 12),

                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      Navigator.of(
                                        context,
                                      ).popUntil((route) => route.isFirst);
                                    },
                                    icon: Icon(Icons.home),
                                    label: Text('Retour à l\'accueil'),
                                    style: OutlinedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
