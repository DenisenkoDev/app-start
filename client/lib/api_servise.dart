// Сервис для работы с API
import 'dart:convert';
import 'package:client/config.dart';
import 'package:http/http.dart' as http;

// Сервис для работы с API
class ApiService {
  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  ApiService._internal();

  Future<Map<String, dynamic>> getGreeting(
    String path,
    Map<String, String> queryParams,
  ) async {
    http.Client? client;
    try {
      client = http.Client();
      final baseUrl = ConfigService().baseUrl;
      if (baseUrl == null) {
        throw Exception('Base URL не инициализирован');
      }

      final uri = Uri.parse(
        '$baseUrl$path',
      ).replace(queryParameters: queryParams);
      final response = await client
          .get(uri)
          .timeout(Duration(milliseconds: ConfigService().config.apiTimeout));

      if (response.statusCode == 200) {
        // Декодируем JSON в Map<String, dynamic>
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return responseData;
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Request failed: $e');
    } finally {
      client?.close();
    }
  }
}
