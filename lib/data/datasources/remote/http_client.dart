import 'dart:convert'; 
import 'package:http/http.dart' as http;

class THttpHelper {
  static const String _baseUrl =
      'https://hooha-dating-app-x93ea.ondigitalocean.app'; // Replace with your API base URL

  // Helper method to make a GET request
  // Helper method to make a GET request with Bearer token
  static Future<Map<String, dynamic>> get(String endpoint) async {
    // final storage = GetStorage();
    // final token =  storage.read('driverToken');

    final token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiaWF0IjoxNzUxNDM0NjU2LCJleHAiOjE3NTQwMjY2NTZ9.CuPUEbeHrGUhxEG3seVieqnRSDSQ8DynnYIenKI-zHw";
    print("--------------token - $token");
    final response = await http.get(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {
        // ignore: unnecessary_null_comparison
        'Authorization': token != null ? 'Bearer $token' : '',
      },
    );
    return _handleResponse(response);
  }

  // Helper method to make a POST request
  static Future<Map<String, dynamic>> post(
      String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a PUT request
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  // Helper method to make a DELETE request
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  // Handle the HTTP response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      // throw Exception('Failed to load data: ${response.statusCode} ${response.body}');
      return json.decode(response.body);
    }
  }
}
