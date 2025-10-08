import 'package:flutter/material.dart';
import 'package:chatapp/core/core.dart';

class AppTheme {
  final AppColors colors;
  final ThemeMode mode;

  const AppTheme._({
    required this.colors,
    required this.mode,
  });

  factory AppTheme.light() {
    return AppTheme._(
      mode: ThemeMode.light,
      colors: AppColors(
        alwaysWhite: Colors.white,
        alwaysBlack: const Color(0xff1E1E1E),
        lightWhiteDarkBlack: Colors.white,
        lightBlackDarkWhite: const Color(0xff1E1E1E),
        alwaysE5E4E3: const Color(0xffE5E4E3),
        alwaysB3B1B0: const Color(0xffB3B1B0),
        alwaysF5F8FD: const Color(0xffF5F8FD),
        always444B6E: const Color(0xFF444B6E),
      ),
    );
  }

  factory AppTheme.dark() {
    return AppTheme._(
      mode: ThemeMode.dark,
      colors: AppColors(
        alwaysWhite: Colors.white,
        alwaysBlack: const Color(0xff1E1E1E),
        lightWhiteDarkBlack: const Color(0xff1E1E1E),
        lightBlackDarkWhite: Colors.white,
        alwaysE5E4E3: const Color(0xffE5E4E3),
        alwaysB3B1B0: const Color(0xffB3B1B0),
        alwaysF5F8FD: const Color(0xffF5F8FD),
        always444B6E: const Color(0xff444B6E),
      ),
    );
  }
}
