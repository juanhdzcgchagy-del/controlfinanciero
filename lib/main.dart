import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ControlFinanciero());
}

class ControlFinanciero extends StatelessWidget {
  const ControlFinanciero({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ControlFinanciero',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}