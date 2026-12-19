import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/external_todo.dart';

/// Service untuk mengambil daftar todo dari REST API publik (Bab 6).
class ExternalTodoService {
  ExternalTodoService({http.Client? client})
    : _client = client ?? http.Client();

  static const _baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client _client;

  Future<List<ExternalTodo>> fetchTodos() async {
    final uri = Uri.parse('$_baseUrl/todos?_limit=10');
    final response = await _client.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data. Status: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! List) {
      throw const FormatException('Format data tidak sesuai ekspektasi.');
    }

    return decoded
        .map((item) => ExternalTodo.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
