import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quiz_app/core/error/exceptions.dart';
import 'package:quiz_app/features/data/models/choice_model.dart';

abstract class ChoiceRemoteDataSource {
  Future<List<ChoiceModel>> getChoices();
  Future<ChoiceModel> getChoice(int id);
}

class ChoiceRemoteDataSourceImpl implements ChoiceRemoteDataSource {
  final http.Client client;
  final String baseUrl = 'http://127.0.0.1:8000/quiz';

  ChoiceRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ChoiceModel>> getChoices() async {
    final response = await client.get(
      Uri.parse('$baseUrl/answer/'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => ChoiceModel.fromJson(json)).toList();
    } else if (response.statusCode == 404) {
      throw NotFoundException();
    } else if (response.statusCode == 401) {
      throw UnauthorizedExcption();
    } else if (response.statusCode == 403) {
      throw ForbiddenException();
    } else {
      throw ServerException();
    }

  }

  @override
  Future<ChoiceModel> getChoice(int id) async {
    final response = await client.get(
      Uri.parse('$baseUrl/answer/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return ChoiceModel.fromJson(json.decode(response.body));

    } else if (response.statusCode == 404) {
      throw NotFoundException();
    } else if (response.statusCode == 401) {
      throw UnauthorizedExcption();
    } else if (response.statusCode == 403) {
      throw ForbiddenException();
    } else {
      throw ServerException();
    }
  }

}