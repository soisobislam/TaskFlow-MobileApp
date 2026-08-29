import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ============================================================
  // API BASE URL
  // ============================================================
  //
  // Replace this with your Laravel API URL.
  //
  // Example:
  // https://yourwebsite.com/api
  //
  static const String baseUrl = 'https://task-flow-website.onrender.com/api';

  // ============================================================
  // DEFAULT HEADERS
  // ============================================================

  static Map<String, String> get defaultHeaders {
    return {'Accept': 'application/json', 'Content-Type': 'application/json'};
  }

  // ============================================================
  // GET REQUEST
  // ============================================================

  static Future<http.Response> get(String endpoint, {String? token}) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
    );

    return response;
  }

  // ============================================================
  // POST REQUEST
  // ============================================================

  static Future<http.Response> post(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
      body: body != null ? jsonEncode(body) : null,
    );

    return response;
  }

  // ============================================================
  // PUT REQUEST
  // ============================================================

  static Future<http.Response> put(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
      body: body != null ? jsonEncode(body) : null,
    );

    return response;
  }

  // ============================================================
  // DELETE REQUEST
  // ============================================================

  static Future<http.Response> delete(String endpoint, {String? token}) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: headers,
    );

    return response;
  }

  // ============================================================
  // JSON RESPONSE HELPER
  // ============================================================

  static dynamic parseResponse(http.Response response) {
    if (response.body.isEmpty) {
      return null;
    }

    try {
      return jsonDecode(response.body);
    } catch (e) {
      return response.body;
    }
  }

  // ============================================================
  // CHECK SUCCESS
  // ============================================================

  static bool isSuccess(http.Response response) {
    return response.statusCode >= 200 && response.statusCode < 300;
  }
}
