import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';
import '../../data/models/profile_details_model.dart';

class ProfileViewModel extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ProfileDetailsResponse? _profile;
  ProfileDetailsResponse? get profile => _profile;

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    _profile = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = 'No token found. Please login again.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse(ApiEndPoints.profileDetails),
        headers: {
          'Content-Type': 'application/json',
          'token': '$token',
        },
      );

      print('PROFILE STATUS: ${response.statusCode}');
      print('PROFILE BODY: ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        _profile = ProfileDetailsResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        _errorMessage = 'Unauthorized – logging out';
        await _tokenStorage.clearToken();
      } else {
        _errorMessage = 'Failed: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}