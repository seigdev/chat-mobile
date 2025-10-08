import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment { dev, live }

class EnvironmentPath {
  static late Environment env;

  static void set({required Environment environment}) {
    env = environment;
  }

  static Future<void> load() async {
    if (env == Environment.live) {
      await dotenv.load(fileName: ".env.prod");
      return;
    }
    await dotenv.load(fileName: ".env.dev");
  }

  static final String _prodBaseUrl = dotenv.get("API_BASE_URL");

  static final String _devBaseUrl = dotenv.get("API_BASE_URL");

  static String get baseUrl =>
      env == Environment.live ? _prodBaseUrl : _devBaseUrl;

  static final String paystackSecretKey = dotenv.get("PAYSTACK_SECRET_KEY");

  static final String dojahBaseUrl = dotenv.get("DOJAH_BASE_URL");

  static final String dojahSecretKey = dotenv.get("DOJAH_SECRET_KEY");

  static final String dojahAppId = dotenv.get("DOJAH_APP_ID");
}
