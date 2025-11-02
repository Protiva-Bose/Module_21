import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';
import '../../data/models/login_screen_model.dart';

class LoginViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  LoginResponse? loginResponse;

  final TokenStorage _tokenStorage = TokenStorage();

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    loginResponse = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.login),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      print('LOGIN RESPONSE CODE: ${response.statusCode}');
      print('LOGIN RESPONSE BODY: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        loginResponse = LoginResponse.fromJson(data);

        if (loginResponse?.token != null && loginResponse!.token!.isNotEmpty) {
          await _tokenStorage.saveToken(loginResponse!.token!);

          isLoading = false;
          notifyListeners();
          return true;
        } else {
          errorMessage = "Token missing in response";
        }
      } else {
        errorMessage = "Login failed: ${response.statusCode}";
      }
    } catch (e) {
      errorMessage = "Exception: $e";
      print(e);
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    await _tokenStorage.clearToken();
    loginResponse = null;
    notifyListeners();
  }
}