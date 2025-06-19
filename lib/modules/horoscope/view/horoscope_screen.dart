import 'package:flutter/material.dart';

class HoroscopeScreen extends StatelessWidget {
  const HoroscopeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HoroscopeScreen'),
      ),
      body: Center(
        child: Text(
          'Welcome to the HoroscopeScreen',
        ),
      ),
    );
  }
}