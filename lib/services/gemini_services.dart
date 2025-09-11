import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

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

  /// New function to enhance an image.
  ///
  /// Takes an [imageFile] and a [prompt] to guide the enhancement.
  /// Returns the enhanced image as a [File], or null if an error occurs.
  Future<File?> enhanceProfileImage(File imageFile, String prompt) async {
    try {
      final url = Uri.parse("$baseUrl?key=$apiKey");

      // Read image bytes and encode to base64
      final imageBytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(imageBytes);

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt},
                {
                  "inline_data": {
                    "mime_type": "image/jpeg", // or image/png
                    "data": base64Image
                  }
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        print("AIresponseBody--------------------: ${response.body}");
        final data = jsonDecode(response.body);
        final base64ImageData = data["candidates"]?[0]?["content"]?["parts"]?[0]?["inline_data"]?["data"];

        if (base64ImageData != null) {
          final imageBytes = base64Decode(base64ImageData);

          // Get temporary directory and create a file path
          final tempDir = await getTemporaryDirectory();
          final filePath = '${tempDir.path}/enhanced_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(filePath);

          // Write the bytes to the file and return it
          await file.writeAsBytes(imageBytes);
          return file;
        }
        return null;
      } else {
        final errorData = jsonDecode(response.body);
        print("Error ${response.statusCode}: ${errorData["error"]?["message"]}");
        return null;
      }
    } catch (e) {
      print("⚠️ Exception: $e");
      return null;
    }
  }
}
