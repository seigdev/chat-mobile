import 'package:chatapp/app/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:chatapp/core/core.dart';

class ModalComponent extends StatelessWidget {
  final Widget child;
  final double? height;
  const ModalComponent({super.key, required this.child, this.height});

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Dialog(
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          backgroundColor: colors.lightWhiteDarkBlack,
          surfaceTintColor: colors.lightWhiteDarkBlack,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Container(
            height: height ?? 450,
            width: height ?? 450,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            clipBehavior: Clip.hardEdge,
            child: child,
          ),
        );
      },
    );
  }
}

class BottomSheetComponent extends StatelessWidget {
  final Widget child;
  final String title;
  final Widget? action;
  final double? height;
  const BottomSheetComponent({
    super.key,
    required this.child,
    this.title = "",
    this.action,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Container(
          height: height,
          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomBottomSheetTopBar(title: title, action: action),
              Spacings.spacing10.hBox,
              child,
            ],
          ),
        );
      },
    );
  }
}

class CustomBottomSheetTopBar extends StatelessWidget {
  final String title;
  final bool hasLeading;
  final Widget? action;
  const CustomBottomSheetTopBar(
      {super.key, required this.title, this.hasLeading = true, this.action});
  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              hasLeading
                  ? GestureDetector(
                      onTap: () {
                        pop();
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: colors.alwaysF5F8FD,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(Icons.clear, size: 16),
                      ),
                    )
                  : Spacings.spacing50.wBox,
              BaseText(
                title,
                fontSize: TextSizes.size16,
                fontWeight: FontWeight.w500,
              ),
              Spacings.spacing50.wBox,
              action ?? const SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}
