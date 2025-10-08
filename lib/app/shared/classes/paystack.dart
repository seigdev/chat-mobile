import 'dart:convert';

import 'package:chatapp/core/core.dart';
import 'package:http/http.dart' as http;

class Paystack {
  static Future<http.Response> initialize({
    required Map<String, dynamic>? body,
  }) async {
    String url = "https://api.paystack.co/transaction/initialize";

    final paystackSecretKey = EnvironmentPath.paystackSecretKey;

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $paystackSecretKey',
        'Content-Type': 'application/json',
      },
      body: json.encode(body),
    );
    return response;
  }
}
