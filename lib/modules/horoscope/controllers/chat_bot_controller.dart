import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/services/gemini_services.dart';

class ChatBotController extends GetxController {
  final GeminiService _geminiService = GeminiService();
  final TextEditingController textController = TextEditingController();

  // Reactive list of messages
  var messages = <Map<String, String>>[].obs;

  // Send a message
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Add user message
    messages.add({"role": "user", "text": text});

    // Call Gemini API with full chat history
    final reply = await _geminiService.sendMessage(messages);

    // Add bot reply
    messages.add({"role": "model", "text": reply});
  }
}
