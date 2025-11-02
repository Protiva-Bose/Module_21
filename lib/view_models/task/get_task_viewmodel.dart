import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constant/api_endpoints.dart';
import '../../core/services/token_storage.dart';
import '../../data/models/task/get_task_model.dart';

class TaskViewModel extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  List<Task> _allTasks = [];
  List<Task> get allTasks => _allTasks;

  List<Task> _newTasks = [];
  List<Task> get newTasks => _newTasks;

  List<Task> _completedTasks = [];
  List<Task> get completedTasks => _completedTasks;

  List<Task> _cancelledTasks = [];
  List<Task> get cancelledTasks => _cancelledTasks;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTasksByStatus(String status) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        _errorMessage = 'Please login to continue';
        notifyListeners();
        return;
      }

      final url = Uri.parse(ApiEndPoints.getTask(status));

      debugPrint("\n\nToken: $token\n\n");
      debugPrint("\n\nUrl: $url\n\n");

      final response = await http.get(
        url,
        headers: {
          'token':  token,
          'Content-Type': 'application/json',
        },
      );

      debugPrint("\n\nResponse: ${response.toString()}\n\n");


      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        debugPrint("\n\nData: ${data.toString()}\n\n");

        final taskList = TaskListResponse.fromJson(data).tasks;

        debugPrint("\n\nTask 01: ${taskList[0].title}\n\n");


        switch (status.toLowerCase()) {
          case 'new':
            _newTasks = taskList;
            break;
          case 'completed':
            _completedTasks = taskList;
            break;
          case 'cancelled':
            _cancelledTasks = taskList;
            break;
          default:
            _allTasks = taskList;
        }
      } else if (response.statusCode == 401) {
        _errorMessage = 'Session expired. Please login again.';
      } else {
        _errorMessage = 'Failed: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Network error';
    }

    _isLoading = false;
    notifyListeners();
  }

  //Future<void> fetchAllTasks() async => await fetchTasksByStatus('all');
}