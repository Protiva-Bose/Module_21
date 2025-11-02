import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';

class UpdateTaskViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> updateTask(String id, String status) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();
      final url = Uri.parse('${ApiEndPoints.updatedpTask}/$id/$status');

      debugPrint('PUT → $url');
      debugPrint('Token → $token');
      debugPrint('Body → ${jsonEncode({'status': status})}');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'token': token.toString(),
        },
      );

      debugPrint('Response (${response.statusCode}) → ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        final decoded = jsonDecode(response.body);
        _error = decoded['message'] ?? 'Failed to update task';
        return false;
      }
    } catch (e) {
      debugPrint('Error updating task: $e');
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _error = null;
    notifyListeners();
  }
}
