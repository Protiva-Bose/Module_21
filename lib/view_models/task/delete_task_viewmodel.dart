import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:module_t_oo/core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';

class DeleteTaskViewmodel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> deleteTask(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final url = Uri.parse("${ApiEndPoints.deleteTask}/$id");
      final token = await TokenStorage().getToken();
      debugPrint('PUT → $url');
      debugPrint('Token → $token');

      final response = await http.get(
        url,
        headers: {'token' : token.toString(), 'Content-Type': 'application/json'}
      );

      debugPrint('Response (${response.statusCode}) → ${response.body}');
      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _error = decoded['message'] ?? 'Failed to delete task';
        return false;
      }
    } catch (e) {
      debugPrint('Error deleting task: $e');
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
