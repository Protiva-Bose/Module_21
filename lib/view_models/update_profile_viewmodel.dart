import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';
import '../../data/models/update_profile_model.dart';

class UpdateProfileViewModel extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _successMessage;
  String? get successMessage => _successMessage;

  Future<bool> updateProfile(UpdateProfileRequest request) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        _errorMessage = 'No token found. Please login again.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final response = await http.post(
        Uri.parse(ApiEndPoints.updateProfile),
        headers: {
          'Content-Type': 'application/json',
          'token': token,
        },
        body: jsonEncode(request.toJson()),
      );

      print('UPDATE STATUS: ${response.statusCode}');
      print('UPDATE BODY: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        _successMessage = 'Profile updated successfully!';
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final error = jsonDecode(response.body);
        _errorMessage = error['message'] ?? 'Update failed';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }
}