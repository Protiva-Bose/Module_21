import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../data/models/login_screen_model.dart';
import '../core/constant/api_endpoints.dart';

class LoginViewModel extends ChangeNotifier {
  bool isLoading = false;
  LoginResponse? loginResponse;
  String? errorMessage;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    const String url = ApiEndPoints.login;

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      debugPrint("Response Status Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        loginResponse = LoginResponse.fromJson(data);
        isLoading = false;
        notifyListeners();
        return true;
      } else {
        errorMessage = "Login failed: ${response.statusCode}";
        isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
