import 'dart:convert';
import 'package:http/http.dart' as http;

class AttendanceApi {
static const String baseUrl = 'http://192.168.1.7:5000';


  static Future<void> checkIn(String employeeId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/attendance/check-in'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'employeeId': employeeId,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['error']);
    }
  }

  static Future<void> checkOut(
    String employeeId,
    String summary,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/attendance/check-out'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'employeeId': employeeId,
        'summary': summary,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['error']);
    }
  }
}
