import 'dart:math' as math;

import 'package:chatapp/app/shared/shared.dart';
import 'package:intl/intl.dart';

String getDynamicGreeting(String input) {
  String greeting = "";
  if (DateTime.now().hour >= 0 && DateTime.now().hour < 12) {
    greeting = "Good Morning,";
  } else if (DateTime.now().hour >= 12 && DateTime.now().hour < 18) {
    greeting = "Good Afternoon,";
  } else if (DateTime.now().hour >= 18 && DateTime.now().hour < 24) {
    greeting = "Good Evening,";
  }
  return "$greeting $input";
}

List splitToString(String number) {
  String numberStr = number.toString();

  List<String> digitsStr = numberStr.split('');

  // List<int> digits = digitsStr.map(int.parse).toList();

  return digitsStr;
}

String generateRandomUserId() {
  String characters =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz0123456789';
  int length = 24;

  final random = math.Random();

  final chars = List<String>.generate(
      length, (index) => characters[random.nextInt(characters.length)]);

  return chars.join();
}

String formatAmount(dynamic amount) {
  try {
    if (amount.runtimeType == double || amount.runtimeType == int) {
      return NumberFormat.simpleCurrency(
              locale: 'en_US', decimalDigits: 2, name: 'NGN')
          .format(amount);
    }
  } catch (e) {
    log(e);
    return "Can't Format";
  }
  return amount.toString();
}

int getPrice(String nameKey, List<Map<String, dynamic>> data) {
  for (var item in data) {
    if (item['name'].toString().toLowerCase() == nameKey.toLowerCase()) {
      return item['price'];
    }
  }
  return 0;
}
