import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';

class VerificationViewmodel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  final TokenStorage _tokenStorage = TokenStorage();

  Future<bool> sendOtp(String email) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await TokenStorage().saveEmail(email);
      final response = await http.get(
        Uri.parse("${ApiEndPoints.verifyMail}/$email"),
        headers: {"Content-Type": "application/json"},
      );

      debugPrint('response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint(data.toString());
        debugPrint(response.toString());
        isLoading = false;
        return true;
      } else {
        errorMessage = "Verification failed: ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Exception: $e";
      print(e);
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> verifyOtp(String otp) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final email = await TokenStorage().getEmail();
    debugPrint("Email: $email");

    try {
      await TokenStorage().saveOtp(otp);
      final response = await http.get(
        Uri.parse("${ApiEndPoints.verifyOtp}/$email/$otp"),
        headers: {"Content-Type": "application/json"},
      );

      debugPrint('response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint(data.toString());
        debugPrint(response.toString());
        isLoading = false;
        return true;
      } else {
        errorMessage = "Otp Verification failed: ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Exception: $e";
      print(e);
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> changePass(String newPass) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    final email = await TokenStorage().getEmail();
    final otp = await TokenStorage().getOtp();

    final url = ApiEndPoints.changePassword;
    final body = jsonEncode({
      "email": email,
      "OTP": otp,
      "password": newPass
    });

    final header = {
      "Content-Type": "application/json"
    };

    debugPrint("url: $url");
    debugPrint("body: $body");
    debugPrint("header: $header");

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: header,
        body: body
      );

      debugPrint('response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint(data.toString());
        debugPrint(response.toString());
        isLoading = false;
        return true;
      } else {
        errorMessage = "Change Password failed: ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Exception: $e";
      print(e);
    }

    isLoading = false;
    notifyListeners();
    return false;
  }
}