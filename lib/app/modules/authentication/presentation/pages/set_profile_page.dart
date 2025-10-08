// import 'package:chatapp/app/modules/dashboard/presentation/pages/dashboard_page.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SetProfilePage extends HookConsumerWidget {
  const SetProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loading = useState(false);

    return ThemeBuilder(
      appBar: const AppBarComponent(title: 'Set your profile picture'),
      builder: (context, colors, ref) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacings.spacing20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: Spacings.spacing80),
                      _imageprofile(),
                      Spacings.spacing20.hBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CustomButton(
                            text: "Take a picture",
                            onPressed: () {},
                            smallPadding: true,
                            borderColor: colors.alwaysE5E4E3,
                            color: colors.lightWhiteDarkBlack,
                            textColor: colors.alwaysBlack,
                          ),
                          CustomButton(
                            text: "Upload",
                            onPressed: () {},
                            smallPadding: true,
                            borderColor: colors.alwaysE5E4E3,
                            color: colors.lightWhiteDarkBlack,
                            textColor: colors.alwaysBlack,
                          ),
                        ],
                      ),
                      Spacings.spacing40.hBox,
                      CustomButton(
                        text: "Set Profile Picture",
                        onPressed: () {},
                        color: colors.alwaysF5F8FD,
                        textColor: colors.always444B6E,
                      ),
                    ],
                  ),
                ),
                CustomButton(
                  expanded: true,
                  loading: loading.value,
                  text: 'Create Account',
                  // validator: () => confirmPassword.value.isNotEmpty,
                  onPressed: () {
                    // pushTo(const DashboardPage());
                    // log(userRole);
                    // pushToAndClearStack(const DashboardPage());
                    // loading.value = true;
                    // final p = ref.read(loginProvider);
                    // p.login(
                    //   model: LoginModel(
                    //     username: username.value,
                    //     password: password.value,
                    //   ),
                    //   onDone: (state) {
                    //     if (state.error) {
                    //       log(state.message);
                    //       loading.value = false;
                    //       return;
                    //     }
                    //     log(state.message);
                    //     loading.value = false;
                    //     pushToAndClearStack(const PostPage());
                    //   },
                    // );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _imageprofile() {
  return const CircleAvatar(
    backgroundColor: Colors.transparent,
    backgroundImage: AssetImage("assets/images/person.png"),
    radius: 60,
  );
}
