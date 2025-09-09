import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hooha/services/gemini_services.dart';

class ChatBotController extends GetxController {
  final GeminiService _geminiService = GeminiService();
  final TextEditingController textController = TextEditingController();
  final scrollController = ScrollController();

  // Reactive list of messages
  var messages = <Map<String, String>>[].obs;

  // Send a message
  var isLoading = false.obs;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    try {
      isLoading.value = true;

      // Add user message
      messages.add({"role": "user", "text": text});

      // Convert messages into Gemini API format
      final contents = messages.map((msg) {
        return {
          "role": msg["role"] == "user" ? "user" : "model",
          "parts": [
            {"text": msg["text"] ?? ""}
          ]
        };
      }).toList();

      // Get AI reply
      final reply = await _geminiService.generateContent(contents);

      // Add bot reply
      messages.add({"role": "model", "text": reply});
      scrollToBottom();
    } finally {
      isLoading.value = false;
    }
  }

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
