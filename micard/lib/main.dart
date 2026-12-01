import 'package:flutter/material.dart';

const Color cardColor = Color(0xFF00897B);

void main() {
  runApp(const MiCardApp());
}

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiCard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: cardColor),
        useMaterial3: true,
      ),
      home: const MiCardPage(),
    );
  }
}

class MiCardPage extends StatelessWidget {
  const MiCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cardColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 52,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 64, color: cardColor),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ngô Nhật Phong',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'FLUTTER DEVELOPER',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 16),
                const SizedBox(
                  width: 150,
                  child: Divider(color: Colors.white70, thickness: 1),
                ),
                const SizedBox(height: 12),
                const _ContactCard(icon: Icons.phone, text: '+84 912 345 678'),
                const _ContactCard(icon: Icons.email, text: 'hello@NhatPhongcard.dev'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: cardColor),
        title: Text(
          text,
          style: const TextStyle(color: cardColor, fontSize: 16),
        ),
      ),
    );
  }
}
