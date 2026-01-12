import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AdminEmployeeListPage extends StatefulWidget {
  const AdminEmployeeListPage({super.key});

  @override
  State<AdminEmployeeListPage> createState() => _AdminEmployeeListPageState();
}

class _AdminEmployeeListPageState extends State<AdminEmployeeListPage> {
  static const String baseUrl = 'http://192.168.1.7:5000';
  // ⚠️ Update IP if backend IP changes

  bool loading = true;
  String? deletingEmployeeId;

  List<Map<String, dynamic>> employees = [];

  @override
  void initState() {
    super.initState();
    fetchEmployees();
  }

  // ================= FETCH EMPLOYEES =================
  Future<void> fetchEmployees() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/admin/employees'),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      setState(() {
        employees = List<Map<String, dynamic>>.from(
          data['employees'].map(
            (e) => {
              'employeeId': e['employee_id'],
              'name': e['name'],
              'phone': e['phone'],
            },
          ),
        );
        loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to load employees')),
      );
    }
  }

  // ================= DELETE EMPLOYEE =================
  Future<void> deleteEmployee(String employeeId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text('Delete employee $employeeId?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => deletingEmployeeId = employeeId);

    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/admin/employees/$employeeId'),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          employees.removeWhere(
            (e) => e['employeeId'] == employeeId,
          );
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Employee deleted')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Delete failed')),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Delete failed')),
      );
    } finally {
      if (mounted) setState(() => deletingEmployeeId = null);
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee List'),
        backgroundColor: const Color(0xFF8CD6F7),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : employees.isEmpty
              ? const Center(child: Text('No employees found'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: employees.length,
                  itemBuilder: (context, index) {
                    final emp = employees[index];
                    final isDeleting =
                        deletingEmployeeId == emp['employeeId'];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: Text(
                          emp['employeeId'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          '${emp['name']} • ${emp['phone']}',
                        ),
                        trailing: isDeleting
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () =>
                                    deleteEmployee(emp['employeeId']),
                              ),
                      ),
                    );
                  },
                ),
    );
  }
}
