import 'dart:convert';

import 'package:chatapp/core/core.dart';
import 'package:http/http.dart' as http;

class HTTP {
  static final String baseUrl = EnvironmentPath.baseUrl;

  static final String dojahBaseUrl = EnvironmentPath.dojahBaseUrl;

  static final String dojahAppId = EnvironmentPath.dojahAppId;

  static final String dojahSecretKey = EnvironmentPath.dojahSecretKey;

  static final Map<String, String> _headers = Map<String, String>.from(
    {
      'Content-type': 'application/json',
      'Accept': 'application/json',
    },
  );

  static List<String> headerLog = [];

  static addHeader({required String key, required String value}) {
    _headers[key] = value;
    headerLog.add("$key: $value");
  }

  static removeHeader({required String key}) {
    _headers.remove(key);
    headerLog.removeWhere((entry) => entry.startsWith('$key:'));
  }

  static Future<http.Response> post(
    String endpoint, {
    required Map<String, dynamic>? body,
  }) async {
    String url = "$baseUrl/$endpoint";
    final response = await http.post(
      Uri.parse(url),
      headers: _headers,
      body: json.encode(body),
    );
    return response;
  }

  static Future<http.Response> dojah(String endpoint) async {
    String url = "$dojahBaseUrl/$endpoint";
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'AppId': dojahAppId,
        'Authorization': dojahSecretKey,
      },
    );
    return response;
  }

  static Future<http.Response> get(String endpoint) async {
    String url = "$baseUrl/$endpoint";
    final response = await http.get(
      Uri.parse(url),
      headers: _headers,
    );
    return response;
  }

  static Future<http.Response> put(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    String url = "$baseUrl/$endpoint";
    final response = await http.patch(
      Uri.parse(url),
      headers: _headers,
      body: json.encode(body),
    );
    return response;
  }

  static Future<http.Response> delete(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    String url = "$baseUrl/$endpoint";
    final response = await http.delete(
      Uri.parse(url),
      headers: _headers,
      body: json.encode(body),
    );
    return response;
  }
}

class ApiResponse<T> {
  final String message;
  final int status;
  final T? data;

  const ApiResponse({
    required this.data,
    required this.message,
    required this.status,
  });
}
