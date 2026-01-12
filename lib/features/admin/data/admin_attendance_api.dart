import 'dart:convert';
import 'package:http/http.dart' as http;

class AdminAttendanceApi {
static const String baseUrl = 'http://192.168.1.7:5000';

  static Future<List<Map<String, dynamic>>> getAllAttendance() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/attendance'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data['attendance']);
    } else {
      throw Exception('Failed to load attendance');
    }
  }
}
