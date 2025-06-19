import 'package:flutter/material.dart';

class LikedByScreen extends StatelessWidget {
  const LikedByScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LikedByScreen'),
      ),
      body: Center(
        child: Text(
          'Welcome to the LikedBy Screen',
        ),
      ),
    );
  }
}