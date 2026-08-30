import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  // ============================================================
  // API BASE URL
  // ============================================================

  static const String baseUrl = 'https://task-flow-website.onrender.com/api';

  // ============================================================
  // REQUEST TIMEOUT
  // ============================================================

  static const Duration requestTimeout = Duration(seconds: 30);

  // ============================================================
  // DEFAULT HEADERS
  // ============================================================

  static Map<String, String> get defaultHeaders {
    return {'Accept': 'application/json', 'Content-Type': 'application/json'};
  }

  // ============================================================
  // BUILD URL
  // ============================================================

  static Uri _buildUri(String endpoint) {
    return Uri.parse('$baseUrl$endpoint');
  }

  // ============================================================
  // GET REQUEST
  // ============================================================

  static Future<http.Response> get(String endpoint, {String? token}) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    try {
      final response = await http
          .get(_buildUri(endpoint), headers: headers)
          .timeout(requestTimeout);

      return response;
    } catch (e) {
      throw Exception('GET request failed: $e');
    }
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

    try {
      final response = await http
          .post(
            _buildUri(endpoint),
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(requestTimeout);

      return response;
    } catch (e) {
      throw Exception('POST request failed: $e');
    }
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

    try {
      final response = await http
          .put(
            _buildUri(endpoint),
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(requestTimeout);

      return response;
    } catch (e) {
      throw Exception('PUT request failed: $e');
    }
  }

  // ============================================================
  // DELETE REQUEST
  // ============================================================

  static Future<http.Response> delete(String endpoint, {String? token}) async {
    final headers = Map<String, String>.from(defaultHeaders);

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    try {
      final response = await http
          .delete(_buildUri(endpoint), headers: headers)
          .timeout(requestTimeout);

      return response;
    } catch (e) {
      throw Exception('DELETE request failed: $e');
    }
  }

  // ============================================================
  // PARSE JSON RESPONSE
  // ============================================================

  static dynamic parseResponse(http.Response response) {
    if (response.body.trim().isEmpty) {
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
