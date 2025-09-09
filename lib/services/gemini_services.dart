import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey =
      "AIzaSyDxr-q0H0CT7R7veO6UZTQPBN14fALEkc0"; // Client API key

  // final String apiKey = "AIzaSyCPH7sB4tIhylL9U3BGq9WQAQmc3EH4S5U";

  final String baseUrl =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent";

  Future<String> generateContent(List<Map<String, dynamic>> contents) async {
    try {
      final url = Uri.parse("$baseUrl?key=$apiKey");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"contents": contents}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
            "⚠️ No response from AI";
      } else {
        final errorData = jsonDecode(response.body);
        return errorData["error"]?["message"] ??
            "Error ${response.statusCode}: Something went wrong";
      }
    } catch (e) {
      return "⚠️ Exception: $e";
    }
  }

  // Future<String> sendMessage(List<Map<String, String>> chatHistory) async {
  //   try {
  //     final contents = chatHistory.map((msg) {
  //       return {
  //         "role": msg["role"] == "user" ? "user" : "model",
  //         "parts": [
  //           {"text": msg["text"] ?? ""}
  //         ]
  //       };
  //     }).toList();

  //     final url = Uri.parse("$baseUrl?key=$apiKey");

  //     final response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({"contents": contents}),
  //     );

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
  //           "⚠️ No response from AI";
  //     } else {
  //       final errorData = jsonDecode(response.body);
  //       return errorData["error"]?["message"] ??
  //           "Error ${response.statusCode}: Something went wrong";
  //     }
  //   } catch (e) {
  //     return "⚠️ Exception: $e";
  //   }
  // }

  Future<String> askGemini(String prompt) async {
    try {
      final url = Uri.parse("$baseUrl?key=$apiKey");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
            "⚠️ No response from AI";
      } else {
        final errorData = jsonDecode(response.body);
        return errorData["error"]?["message"] ??
            "Error ${response.statusCode}: Something went wrong";
      }
    } catch (e) {
      return "⚠️ Exception: $e";
    }
  }
}
