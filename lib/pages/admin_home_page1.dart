import 'package:flutter/material.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  final TextEditingController empIdController = TextEditingController();
  final TextEditingController empNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController contactController = TextEditingController();

  final List<Map<String, String>> employees = [];

  void addEmployee() {
    final id = empIdController.text.trim();
    final name = empNameController.text.trim();
    final password = passwordController.text.trim();
    final contact = contactController.text.trim();

    if (id.isEmpty || name.isEmpty || password.isEmpty || contact.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() {
      employees.add({
        "id": id,
        "name": name,
        "password": password,
        "contact": contact,
      });
    });

    empIdController.clear();
    empNameController.clear();
    passwordController.clear();
    contactController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Employee added successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: const Color(0xFF8CD6F7),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Add New Employee",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            _inputField("Employee ID", empIdController),
            const SizedBox(height: 12),

            _inputField("Employee Name", empNameController),
            const SizedBox(height: 12),

            _inputField("Password", passwordController, obscure: true),
            const SizedBox(height: 12),

            _inputField("Contact Number", contactController,
                keyboard: TextInputType.phone),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: addEmployee,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8CD6F7),
                ),
                child: const Text(
                  "Add Employee",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 10),

            const Text(
              "Employee List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            employees.isEmpty
                ? const Text(
                    "No employees added yet",
                    style: TextStyle(color: Colors.grey),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: employees.length,
                    itemBuilder: (context, index) {
                      final emp = employees[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(emp["name"] ?? ""),
                          subtitle: Text(
                            "ID: ${emp["id"]}\nContact: ${emp["contact"]}",
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                employees.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _inputField(
    String label,
    TextEditingController controller, {
    bool obscure = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
