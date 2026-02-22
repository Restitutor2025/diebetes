import 'dart:async';
import 'dart:convert';

import 'package:flutter_application_1/model/tinput.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class DiebityNotifier extends AsyncNotifier<int> {
  final String baseUrl = "http://10.0.2.2:8000";

  @override
  FutureOr<int> build() => -1;

  Future<int> insertInformation(TotalInput s) async {
    state = const AsyncLoading();

    final url = Uri.parse("$baseUrl/insert");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(s.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("에러 발생: ${response.statusCode}\n${response.body}");
    }

    final decoded = json.decode(utf8.decode(response.bodyBytes));
    final result = decoded["result"];

    if (result is! int) {
      throw Exception("서버 응답 형식이 예상과 다름: $decoded");
    }

    state = AsyncData(result);
    return result;
  }
}

final diebityNotifierProvider = AsyncNotifierProvider<DiebityNotifier, int>(
  DiebityNotifier.new,
);
