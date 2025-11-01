import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constant/api_endpoints.dart';
import '../services/token_storage.dart';

class Network {
  static final Network _instance = Network._internal();
  factory Network() => _instance;

  final String baseUrl = ApiEndPoints.baseUrl;

  Network._internal();

  /// Common headers builder with token injection
  Future<Map<String, String>> _getHeaders() async {
    final token = await TokenStorage().getToken();
    print('Injected Token: $token');

    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  /// -------- GET --------
  Future<http.Response> get(String endpoint,
      {Map<String, dynamic>? queryParams}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('$baseUrl$endpoint').replace(queryParameters: queryParams);

    print('GET → $uri');
    final response = await http.get(uri, headers: headers);
    _logResponse(response);
    return response;
  }

  /// -------- POST --------
  Future<http.Response> post(String endpoint,
      {Map<String, dynamic>? data}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('$baseUrl$endpoint');

    print('POST → $uri');
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );
    _logResponse(response);
    return response;
  }

  /// -------- PUT --------
  Future<http.Response> put(String endpoint,
      {Map<String, dynamic>? data}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('$baseUrl$endpoint');

    print('PUT → $uri');
    final response = await http.put(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );
    _logResponse(response);
    return response;
  }

  /// -------- PATCH --------
  Future<http.Response> patch(String endpoint,
      {Map<String, dynamic>? data}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('$baseUrl$endpoint');

    print('PATCH → $uri');
    final response = await http.patch(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );
    _logResponse(response);
    return response;
  }

  /// -------- DELETE --------
  Future<http.Response> delete(String endpoint,
      {Map<String, dynamic>? data}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('$baseUrl$endpoint');

    print('DELETE → $uri');
    final response = await http.delete(
      uri,
      headers: headers,
      body: data != null ? jsonEncode(data) : null,
    );
    _logResponse(response);
    return response;
  }

  /// -------- Log response for debugging --------
  void _logResponse(http.Response response) {
    print('Status: ${response.statusCode}');
    print('Response: ${response.body}');
  }
}
