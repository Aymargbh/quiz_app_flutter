import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/presentation/bloc/blocs/quiz_bloc.dart';
import 'package:quiz_app/features/presentation/bloc/events/quiz_event.dart';
import 'package:quiz_app/features/presentation/bloc/states/quiz_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Ajoutez l'ID requis (remplacez 1 par l'ID réel dont vous avez besoin)
    context.read<QuizBloc>().add(LoadQuizzesEvent(1)); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bienvenue'),
        backgroundColor: Colors.blueGrey,
      ),

      body: BlocConsumer<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state is QuizLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is QuizListLoaded) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(Icons.quiz, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    '${state.quizzes.length} quiz(s) disponible(s)',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),

                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<QuizBloc>().add(StartQuizSessionEvent());
                    },
                    icon: Icon(Icons.play_arrow),
                    label: Text('Commencer le quiz'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is QuizError) {
            return Center(
              child: Column(
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red,),
                  SizedBox(height: 16,),
                  Text(state.message, textAlign: TextAlign.center,),
                  SizedBox(height: 16,),
                  ElevatedButton(onPressed: () => context.read<QuizBloc>().add(LoadQuizzesEvent(1)), child: Text('Réessayer'))
                ],
              ),
            );
          }

          return SizedBox.shrink();
        },
        listener: (context, state) {
          if (state is QuizError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      ),
    );
  }
}
