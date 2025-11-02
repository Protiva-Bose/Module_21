// lib/core/services/token_storage.dart
import 'package:shared_preferences/shared_preferences.dart';

/// Simple wrapper around SharedPreferences to store / retrieve the JWT.
class TokenStorage {
  // Key used in SharedPreferences
  static const String _tokenKey = 'auth_token';
  static const String _mailKey = 'email';
  static const String _otpKey = 'otp';

  /// Save the token (called after successful login)
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    print('TOKEN SAVED: $token'); // DEBUG
  }

  /// Retrieve the token (used in ProfileViewModel)
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    print('TOKEN READ: $token'); // DEBUG
    return token;
  }

  /// Clear token (logout)
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    print('TOKEN CLEARED');
  }

  Future<void> saveEmail(String mail) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_mailKey, mail);
    print('EMAIL SAVED: ${await getEmail()}'); // DEBUG
  }

  /// Retrieve the token (used in ProfileViewModel)
  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    final mail = prefs.getString(_mailKey);
    return mail;
  }


  Future<void> saveOtp(String otp) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_otpKey, otp);
    print('OTP SAVED: ${await getOtp()}'); // DEBUG
  }

  /// Retrieve the token (used in ProfileViewModel)
  Future<String?> getOtp() async {
    final prefs = await SharedPreferences.getInstance();
    final otp = prefs.getString(_otpKey);
    return otp;
  }
}