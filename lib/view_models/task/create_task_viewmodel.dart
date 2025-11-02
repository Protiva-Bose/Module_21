import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:module_t_oo/core/constant/api_endpoints.dart';
import 'package:module_t_oo/core/services/token_storage.dart';
import '../../data/models/task/create_task_model.dart';

class CreateTaskViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  Task? _createdTask;

  bool get isLoading => _isLoading;
  String? get error => _error;
  Task? get createdTask => _createdTask;

  Future<void> createTask(Task task) async {
    _isLoading = true;
    _error = null;
    _createdTask = null;
    notifyListeners();

    try {
      final url = Uri.parse(ApiEndPoints.createTask);
      final token = await TokenStorage().getToken();

      debugPrint('POST: $url');
      debugPrint('token: ${token.toString()}');
      debugPrint('Request body: ${task.toJson()}');

      final response = await http.post(
        url,
        headers: {'token' : token.toString(), 'Content-Type': 'application/json'},
        body: jsonEncode(task.toJson()),
      );

      debugPrint('Response (${response.statusCode}): ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonMap = jsonDecode(response.body);

        final bool isSuccess = jsonMap['status'] == 'success' ||
            jsonMap['success'] == true ||
            response.statusCode == 201;

        if (isSuccess) {
          final data = jsonMap['data'] ?? jsonMap;
          _createdTask = Task.fromJson(data);
        } else {
          throw Exception(jsonMap['message'] ?? 'Unknown error from server');
        }
      } else {
        String message = 'Server error (${response.statusCode})';
        try {
          final errorBody = jsonDecode(response.body);
          message = errorBody['message'] ?? message;
        } catch (_) {}
        throw Exception(message);
      }
    } catch (e) {
      debugPrint('Error: $e');
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _error = null;
    _createdTask = null;
    notifyListeners();
  }
}
