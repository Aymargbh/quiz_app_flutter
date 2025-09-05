import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/presentation/bloc/blocs/quiz_bloc.dart';
import 'package:quiz_app/features/presentation/bloc/events/quiz_event.dart';
import 'package:quiz_app/features/presentation/bloc/states/quiz_state.dart';
import 'package:quiz_app/features/presentation/pages/resultat_page.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) return;

        final shouldPop =
            await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Quitter le quiz ?'),
                content: const Text('Votre progression sera perdue'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Continuer'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Quitter'),
                  ),
                ],
              ),
            ) ??
            false;

        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        body: BlocConsumer<QuizBloc, QuizState>(
          builder: (context, state) {
            if (state is QuizSessionActive) {
              return _buildQuizContent(context, state);
            }

            if (state is QuizSessionCompleted) {
              return ResultPage(session: state.completedSession);
            }

            if (state is QuizLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return const Center(child: Text('Erreur inattendue'));
          },
          listener: (context, state) {
            if (state is QuizError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ),
    );
  }

  Widget _buildQuizContent(BuildContext context, QuizSessionActive state) {
    final session = state.session;
    final currentQuiz = session.currentQuiz;
    final progress =
        (session.currentQuestionIndex + 1) / session.quizzes.length;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${session.currentQuestionIndex + 1}/${session.quizzes.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  onPressed: () async {
                    final shouldPop =
                        await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Quitter le quiz ?'),
                            content: const Text(
                              'Votre progression sera perdue',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text('Continuer'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('Quitter'),
                              ),
                            ],
                          ),
                        ) ??
                        false;

                    if (shouldPop && context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.close),
                ),
              ],
            ),

            const SizedBox(height: 8),

            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueGrey),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                currentQuiz.question,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 32),

            Expanded(
              child: ListView.builder(
                itemCount: currentQuiz.choices.length,
                itemBuilder: (context, index) {
                  final choice = currentQuiz.choices[index];
                  final isSelected = state.selectedChoiceId == choice.id;
                  final hasAnswered = session.userAnswers.any(
                    (answer) => answer.quizId == currentQuiz.id,
                  );

                  Color? cardColor;

                  if (hasAnswered) {
                    if (choice.isCorrect) {
                      cardColor = Colors.green.shade100;
                    } else if (isSelected && !choice.isCorrect) {
                      cardColor = Colors.red.shade100;
                    }
                  }

                  return Card(
                    color: cardColor,
                    elevation: isSelected ? 4 : 1,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      onTap: hasAnswered
                          ? null
                          : () => context.read<QuizBloc>().add(
                              SelectAnswerEvent(choice.id),
                            ),
                      leading: Radio<int>(
                        value: choice.id,
                        groupValue: state.selectedChoiceId,
                        onChanged: hasAnswered
                            ? null
                            : (value) {
                                if (value != null) {
                                  context.read<QuizBloc>().add(
                                    SelectAnswerEvent(value),
                                  );
                                }
                              },
                      ),
                      title: Text(
                        choice.text,
                        style: TextStyle(
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      trailing: hasAnswered && choice.isCorrect
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : hasAnswered && isSelected && !choice.isCorrect
                          ? const Icon(Icons.cancel, color: Colors.red)
                          : null,
                    ),
                  );
                },
              ),
            ),

            if (!session.userAnswers.any(
              (answer) => answer.quizId == currentQuiz.id,
            ))
              ElevatedButton(
                onPressed: state.selectedChoiceId != null
                    ? () => context.read<QuizBloc>().add(SubmitAnswerEvent())
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Valider la réponse'),
              ),
          ],
        ),
      ),
    );
  }
}
