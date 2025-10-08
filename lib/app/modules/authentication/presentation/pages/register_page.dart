import 'package:chatapp/app/modules/authentication/presentation/components/default_register_component.dart';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class RegisterPage extends HookConsumerWidget {
  const RegisterPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const DefaultRegisterComponent();
  }
}
