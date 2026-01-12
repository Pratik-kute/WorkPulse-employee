import 'package:flutter/material.dart';
import '../../../routes/route_names.dart';
import '../data/auth_api.dart';
import 'package:workpulse_employee/core/session/employee_session.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const Color primaryBlue = Color(0xFF8CD6F7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          const LoginBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    28,
                    0,
                    28,
                    keyboardHeight > 0 ? keyboardHeight + 20 : 0,
                  ),
                  child: const LoginForm(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= BACKGROUND ================= */

class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final bool keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 100,
          child: Container(
            height: 120,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/splashbg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        Positioned(
          right: -35,
          top: 160,
          child: Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 117, 178, 206),
              shape: BoxShape.circle,
            ),
          ),
        ),

        if (!keyboardOpen)
          Positioned(
            left: -35,
            bottom: 110,
            child: Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 117, 178, 206),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}

/* ================= FORM ================= */

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _obscurePassword = true;

  final TextEditingController empIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // DEMO CREDENTIALS
  final String demoEmployeeId = "EMP001";
  final String demoPassword = "123456";

  static const Color primaryBlue = Color(0xFF8CD6F7);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 90),

        const Text(
          'Welcome to,',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
        ),

        const SizedBox(height: 4),

        const Text(
          'WorkPulse',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: primaryBlue,
          ),
        ),

        const SizedBox(height: 50),

        // EMPLOYEE ID
        TextField(
          controller: empIdController,
          decoration: InputDecoration(
            hintText: 'Employee Id',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),

        const SizedBox(height: 18),

        // PASSWORD
        TextField(
          controller: passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: 'Password',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
          ),
        ),

        const SizedBox(height: 28),

        // LOGIN BUTTON
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () async {
              final id = empIdController.text.trim();
              final pass = passwordController.text.trim();

              debugPrint('🟡 LOGIN CLICKED');

              if (id.isEmpty || pass.isEmpty) {
                debugPrint('🔴 EMPTY FIELDS');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please enter Employee ID and Password"),
                  ),
                );
                return;
              }

              try {
                debugPrint('🟡 CALLING LOGIN API');

                final result = await AuthApi.employeeLogin(
                  employeeId: id,
                  password: pass,
                );

                debugPrint('🟢 API SUCCESS: $result');

                EmployeeSession().setEmployee(result['employee']);
                debugPrint('🟢 SESSION SET');

                if (!mounted) return;

                Navigator.pushReplacementNamed(context, employeeHomeRoute);
                debugPrint('🟢 NAVIGATION DONE');
              } catch (e) {
                debugPrint('🔴 LOGIN ERROR: $e');

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString().replaceAll('Exception: ', '')),
                  ),
                );
              }
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'LOGIN',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Contact HR Team'),
                  content: const Text(
                    'For password reset, please contact the HR team.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            child: const Text(
              'Forgot Password?',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),

        const SizedBox(height: 14),

        const Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text('OR'),
            ),
            Expanded(child: Divider()),
          ],
        ),

        const SizedBox(height: 18),

        // ADMIN LOGIN (UNCHANGED UI)
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(context, adminLoginRoute);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: primaryBlue),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Admin Login',
              style: TextStyle(color: primaryBlue, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 20),

        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(fontSize: 12, color: Colors.black87),
            children: [
              const TextSpan(text: 'By signing in, you agree to our '),
              WidgetSpan(
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Terms & Conditions'),
                        content: const Text(
                          'Please contact the HR team for complete Terms & Conditions.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      color: primaryBlue,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
