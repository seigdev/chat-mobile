import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ErrorUIComponent extends StatelessWidget {
  final String error;
  const ErrorUIComponent({
    super.key,
    this.error = defaultError,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: Spacings.spacing100,
          width: Spacings.spacing100,
          child: Lottie.asset('assets/json/error.json'),
        ),
        BaseText(
          error,
          color: const Color(0xFF191919),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        )
      ],
    );
  }
}
