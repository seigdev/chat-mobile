import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

class PageLoadingComponent extends StatelessWidget {
  const PageLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      builder: (context, colors, ref) {
        return loadingWidge();
      },
    );
  }
}
