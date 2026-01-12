import 'package:flutter/material.dart';

import 'routes/app_router.dart';
import 'routes/route_names.dart';

void main() {
  runApp(const WorkPulseApp());
}

class WorkPulseApp extends StatelessWidget {
  const WorkPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WorkPulse',
      initialRoute: splashRoute,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
