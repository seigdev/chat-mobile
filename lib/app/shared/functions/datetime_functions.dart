import 'package:chatapp/core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:chatapp/app/shared/shared.dart';

String get24HoursLater(DateTime dateTime) {
  DateTime laterTime = dateTime.add(const Duration(hours: 24));
  return laterTime.formatTime();
}

void pickDate(
    {required void Function(DateTime) onDateTimeChanged,
    required void Function() onButtonPressed,
    required AppColors colors}) {
  showCustomBottomSheet(
    action: GestureDetector(
      onTap: onButtonPressed,
      child: BaseText(
        "Confirm",
        fontWeight: FontWeight.w500,
        color: colors.always444B6E,
      ),
    ),
    child: SizedBox(
      height: 150,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.date,
        onDateTimeChanged: onDateTimeChanged,
      ),
    ),
  );
}

void pickTime(
    {required void Function(DateTime) onDateTimeChanged,
    required void Function() onButtonPressed,
    required AppColors colors}) {
  showCustomBottomSheet(
    action: GestureDetector(
      onTap: onButtonPressed,
      child: BaseText(
        "Confirm",
        fontWeight: FontWeight.w500,
        color: colors.always444B6E,
      ),
    ),
    child: SizedBox(
      height: 150,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.time,
        onDateTimeChanged: onDateTimeChanged,
      ),
    ),
  );
}

bool isTokenExpired(DateTime expiration) {
  return DateTime.now().isAfter(expiration);
}

bool tokenNotExpired(DateTime expiration) {
  return DateTime.now().isBefore(expiration);
}
