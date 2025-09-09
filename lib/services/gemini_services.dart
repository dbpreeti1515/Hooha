// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class GeminiService {
// final String apiKey = "AlzaSyDxr-q0H0CT7R7veO6UZTQPBN14fALEkc0";
// Client API key

//   final String apiKey = "AIzaSyCPH7sB4tIhylL9U3BGq9WQAQmc3EH4S5U"; // My Api Key

//   Future<String> sendMessage(List<Map<String, String>> chatHistory) async {
//     // Convert chatHistory into Gemini format
//     final contents = chatHistory.map((msg) {
//       return {
//         "role": msg["role"] == "user" ? "user" : "model",
//         "parts": [
//           {"text": msg["text"]}
//         ]
//       };
//     }).toList();

//     final url = Uri.parse(
//       "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey",
//     );

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"contents": contents}),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final reply = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];
//       return reply ?? "No response from AI 😅";
//     } else {
//       print('❌ Gemini error: ${response.body}');
//       return "Error ${response.statusCode}: ${response.body}";
//     }
//   }

// // for generate a auto bio
//   Future<String> askGemini(String prompt) async {
//     final url = Uri.parse(
//       "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey",
//     );

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({
//         "contents": [
//           {
//             "parts": [
//               {"text": prompt}
//             ]
//           }
//         ]
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data["candidates"][0]["content"]["parts"][0]["text"];
//     } else {
//       return "Error ${response.statusCode}: ${response.body}";
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey =
      "AIzaSyDxr-q0H0CT7R7veO6UZTQPBN14fALEkc0"; // Client API key

  // final String apiKey = "AIzaSyCPH7sB4tIhylL9U3BGq9WQAQmc3EH4S5U";

  final String baseUrl =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent";

  Future<String> sendMessage(List<Map<String, String>> chatHistory) async {
    try {
      final contents = chatHistory.map((msg) {
        return {
          "role": msg["role"] == "user" ? "user" : "model",
          "parts": [
            {"text": msg["text"] ?? ""}
          ]
        };
      }).toList();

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
        print("❌ Gemini error: ${response.body}");
        return "Error ${response.statusCode}: ${response.body}";
      }
    } catch (e) {
      return "⚠️ Exception: $e";
    }
  }

  // For Generate a Bio by AI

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
        print("❌ Gemini error: ${response.body}");
        return "Error ${response.statusCode}: ${response.body}";
      }
    } catch (e) {
      return "⚠️ Exception: $e";
    }
  }
}
