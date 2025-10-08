import 'dart:convert';
import 'package:http/http.dart';

class AppException implements Exception {
  late final String message;

  AppException(String? message) {
    this.message = message ?? "Something went wrong";
  }

  factory AppException.fromResponse(Response r) {
    return AppException(json.decode(r.body)['message']);
  }

  factory AppException.fromNetworkSocket() {
    return AppException("message");
  }
}
