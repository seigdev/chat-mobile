import 'package:chatapp/app/modules/authentication/data/models/register_model.dart';
import 'package:chatapp/app/modules/authentication/domain/provider/register_provider.dart';
import 'package:chatapp/app/modules/authentication/presentation/pages/login_page.dart';
import 'package:chatapp/app/modules/home/presentation/pages/home_page.dart';

import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DefaultRegisterComponent extends StatefulHookConsumerWidget {
  const DefaultRegisterComponent({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DefaultSignupComponentState();
}

class _DefaultSignupComponentState
    extends ConsumerState<DefaultRegisterComponent> {
  String password = "";

  @override
  Widget build(BuildContext context) {
    final firstname = useState("");

    final lastname = useState("");

    final email = useState("");

    final phone = useState("");

    final referral = useState("");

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
                              "Set up your Profile 🎉",
                              fontSize: TextSizes.size20,
                              fontWeight: FontWeight.w500,
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'First Name',
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                firstname.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'Last Name',
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                lastname.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'Email',
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                email.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'Phone Number',
                              prefixText: '+234 ',
                              keyboardType: TextInputType.number,
                              maxLength: 11,
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                phone.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              hint: 'Referral Code (Optional)',
                              textInputAction: TextInputAction.next,
                              onChanged: (v) {
                                referral.value = v.trim();
                              },
                            ),
                            const SizedBox(height: Spacings.spacing24),
                            TextFieldComponent(
                              obscureText: !showPassword.value,
                              hint: 'Password',
                              onChanged: (v) {
                                password = v.trim();
                                setState(() {});
                              },
                              textInputAction: TextInputAction.done,
                              suffix: GestureDetector(
                                onTap: () =>
                                    showPassword.value = !showPassword.value,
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
                            if (password != "")
                              const SizedBox(height: Spacings.spacing10),
                            BaseText(
                              _passwordState(),
                              color: _passwordStrong()
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                            const SizedBox(height: Spacings.spacing20),
                            Center(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Center(
                                    child: BaseText(
                                      'You have an account? ',
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      pushToAndClearStack(const LoginPage());
                                    },
                                    child: Center(
                                      child: BaseText(
                                        'Continue',
                                        color: colors.always444B6E,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: Spacings.spacing50),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Spacings.spacing10),
                CustomButton(
                  expanded: true,
                  loading: loading.value,
                  text: 'Create Account',
                  validator: () => _passwordStrong(),
                  onPressed: () {
                    loading.value = true;

                    final p = ref.read(registerProvider);

                    p.register(
                      RegisterModel(
                        name: "${firstname.value} ${lastname.value}",
                        phoneNumber: "+234${phone.value}",
                        emailAddress: email.value,
                        password: password,
                      ),
                      onDone: (state) {
                        if (state.error) {
                          CustomToast.showError(state.message);
                          loading.value = false;
                          return;
                        }
                        loading.value = false;

                        CustomToast.showSuccess(state.message);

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

  bool _passwordStrong() {
    return password.isNotEmpty &&
        password.length > 6 &&
        password.containsUppercase &&
        password.containsSpecialCharacter &&
        password.containsDigit;
  }

  String _passwordState() {
    if (password.isEmpty) {
      return ' Password should not be empty';
    } else if (password.isNotEmpty && password.length < 6) {
      return ' Password must be more than 6 characters';
    } else if (!password.containsUppercase) {
      return ' Password must contain at least one upper case';
    } else if (!password.containsSpecialCharacter) {
      return ' Password must contain at least one special character';
    } else if (!password.containsDigit) {
      return ' Password should contain one digit';
    } else {
      return ' Password seems good';
    }
  }
}
