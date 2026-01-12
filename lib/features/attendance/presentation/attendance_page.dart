import 'package:flutter/material.dart';
import 'package:workpulse_employee/core/session/employee_session.dart';
import 'package:workpulse_employee/features/attendance/data/attendance_api.dart';


class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final EmployeeSession session = EmployeeSession();
  final TextEditingController summaryController = TextEditingController();

  bool checkedIn = false;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    if (!session.isLoggedIn) {
      return const Scaffold(
        body: Center(
          child: Text(
            'No employee logged in',
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    final employeeId = session.employeeId!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        backgroundColor: const Color(0xFF8CD6F7),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Employee ID: $employeeId',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // ✅ CHECK IN
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: checkedIn || loading
                    ? null
                    : () async {
                        setState(() => loading = true);
                        try {
                          await AttendanceApi.checkIn(employeeId);

                          if (!mounted) return; // ✅ FIX

                          setState(() => checkedIn = true);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Check-in successful'),
                            ),
                          );
                        } catch (e) {
                          if (!mounted) return; // ✅ FIX
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(e.toString())),
                          );
                        } finally {
                          if (mounted) {
                            setState(() => loading = false);
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8CD6F7),
                ),
                child: const Text(
                  'Check In',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 📝 SUMMARY
            TextField(
              controller: summaryController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Daily Work Summary *',
                hintText: 'What did you work on today?',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // ✅ CHECK OUT
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: !checkedIn || loading
                    ? null
                    : () async {
                        if (summaryController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Daily summary is required before check-out',
                              ),
                            ),
                          );
                          return;
                        }

                        setState(() => loading = true);
                        try {
                          await AttendanceApi.checkOut(
                            employeeId,
                            summaryController.text.trim(),
                          );

                          if (!mounted) return; // ✅ FIX

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Check-out successful'),
                            ),
                          );
                        } catch (e) {
                          if (!mounted) return; // ✅ FIX
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(e.toString())),
                          );
                        } finally {
                          if (mounted) {
                            setState(() => loading = false);
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8CD6F7),
                ),
                child: const Text(
                  'Check Out',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
