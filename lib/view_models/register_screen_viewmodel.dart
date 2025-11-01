import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../core/constant/api_endpoints.dart';
import '../data/models/register_screen_model.dart';

class RegisterViewModel extends ChangeNotifier {
  bool isLoading = false;
  RegisterResponse? registerResponse;
  String? errorMessage;

  Future<bool> register({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    const String url = ApiEndPoints.register;
    debugPrint("🔹 Register API URL: $url");

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "firstName": firstName,
          "lastName": lastName,
          "mobile": mobile,
          "password": password,
        }),
      );

      debugPrint("Response Status Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        registerResponse = RegisterResponse.fromJson(data);
        debugPrint("Registration Success: ${registerResponse?.status}");
        isLoading = false;
        notifyListeners();
        return true;
      } else {
        errorMessage = "Failed with status code: ${response.statusCode}";
        debugPrint("Error: $errorMessage");
      }
    } catch (e) {
      errorMessage = e.toString();
      debugPrint("Exception: $errorMessage");
    }

    isLoading = false;
    notifyListeners();
    return false;
  }
}
