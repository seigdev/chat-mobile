import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final bool expanded;
  final String text;
  final Color? color;
  final BorderRadius? radius;
  final Border? border;
  final VoidCallback onPressed;
  final EdgeInsets? padding;
  final bool Function()? validator;
  final double? width;
  final Color? textColor;
  final bool? smallPadding;
  final Color? borderColor;
  final bool loading;

  const CustomButton({
    super.key,
    this.expanded = false,
    required this.text,
    this.color,
    required this.onPressed,
    this.padding,
    this.validator,
    this.radius,
    this.border,
    this.width,
    this.textColor,
    this.borderColor,
    this.loading = false,
    this.smallPadding = false,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Container(
          width: width ?? (expanded ? double.maxFinite : null),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: border,
          ),
          child: ElevatedButton(
            onPressed:
                (validator == null ? true : validator!()) ? onPressed : null,
            style: ButtonStyle(
              padding: WidgetStateProperty.all(
                smallPadding!
                    ? const EdgeInsets.symmetric(
                        horizontal: Spacings.spacing16,
                        vertical: Spacings.spacing8,
                      )
                    : const EdgeInsets.symmetric(
                        horizontal: Spacings.spacing32,
                        vertical: Spacings.spacing16,
                      ),
              ),
              elevation: WidgetStateProperty.all(0.0),
              backgroundColor: (validator == null ? true : validator!())
                  ? WidgetStateProperty.all(color ?? colors.always444B6E)
                  : WidgetStateProperty.all(
                      (color ?? colors.always444B6E).withOpacity(0.5),
                    ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  side: BorderSide(
                    color: borderColor ?? Colors.transparent,
                  ),
                  borderRadius: radius ?? BorderRadius.circular(20),
                ),
              ),
            ),
            child: loading
                ? CircularLoadingComponent(color: colors.alwaysWhite)
                : Text(
                    text,
                    style: TextStyle(
                      color: textColor ?? colors.lightWhiteDarkBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: TextSizes.size16,
                      letterSpacing: 0.5,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
