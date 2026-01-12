import 'package:flutter/material.dart';

import '../features/auth/presentation/splash_screen.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/admin_login_page.dart';
import '../features/employee/presentation/employee_home_page.dart';
import '../features/admin/presentation/admin_home_page.dart';

import 'route_names.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case splashRoute:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case loginRoute:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );

      case adminLoginRoute:
        return MaterialPageRoute(
          builder: (_) => const AdminLoginPage(),
        );

      case employeeHomeRoute:
        return MaterialPageRoute(
          builder: (_) => const EmployeeHomePage(),
        );

      case adminHomeRoute:
        return MaterialPageRoute(
          builder: (_) => const AdminHomePage(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
