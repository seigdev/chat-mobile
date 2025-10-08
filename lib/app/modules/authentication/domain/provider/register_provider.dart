import 'package:chatapp/app/modules/authentication/data/models/register_model.dart';
import 'package:chatapp/app/modules/authentication/domain/service/authentication_service.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final registerProvider = Provider<RegisterProvider>((ref) {
  return RegisterProvider();
});

class RegisterProvider {
  void register(
    RegisterModel model, {
    required ValueChanged<ServiceResponse<void>> onDone,
  }) async {
    final s = await AuthenticationService.register(model);
    onDone(s);
  }
}
