import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:quiz_app/features/data/datasources/quiz_remote_data_source.dart';
import 'package:quiz_app/features/data/repositories/quiz_repository_impl.dart';
import 'package:quiz_app/features/domain/repositories/quiz_repository.dart';
import 'package:quiz_app/features/domain/usecases/quiz/get_quiz.dart';
import 'package:quiz_app/features/presentation/bloc/blocs/quiz_bloc.dart';
import 'package:quiz_app/features/presentation/pages/home_page.dart';
import 'package:quiz_app/features/presentation/pages/quiz_page.dart';

void main() {
  final quizRepository = QuizRepositoryImpl(
    remoteDataSource: QuizRemoteDataSourceImpl(client: Client()), // ton implémentation concrète
  );

  runApp(MyApp(quizRepository: quizRepository));
}

class MyApp extends StatelessWidget {
  final QuizRepository quizRepository;

  const MyApp({super.key, required this.quizRepository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizBloc(
        getAllQuizzes: GetQuiz(quizRepository),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Quiz App',
        theme: ThemeData(
          primarySwatch: Colors.blueGrey,
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomePage(),
          '/quiz': (context) => const QuizPage(),
        },
      ),
    );
  }
}
