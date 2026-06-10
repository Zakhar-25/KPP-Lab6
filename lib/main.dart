import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_screen.dart';
import 'calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Калькулятор застосунок',
      initialRoute: '/',
      
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/calculator': (context) => const CalculatorScreen(),
      },
    );
  }
}