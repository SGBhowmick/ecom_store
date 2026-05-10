import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _baseUrl = "https://beta.happydaysuperstores.com/wp-json";

  Future<Map<String, dynamic>> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    final Uri registerUrl = Uri.parse('$_baseUrl/custom/v1/register');

    final String body = jsonEncode({
      'username': username,
      'email': email,
      'password': password,
    });

    final Map<String, String> headers = {'Content-Type': 'application/json'};

    try {
      final response = await http.post(
        registerUrl,
        headers: headers,
        body: body,
      );

      final Map<String, dynamic> responseBody = jsonDecode(response.body);

      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          responseBody['status'] == 'success') {
        return responseBody;
      } else {
        final String errorMessage =
            responseBody['message'] ?? "An unknown error occurred.";
        throw Exception(errorMessage);
      }
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<Map<String, dynamic>> loginUser({
    required String username,
    required String password,
  }) async {
    final Uri loginUrl = Uri.parse('$_baseUrl/jwt-auth/v1/token');

    final String body = jsonEncode({
      'username': username,
      'password': password,
    });

    final Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    try {
      final response = await http.post(
        loginUrl,
        headers: headers,
        body: body,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data.containsKey('token')) {
          print("JWT Token received successfully!");
          return data;
        } else {
          throw Exception('Login successful, but no token found in response.');
        }
      } else {
        throw Exception(
            'Failed to log in: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      throw Exception('An error occurred during login: $e');
    }
  }

  Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('user_token');
    await prefs.remove('user_email');
    await prefs.remove('user_nicename');
    await prefs.remove('user_display_name');

    print("🗑️ User data cleared successfully.");
  }
}
