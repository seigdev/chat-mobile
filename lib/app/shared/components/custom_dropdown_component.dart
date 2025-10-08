import 'package:flutter/cupertino.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';

class CustomDropDownComponent extends StatefulWidget {
  final List<dynamic> items;
  final String? mapKey;
  final String hintText;
  final bool headerLess;
  final double width;
  final bool filled;
  final void Function(dynamic)? onChanged;
  final String? prefixText;
  final String? headerText;

  const CustomDropDownComponent({
    super.key,
    required this.items,
    required this.hintText,
    this.mapKey,
    this.onChanged,
    this.width = Spacings.spacing150,
    this.filled = true,
    this.headerLess = true,
    this.prefixText,
    this.headerText,
  });

  @override
  State<CustomDropDownComponent> createState() =>
      _CustomDropDownComponentState();
}

class _CustomDropDownComponentState extends State<CustomDropDownComponent> {
  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            !widget.headerLess
                ? Text(
                    widget.headerText!,
                    style: TextStyle(
                      color: colors.lightBlackDarkWhite,
                      fontWeight: FontWeight.w500,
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
              child: DropdownButtonFormField2<String>(
                isExpanded: true,
                autofocus: true,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: colors.lightBlackDarkWhite,
                  fontSize: TextSizes.size14,
                ),
                decoration: InputDecoration(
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
                  // label: Text(
                  //   widget.hintText,
                  // ),
                  hintStyle: TextStyle(
                    color: colors.alwaysB3B1B0,
                    fontWeight: FontWeight.w400,
                    fontSize: TextSizes.size12,
                  ),
                ),
                hint: BaseText(
                  widget.hintText,
                  color: colors.alwaysB3B1B0,
                  fontSize: TextSizes.size14,
                ),
                items: widget.items
                    .map((item) => DropdownMenuItem<String>(
                          value: item[widget.mapKey ?? "name"].toString(),
                          child: BaseText(
                            item[widget.mapKey ?? "name"].toString(),
                            color: colors.lightBlackDarkWhite,
                            fontSize: TextSizes.size14,
                          ),
                        ))
                    .toList(),
                validator: (value) {
                  if (value == null) {
                    return 'please select an item.';
                  }
                  return null;
                },
                onChanged: widget.onChanged,
                iconStyleData: IconStyleData(
                  icon: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Icon(
                      CupertinoIcons.chevron_down,
                      color: colors.lightBlackDarkWhite,
                      size: 16,
                    ),
                  ),
                ),
                dropdownStyleData: DropdownStyleData(
                  elevation: 0,
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    color: colors.lightWhiteDarkBlack,
                    border: Border.all(color: colors.alwaysE5E4E3),
                    borderRadius: BorderRadius.circular(Spacings.spacing10),
                  ),
                ),
                menuItemStyleData: const MenuItemStyleData(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
