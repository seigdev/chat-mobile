import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppBarComponent extends StatelessWidget implements PreferredSizeWidget {
  const AppBarComponent({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.changeColor,
    this.onLeadingTapped,
    this.hasLeading = false,
  });

  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onLeadingTapped;
  final bool hasLeading;
  final bool? changeColor;

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return AppBar(
          backgroundColor: changeColor ?? false
              ? colors.always444B6E
              : colors.lightWhiteDarkBlack,
          centerTitle: true,
          elevation: 0,
          leading: hasLeading
              ? leading
              : CustomBackButton(
                  color: changeColor ?? false ? colors.alwaysWhite : null),
          actions: [
            Padding(
              padding: const EdgeInsets.only(
                right: Spacings.spacing20,
              ),
              child: Row(
                children: [
                  ...?actions,
                ],
              ),
            ),
          ],
          title: title != null
              ? BaseText(
                  title ?? '',
                  color: changeColor ?? false ? colors.alwaysWhite : null,
                  fontWeight: FontWeight.w500,
                  fontSize: TextSizes.size16,
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(Spacings.spacing40);
}

class CustomBackButton extends StatelessWidget {
  final Color? color;
  final bool useClose;
  const CustomBackButton({super.key, this.color, this.useClose = false});

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return SafeArea(
          child: GestureDetector(
            onTap: () => pop(),
            child: Padding(
              padding: const EdgeInsets.all(Spacings.spacing8),
              child: Icon(
                useClose ? Icons.close : Icons.arrow_back,
                color: color ?? colors.lightBlackDarkWhite,
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomSliverAppBar extends HookConsumerWidget {
  final bool useWidget;
  final String title;
  const CustomSliverAppBar(
      {super.key, this.title = "", this.useWidget = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ThemeBuilder(
      useScaffold: false,
      builder: (context, colors, ref) {
        return SliverAppBar(
          floating: false,
          pinned: true,
          elevation: 0,
          backgroundColor: colors.lightWhiteDarkBlack,
          title: BaseText(
            title,
            fontWeight: FontWeight.w500,
            fontSize: TextSizes.size16,
          ),
          flexibleSpace: useWidget
              ? Container(
                  height: 250.0,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: colors.always444B6E,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                        "assets/svgs/appbar-bg.svg",
                        fit: BoxFit.cover,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor:
                                colors.alwaysB3B1B0.withOpacity(0.1),
                            backgroundImage:
                                const AssetImage("assets/images/person.png"),
                          ),
                          Spacings.spacing10.hBox,
                          BaseText(
                            _getDynamicGreeting(),
                            color: colors.alwaysWhite,
                          ),
                          BaseText(
                            title,
                            color: colors.alwaysWhite,
                            fontSize: TextSizes.size18,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              : null,
        );
      },
    );
  }
}

String _getDynamicGreeting() {
  String greeting = "";
  if (DateTime.now().hour >= 0 && DateTime.now().hour < 12) {
    greeting = "Good Morning,";
  } else if (DateTime.now().hour >= 12 && DateTime.now().hour < 18) {
    greeting = "Good Afternoon,";
  } else if (DateTime.now().hour >= 18 && DateTime.now().hour < 24) {
    greeting = "Good Evening,";
  }
  return greeting;
}
