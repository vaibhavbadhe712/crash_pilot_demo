import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/dependency_injection/dependency_locator.dart';
import 'package:crash_pilot_demo/core/navigation/navigation.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  runApp(const CrashPilotDemoApp());
}

class CrashPilotDemoApp extends StatelessWidget {
  const CrashPilotDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CrashPilot BLoC Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: CustomColor.primary,
        scaffoldBackgroundColor: CustomColor.background,
      ),
      routerConfig: appRouter,
    );
  }
}
