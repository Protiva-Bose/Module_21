import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  // ---------- GET ----------
  Future<http.Response> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Map<String, String>? headers,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$path').replace(queryParameters: queryParameters);
      final response = await http.get(uri, headers: headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // ---------- POST ----------
  Future<http.Response> post(
      String path, {
        Map<String, dynamic>? data,
        Map<String, String>? headers,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
          ...?headers,
        },
        body: jsonEncode(data),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // ---------- PUT ----------
  Future<http.Response> put(
      String path, {
        Map<String, dynamic>? data,
        Map<String, String>? headers,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await http.put(
        uri,
        headers: {
          "Content-Type": "application/json",
          ...?headers,
        },
        body: jsonEncode(data),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // ---------- PATCH ----------
  Future<http.Response> patch(
      String path, {
        Map<String, dynamic>? data,
        Map<String, String>? headers,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await http.patch(
        uri,
        headers: {
          "Content-Type": "application/json",
          ...?headers,
        },
        body: jsonEncode(data),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // ---------- DELETE ----------
  Future<http.Response> delete(
      String path, {
        Map<String, dynamic>? data,
        Map<String, String>? headers,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await http.delete(
        uri,
        headers: {
          "Content-Type": "application/json",
          ...?headers,
        },
        body: data != null ? jsonEncode(data) : null,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
