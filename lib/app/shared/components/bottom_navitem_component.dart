import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavItemComponent extends StatelessWidget {
  final IconData? icon;
  final String? text;
  final bool active;
  final void Function()? onTap;
  const BottomNavItemComponent({
    super.key,
    required this.icon,
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return SizedBox(
          height: Spacings.spacing70,
          width: Spacings.spacing70,
          child: GestureDetector(
            onTap: onTap,
            child: Column(
              children: [
                Icon(
                  icon,
                  size: Spacings.spacing24,
                  color: active ? colors.always444B6E : colors.alwaysB3B1B0,
                ),
                BaseText(
                  text ?? "",
                  fontSize: TextSizes.size12,
                  color: active ? colors.always444B6E : colors.alwaysB3B1B0,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class BottomNavItemComponentII extends StatelessWidget {
  final String icon;
  final String? text;
  final bool active;
  final void Function()? onTap;
  const BottomNavItemComponentII({
    super.key,
    required this.icon,
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return SizedBox(
          height: Spacings.spacing70,
          width: Spacings.spacing70,
          child: GestureDetector(
            onTap: onTap,
            child: Column(
              children: [
                Container(
                  height: 26,
                  width: 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active ? colors.always444B6E : colors.alwaysB3B1B0,
                    ),
                  ),
                  child: CircleAvatar(
                    maxRadius: 12,
                    backgroundColor: colors.alwaysB3B1B0,
                    child: icon.isEmpty
                        ? SvgPicture.asset("assets/svgs/user.svg")
                        : Image.network(icon),
                  ),
                ),
                BaseText(
                  text ?? "",
                  fontSize: TextSizes.size12,
                  color: active ? colors.always444B6E : colors.alwaysB3B1B0,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
