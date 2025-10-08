import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ThemeBuilder extends HookConsumerWidget {
  final Widget Function(
    BuildContext context,
    AppColors colors,
    WidgetRef ref,
  ) builder;
  final bool isSplash;
  final bool useScaffold;
  final Widget? child;
  final Widget? bottomSheet;
  final PreferredSizeWidget? appBar;
  const ThemeBuilder({
    super.key,
    this.useScaffold = true,
    this.isSplash = false,
    required this.builder,
    this.child,
    this.bottomSheet,
    this.appBar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    AppTheme appTheme = ref.watch(appThemeProvider);

    AppColors appColors = appTheme.colors;

    Widget child = builder(context, appColors, ref);

    return useScaffold
        ? Scaffold(
            backgroundColor: isSplash
                ? appColors.always444B6E
                : appColors.lightWhiteDarkBlack,
            body: child,
            appBar: appBar,
            bottomSheet: bottomSheet,
            resizeToAvoidBottomInset: true,
          )
        : child;
  }
}
