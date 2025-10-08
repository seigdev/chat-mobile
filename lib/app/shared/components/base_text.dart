import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

class BaseText extends StatelessWidget {
  final String text;
  final double? fontSize;
  // FONT WEIGHT, TEXT SIZE,
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final double textHeight;
  final double? letterSpacing;
  final FontStyle? fontStyle;
  const BaseText(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.textHeight = 0,
    this.letterSpacing,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Text(
          text,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: fontSize ?? TextSizes.size14,
            fontFamily: "GeneralSans",
            height: textHeight,
            fontStyle: fontStyle,
            fontWeight: fontWeight ?? FontWeight.w200,
            letterSpacing: letterSpacing,
            color: color ?? colors.lightBlackDarkWhite,
          ),
        );
      },
    );
  }
}
