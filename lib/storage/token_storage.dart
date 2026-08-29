import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  // ============================================================
  // SECURE STORAGE INSTANCE
  // ============================================================

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  // ============================================================
  // STORAGE KEY
  // ============================================================

  static const String _tokenKey = 'auth_token';

  // ============================================================
  // SAVE TOKEN
  // ============================================================

  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  // ============================================================
  // GET TOKEN
  // ============================================================

  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // ============================================================
  // CHECK IF TOKEN EXISTS
  // ============================================================

  static Future<bool> hasToken() async {
    final token = await getToken();

    return token != null && token.isNotEmpty;
  }

  // ============================================================
  // DELETE TOKEN
  // ============================================================

  static Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  // ============================================================
  // CLEAR ALL STORED DATA
  // ============================================================

  static Future<void> clearStorage() async {
    await _storage.deleteAll();
  }
}
