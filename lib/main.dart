import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F4FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7656E8),
          primary: const Color(0xFF7656E8),
          secondary: const Color(0xFFFF9B62),
        ),
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}
