import 'package:flutter/material.dart';

import 'screens/quiz_page.dart';

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF35C9A5),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const QuizPage(),
    );
  }
}
