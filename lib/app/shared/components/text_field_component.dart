import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldComponent extends StatefulWidget {
  final String? hint;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final bool headerLess;
  final TextEditingController? editingController;
  final int lines;
  final int? maxLength;
  final bool readOnly;
  final bool obscureText;
  final bool autofocus;
  final Widget? prefix;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final Widget? suffix;
  final TextInputAction textInputAction;
  final Border? border;
  final Color? backgroundColor;

  final String? prefixText;
  final String? headerText;

  const TextFieldComponent({
    super.key,
    this.hint,
    this.initialValue,
    this.onChanged,
    this.headerText = '',
    this.headerLess = true,
    this.editingController,
    this.lines = 1,
    this.maxLength,
    this.readOnly = false,
    this.autofocus = false,
    this.obscureText = false,
    this.prefix,
    this.keyboardType,
    this.inputFormatters,
    this.focusNode,
    this.suffix,
    this.textInputAction = TextInputAction.done,
    this.border,
    this.backgroundColor,
    this.prefixText,
  });

  @override
  State<TextFieldComponent> createState() => _TextFieldComponentState();
}

class _TextFieldComponentState extends State<TextFieldComponent> {
  @override
  void initState() {
    _node = widget.focusNode ?? FocusNode();
    super.initState();
  }

  FocusNode? _node;

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
        useScaffold: false,
        builder: (context, colors, ref) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).requestFocus(_node);
            },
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: colors.alwaysE5E4E3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      widget.prefix ??
                          const SizedBox(width: Spacings.spacing14),
                      Expanded(
                        child: TextFormField(
                          focusNode: _node,
                          autofocus: widget.autofocus,
                          readOnly: widget.readOnly,
                          onChanged: widget.onChanged,
                          initialValue: widget.initialValue,
                          textInputAction: widget.textInputAction,
                          obscureText: widget.obscureText,
                          keyboardType: widget.keyboardType,
                          cursorColor: colors.always444B6E,
                          controller: widget.editingController,
                          inputFormatters: widget.inputFormatters,
                          maxLength: widget.maxLength,
                          maxLines: widget.obscureText ? 1 : (widget.lines),
                          minLines: widget.obscureText ? 1 : (widget.lines),
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: colors.lightBlackDarkWhite,
                            fontSize: TextSizes.size14,
                          ),
                          decoration: InputDecoration(
                            counter: const SizedBox.shrink(),
                            prefixText: widget.prefixText,
                            prefixStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: colors.alwaysB3B1B0,
                              fontSize: TextSizes.size14,
                            ),
                            border: InputBorder.none,
                            labelStyle: TextStyle(
                              color: colors.alwaysB3B1B0,
                              fontWeight: FontWeight.w400,
                              fontSize: TextSizes.size12,
                            ),
                            label: Text(
                              widget.hint ?? '',
                            ),
                            hintStyle: TextStyle(
                              color: colors.alwaysB3B1B0,
                              fontWeight: FontWeight.w400,
                              fontSize: TextSizes.size12,
                            ),
                          ),
                        ),
                      ),
                      widget.suffix ?? const SizedBox()
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
