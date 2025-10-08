import 'dart:async';
import 'package:chatapp/app/modules/authentication/presentation/pages/login_page.dart';
import 'package:chatapp/app/modules/authentication/presentation/pages/register_page.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:chatapp/app/modules/home/presentation/pages/home_page.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Timer(const Duration(milliseconds: 1500), () {
      final isLoggedIn = CacheStorage.fetchBool("isLoggedIn");

      if (isLoggedIn == null) {
        if (isLoggedIn == false) {
          if (!context.mounted) return;
          pushToAndClearStack(const LoginPage());
        }
        if (!context.mounted) return;
        pushToAndClearStack(const RegisterPage());
      } else if (isLoggedIn) {
        if (!context.mounted) return;
        pushToAndClearStack(const HomePage());
      }
    });

    super.initState();
  }

  Future<String> loadSplashScreenJson() async {
    return await rootBundle.loadString('assets/json/chat_splash.json');
  }

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      builder: (context, colors, ref) {
        return Scaffold(
          backgroundColor: colors.always444B6E,
          body: Center(
            child: SizedBox(
              height: Spacings.spacing150,
              width: Spacings.spacing150,
              child: Lottie.asset('assets/json/chat_splash.json'),
            ),
          ),
        );
      },
    );
  }
}
