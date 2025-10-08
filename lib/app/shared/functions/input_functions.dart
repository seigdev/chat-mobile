import 'dart:math';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

bool validateMatricNumber(String matricNumber) {
  if (matricNumber.length < 7) {
    return false;
  }
  return true;
}

bool validatePassword(String password) {
  final RegExp specialCharPattern = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
  final RegExp digitPattern = RegExp(r'\d');
  final RegExp uppercasePattern = RegExp(r'[A-Z]');
  final RegExp lowercasePattern = RegExp(r'[a-z]');

  // Check if the password meets the criteria
  if (password.length < 8) {
    return false;
  }
  if (!specialCharPattern.hasMatch(password)) {
    return false;
  }
  if (!digitPattern.hasMatch(password)) {
    return false;
  }
  if (!uppercasePattern.hasMatch(password)) {
    return false;
  }
  if (!lowercasePattern.hasMatch(password)) {
    return false;
  }
  return true;
}

List<Map<String, dynamic>> searchLocations(
    List<Map<String, dynamic>> data, String keyword) {
  return data.where((location) {
    return location.values.any((value) =>
        value.toString().toLowerCase().contains(keyword.toLowerCase()));
  }).toList();
}

Color genenrateColor() {
  final random = Random();
  final red = random.nextInt(256); // 0-255
  final green = random.nextInt(50);
  final blue = random.nextInt(256);
  return Color.fromRGBO(red, green, blue, 1.0); // 1.0 for full opacity
}

class AmountInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String cleanedText =
        newValue.text.replaceAll(RegExp(r'[^0-9.]'), ''); // Allow decimal point
    if (cleanedText.isEmpty || cleanedText == '.') {
      return TextEditingValue(
        text: cleanedText,
        selection: TextSelection.collapsed(offset: cleanedText.length),
      );
    }
    // Split the text before and after the decimal point
    List<String> parts = cleanedText.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    // Format the integer part
    String formattedValue = _formatText(integerPart) + decimalPart;

    final int selectionIndex =
        newValue.selection.end + (formattedValue.length - cleanedText.length);
    final int clampedSelectionIndex =
        selectionIndex.clamp(0, formattedValue.length);

    return TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: clampedSelectionIndex),
    );
  }

  String _formatText(String text) {
    final formatter = NumberFormat.decimalPattern();
    int value = int.tryParse(text) ?? 0;
    return formatter.format(value);
  }
}
