import 'dart:io';

import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

void showLoader(BuildContext context) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) => const CircularProgressIndicator.adaptive(),
  );
}

Padding loadingWidge() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 250.0),
    child: Center(
      child: SizedBox(
        height: Spacings.spacing20,
        width: Spacings.spacing20,
        child: (Platform.isIOS)
            ? const CircularProgressIndicator.adaptive()
            : const CircularLoadingComponent(),
      ),
    ),
  );
}

class LinearLoadingComponent extends StatelessWidget {
  final double? width;
  final double? value;
  final double? height;
  final Color? color;
  const LinearLoadingComponent(
      {super.key, this.width, this.value, this.height, this.color});

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
        useScaffold: false,
        builder: (context, colors, ref) {
          return SizedBox(
            width: width,
            child: LinearProgressIndicator(
              color: color ?? colors.always444B6E,
              value: value,
              backgroundColor: colors.alwaysE5E4E3.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              minHeight: height ?? 2,
            ),
          );
        });
  }
}

class CircularLoadingComponent extends StatelessWidget {
  final Color? color;
  final double? value;
  const CircularLoadingComponent({super.key, this.color, this.value});
  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
        useScaffold: false,
        builder: (context, colors, ref) {
          return Center(
            child: SizedBox(
              width: Spacings.spacing20,
              height: Spacings.spacing20,
              child: CircularProgressIndicator(
                value: value,
                color: color ?? colors.always444B6E,
                strokeWidth: 2,
              ),
            ),
          );
        });
  }
}

class DialogLoadingComponent {
  static void showLoading() {
    showDialog(
      barrierColor: Colors.transparent,
      context: context_!,
      builder: (context) {
        return ThemeBuilder(
          useScaffold: false,
          builder: (context, colors, ref) {
            return Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
                Center(
                  child: SizedBox(
                    width: Spacings.spacing20,
                    height: Spacings.spacing20,
                    child: CircularProgressIndicator(
                      color: colors.always444B6E,
                      strokeWidth: 2,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static void hideLoading() {
    pop();
  }
}
