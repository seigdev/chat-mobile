import 'package:chatapp/app/modules/authentication/data/models/login_model.dart';
import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';
import 'package:chatapp/app/modules/authentication/domain/service/authentication_service.dart';
import 'package:chatapp/core/framework/service_response.dart';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final loginProvider = Provider<LoginProvider>((ref) {
  return LoginProvider();
});

class LoginProvider {
  void login({
    required LoginModel model,
    required ValueChanged<ServiceResponse<UserModel?>> onDone,
  }) async {
    final operation = await AuthenticationService.login(model);
    onDone(operation);
  }
}
