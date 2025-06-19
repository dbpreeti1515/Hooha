import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0828),
      body: Center(
        child: Text(
          'Welcome to the Home Screen',
        ),
      ),
    );
  }
}