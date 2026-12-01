import 'package:flutter/material.dart';

import 'screens/bmi_calculator_screen.dart';

void main() {
  runApp(const BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF6658D3);

    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          primary: seedColor,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F5FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F5FA),
          foregroundColor: Color(0xFF20213A),
          centerTitle: true,
        ),
      ),
      home: const BMICalculatorScreen(),
    );
  }
}
