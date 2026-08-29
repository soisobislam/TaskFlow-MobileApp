import 'api_service.dart';

class AuthService {
  // ============================================================
  // LOGIN
  // ============================================================

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await ApiService.post(
        '/login',
        body: {'email': email, 'password': password},
      );

      final data = ApiService.parseResponse(response);

      if (ApiService.isSuccess(response)) {
        return {
          'success': true,
          'message': data['message'] ?? 'Login successful.',
          'token': data['token'],
          'user': data['user'],
        };
      }

      return {'success': false, 'message': _getErrorMessage(data)};
    } catch (e) {
      return {'success': false, 'message': 'Unable to connect to the server.'};
    }
  }

  // ============================================================
  // REGISTER
  // ============================================================

  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await ApiService.post(
        '/register',
        body: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );

      final data = ApiService.parseResponse(response);

      if (ApiService.isSuccess(response)) {
        return {
          'success': true,
          'message': data['message'] ?? 'Account created successfully.',
          'token': data['token'],
          'user': data['user'],
        };
      }

      return {'success': false, 'message': _getErrorMessage(data)};
    } catch (e) {
      return {'success': false, 'message': 'Unable to connect to the server.'};
    }
  }

  // ============================================================
  // GET CURRENT USER
  // ============================================================

  static Future<Map<String, dynamic>> getCurrentUser({
    required String token,
  }) async {
    try {
      final response = await ApiService.get('/user', token: token);

      final data = ApiService.parseResponse(response);

      if (ApiService.isSuccess(response)) {
        return {'success': true, 'user': data['user'] ?? data};
      }

      return {'success': false, 'message': _getErrorMessage(data)};
    } catch (e) {
      return {'success': false, 'message': 'Unable to connect to the server.'};
    }
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  static Future<Map<String, dynamic>> logout({required String token}) async {
    try {
      final response = await ApiService.post('/logout', token: token);

      final data = ApiService.parseResponse(response);

      if (ApiService.isSuccess(response)) {
        return {
          'success': true,
          'message': data['message'] ?? 'Logout successful.',
        };
      }

      return {'success': false, 'message': _getErrorMessage(data)};
    } catch (e) {
      return {'success': false, 'message': 'Unable to connect to the server.'};
    }
  }

  // ============================================================
  // ERROR MESSAGE HANDLER
  // ============================================================

  static String _getErrorMessage(dynamic data) {
    if (data == null) {
      return 'Something went wrong.';
    }

    if (data is Map) {
      // Standard Laravel message
      if (data['message'] != null) {
        return data['message'].toString();
      }

      // Laravel validation errors
      if (data['errors'] is Map) {
        final errors = data['errors'] as Map;

        if (errors.isNotEmpty) {
          final firstError = errors.values.first;

          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }

          return firstError.toString();
        }
      }
    }

    return 'Something went wrong.';
  }
}
