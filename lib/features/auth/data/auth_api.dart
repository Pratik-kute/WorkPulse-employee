import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class AuthApi {
static const String baseUrl = 'http://192.168.1.7:5000';


  static Future<Map<String, dynamic>> employeeLogin({
    required String employeeId,
    required String password,
  }) async {
    debugPrint("🔵 API CALL STARTED");

    final response = await http.post(
      Uri.parse('$baseUrl/auth/employee/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'employeeId': employeeId,
        'password': password,
      }),
    );

    debugPrint("🔵 STATUS: ${response.statusCode}");
    debugPrint("🔵 BODY: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception(data['error'] ?? 'Login failed');
    }
  }
}
