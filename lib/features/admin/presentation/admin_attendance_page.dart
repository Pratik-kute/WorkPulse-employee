import 'package:flutter/material.dart';
import '../data/admin_attendance_api.dart';

class AdminAttendancePage extends StatefulWidget {
  const AdminAttendancePage({super.key});

  @override
  State<AdminAttendancePage> createState() => _AdminAttendancePageState();
}

class _AdminAttendancePageState extends State<AdminAttendancePage> {
  bool loading = true;
  String? error;
  List<Map<String, dynamic>> attendance = [];

  @override
  void initState() {
    super.initState();
    _loadAttendance();
  }

  Future<void> _loadAttendance() async {
    try {
      final data = await AdminAttendanceApi.getAllAttendance();
      if (!mounted) return;
      setState(() {
        attendance = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance Report'),
        backgroundColor: const Color(0xFF8CD6F7),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Text(error!))
              : attendance.isEmpty
                  ? const Center(child: Text('No attendance records'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: attendance.length,
                      itemBuilder: (context, index) {
                        final item = attendance[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Employee ID: ${item['employeeId']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text('Check-in: ${item['checkIn'] ?? '-'}'),
                                Text('Check-out: ${item['checkOut'] ?? '-'}'),
                                const SizedBox(height: 8),
                                const Text(
                                  'Daily Summary',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  item['summary']?.toString().isNotEmpty == true
                                      ? item['summary']
                                      : 'Not submitted',
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}