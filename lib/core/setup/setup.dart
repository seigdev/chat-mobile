import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

class Setups {
  static Future<void> run() async {
    WidgetsFlutterBinding.ensureInitialized();

    // EnvironmentPath.set(environment: Environment.dev);
    // await EnvironmentPath.load();

    SecureStorage.init();
    await CacheStorage.init();
  }
}
