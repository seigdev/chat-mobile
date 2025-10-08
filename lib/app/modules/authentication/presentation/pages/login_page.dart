import 'package:chatapp/app/modules/authentication/data/models/login_model.dart';
import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';

import 'package:chatapp/app/modules/authentication/domain/provider/login_provider.dart';
import 'package:chatapp/app/modules/authentication/domain/service/authentication_service.dart';
import 'package:chatapp/app/modules/authentication/presentation/pages/register_page.dart';
import 'package:chatapp/app/modules/home/presentation/pages/home_page.dart';

import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final username = useState("");

    final password = useState("");

    final showPassword = useState(false);

    final loading = useState(false);

    return ThemeBuilder(
      appBar: const AppBarComponent(hasLeading: true),
      builder: (context, colors, ref) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacings.spacing20),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Form(
                        key: const Key(''),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: Spacings.spacing20),
                            const BaseText(
                              "Hello, Welcome Back!",
                              fontSize: TextSizes.size20,
                              fontWeight: FontWeight.w500,
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'Email/Phone Number',
                              autofocus: true,
                              keyboardType: TextInputType.text,
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                username.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                TextFieldComponent(
                                  obscureText: !showPassword.value,
                                  hint: 'Password',
                                  onChanged: (v) {
                                    password.value = v.trim();
                                  },
                                  textInputAction: TextInputAction.done,
                                  suffix: GestureDetector(
                                    onTap: () => showPassword.value =
                                        !showPassword.value,
                                    child: SizedBox(
                                      height: Spacings.spacing40,
                                      width: Spacings.spacing40,
                                      child: Icon(
                                        showPassword.value
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        size: 18,
                                        color: colors.always444B6E,
                                      ),
                                    ),
                                  ),
                                ),
                                Spacings.spacing8.hBox,
                              ],
                            ),
                            const SizedBox(height: Spacings.spacing50),
                            Center(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Center(
                                    child: BaseText(
                                      'You do not have an account? ',
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      pushToAndClearStack(const RegisterPage());
                                    },
                                    child: Center(
                                      child: BaseText(
                                        'Create Account',
                                        color: colors.always444B6E,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Spacings.spacing8),
                CustomButton(
                  expanded: true,
                  loading: loading.value,
                  text: 'Sign In',
                  validator: () => password.value.isNotEmpty,
                  onPressed: () {
                    loading.value = true;
                    final p = ref.read(loginProvider);
                    p.login(
                      model: LoginModel(
                        emailorPhone: username.value,
                        password: password.value,
                      ),
                      onDone: (state) {
                        if (state.error) {
                          CustomToast.showError(state.message);
                          loading.value = false;
                          return;
                        }

                        _updateUser(state.data, ref);

                        CacheStorage.save("isLoggedIn", true);
                        loading.value = false;

                        pushToAndClearStack(const HomePage());
                      },
                    );
                  },
                ),
                const SizedBox(height: Spacings.spacing16),
              ],
            ),
          ),
        );
      },
    );
  }
}

void _updateUser(UserModel? user, WidgetRef ref) async {
  ref.read(userProvider.notifier).state = user;
}
