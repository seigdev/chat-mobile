import 'package:flutter/cupertino.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

class CustomDateTimeComponent extends StatefulWidget {
  final String value;
  final String? headerText;
  final String hintText;
  final bool headerLess;
  final Widget? prefix;
  final void Function()? onPressed;

  const CustomDateTimeComponent({
    super.key,
    this.headerLess = true,
    this.headerText = '',
    this.hintText = '',
    required this.value,
    this.prefix,
    this.onPressed,
  });

  @override
  State<CustomDateTimeComponent> createState() =>
      _CustomDateTimeComponentState();
}

class _CustomDateTimeComponentState extends State<CustomDateTimeComponent> {
  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return GestureDetector(
          onTap: widget.onPressed,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              !widget.headerLess
                  ? Text(
                      widget.headerText!,
                      style: TextStyle(
                        color: colors.lightBlackDarkWhite,
                        fontWeight: FontWeight.w400,
                        fontSize: TextSizes.size12,
                      ),
                    )
                  : const SizedBox.shrink(),
              const SizedBox(height: Spacings.spacing6),
              Container(
                height: 55,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border.all(color: colors.alwaysE5E4E3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    widget.prefix ?? const SizedBox(width: Spacings.spacing14),
                    BaseText(
                      widget.value.isEmpty ? widget.hintText : widget.value,
                      color: widget.value.isEmpty
                          ? colors.alwaysB3B1B0
                          : colors.alwaysBlack,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
