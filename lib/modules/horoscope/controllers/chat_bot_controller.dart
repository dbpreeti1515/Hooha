import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:hooha/modules/home/controller/current_user_controller.dart';
import 'package:hooha/modules/horoscope/view/widgets/ai_prompts.dart';
import 'package:hooha/services/gemini_services.dart';

class ChatBotController extends GetxController {
  final CurrentUserController currentUserController = Get.find();
  final GeminiService _geminiService = GeminiService();
  final scrollController = ScrollController();

  // Predefined prompts (reactive)
  var predefinedPrompts = PredefinedQuestions.all.obs;

  var messages = <Map<String, String>>[].obs;
  var isLoading = false.obs;

void handlePromptTap(String prompt) {
  sendMessage(prompt);
  predefinedPrompts.remove(prompt); 
}


  Future<void> sendMessage(String prompt) async {
    if (prompt.trim().isEmpty) return;

    try {
      isLoading.value = true;

      // Show user message
      messages.add({"role": "user", "text": prompt});

      // 👇 Remove from list so user can’t send it again
      predefinedPrompts.remove(prompt);

      final user = currentUserController.userModel.value?.data;
      String finalPrompt;

      // Map short → expanded detailed prompt
      if (prompt == PredefinedQuestions.horoscope) {
        finalPrompt = AiPrompts.horoscopePrompt(
          zodiacSign: user?.zodiacSign ?? "Unknown",
          dob: user?.dob ?? "Unknown",
          currentDate: DateTime.now().toIso8601String().split("T").first,
        );
      } else if (prompt == PredefinedQuestions.datingAdvice) {
        finalPrompt = AiPrompts.datingAdvicePrompt(
          zodiacSign: user?.zodiacSign ?? "Unknown",
        );
      } else if (prompt == PredefinedQuestions.relationshipChallenges) {
        finalPrompt = AiPrompts.relationshipChallengesPrompt(
          zodiacSign: user?.zodiacSign ?? "Unknown",
        );
      } else if (prompt == PredefinedQuestions.perfectDateIdea) {
        finalPrompt = AiPrompts.perfectDateIdeaPrompt(
          zodiacSign: user?.zodiacSign ?? "Unknown",
          todayDate: DateTime.now().toIso8601String().split("T").first,
        );
      } else {
        finalPrompt = prompt; // fallback for free text
      }

      // Convert messages into Gemini API format
      final contents = messages.map((msg) {
        return {
          "role": msg["role"] == "user" ? "user" : "model",
          "parts": [
            {"text": msg["text"] ?? ""}
          ]
        };
      }).toList();

      // Replace last user text with expanded AI prompt
      contents.last["parts"] = [
        {"text": finalPrompt}
      ];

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

