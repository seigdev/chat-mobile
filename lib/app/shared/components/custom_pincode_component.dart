import 'package:flutter/material.dart';

import 'package:pinput/pinput.dart';
import 'package:chatapp/core/core.dart';

class CustomPinCodeField extends StatefulWidget {
  const CustomPinCodeField({
    super.key,
    this.length = 4,
    this.readOnly = false,
    this.onChanged,
    this.onCompleted,
    this.pinController,
    this.mainAxisAlignment,
  });

  final int length;
  final TextEditingController? pinController;
  final MainAxisAlignment? mainAxisAlignment;

  final Function(String)? onChanged;
  final Function(String)? onCompleted;

  final bool readOnly;

  @override
  State<CustomPinCodeField> createState() => _CustomPinCodeFieldState();
}

class _CustomPinCodeFieldState extends State<CustomPinCodeField> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Pinput(
          controller: widget.pinController,
          autofocus: true,
          length: widget.length,
          onChanged: widget.onChanged,
          onCompleted: widget.onCompleted,
          showCursor: true,
          keyboardType: TextInputType.number,
          focusedPinTheme: PinTheme(
            width: 55,
            height: 55,
            textStyle: TextStyle(
              fontSize: 18,
              fontFamily: "General Sans",
              color: colors.lightBlackDarkWhite,
              fontWeight: FontWeight.w600,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: colors.always444B6E),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          defaultPinTheme: PinTheme(
            width: 55,
            height: 55,
            textStyle: TextStyle(
              fontSize: 18,
              fontFamily: "General Sans",
              color: colors.lightBlackDarkWhite,
              fontWeight: FontWeight.w600,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: colors.alwaysE5E4E3),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    );
  }
}
