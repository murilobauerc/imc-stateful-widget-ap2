import 'package:flutter/material.dart';

import 'screens/calculator_screen.dart';

void main() {
  runApp(const ImcCalculatorApp());
}

class ImcCalculatorApp extends StatelessWidget {
  const ImcCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B9BD5),
          brightness: Brightness.light,
          primary: const Color(0xFF5B9BD5),
        ),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}
