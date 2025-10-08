import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/cupertino.dart';

class EmptyUIComponent extends StatelessWidget {
  final String message;
  const EmptyUIComponent({
    super.key,
    this.message = "not found.",
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon(
            //   CupertinoIcons.cube_box,
            //   size: 70,
            //   color: colors.alwaysB3B1B0,
            // ),
            BaseText(
              "No data can be found",
              color: colors.alwaysB3B1B0,
              fontWeight: FontWeight.w500,
              fontSize: TextSizes.size18,
              textAlign: TextAlign.center,
            ),
            BaseText(
              message,
              color: colors.alwaysB3B1B0,
              fontSize: TextSizes.size16,
              textAlign: TextAlign.center,
            )
          ],
        );
      },
    );
  }
}
