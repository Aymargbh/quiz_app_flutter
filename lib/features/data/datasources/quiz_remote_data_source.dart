import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quiz_app/core/error/exceptions.dart';
import 'package:quiz_app/features/data/models/quiz_model.dart';

abstract class QuizRemoteDataSource {
  Future<List<QuizModel>> getQuizzes();
  Future<QuizModel> getQuiz(int id);
}

class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final http.Client client;
  final String baseUrl = 'http://127.0.0.1:8000/api'; // Modifiez selon votre API

  QuizRemoteDataSourceImpl({required this.client});

  @override
  Future<List<QuizModel>> getQuizzes() async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/quiz/'), // Endpoint modifié
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => QuizModel.fromJson(json)).toList();
      } else {
        _handleError(response.statusCode);
      }
    } catch (e) {
      throw ServerException();
    }
    throw ServerException();
  }

  @override
  Future<QuizModel> getQuiz(int id) async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/quiz/$id/'), // Endpoint modifié
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return QuizModel.fromJson(json.decode(response.body));
      } else {
        _handleError(response.statusCode);
      }
    } catch (e) {
      throw ServerException();
    }
    throw ServerException();
  }

  void _handleError(int statusCode) {
    switch (statusCode) {
      case 400:
        throw BadRequestException();
      case 401:
        throw UnauthorizedException();
      case 403:
        throw ForbiddenException();
      case 404:
        throw NotFoundException();
      case 500:
      default:
        throw ServerException();
    }
  }
}