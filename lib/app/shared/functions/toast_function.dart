import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';

import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class CustomToast {
  static showSuccess(String message) {
    toastification.show(
      context: context_!,
      type: ToastificationType.success,
      style: ToastificationStyle.flat,
      autoCloseDuration: const Duration(seconds: 3),
      title: const BaseText("Success", fontWeight: FontWeight.w500),
      description: BaseText(message),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 1500),
      showIcon: true,
      showProgressBar: false,
      primaryColor: Colors.green,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 35, vertical: 20),
      borderRadius: BorderRadius.circular(12),
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => log('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            log('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            log('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => log('Toast ${toastItem.id} dismissed'),
      ),
    );
  }

  static showError(String message) {
    toastification.show(
      context: context_!,
      type: ToastificationType.error,
      style: ToastificationStyle.flat,
      autoCloseDuration: const Duration(seconds: 3),
      title: const BaseText("Error", fontWeight: FontWeight.w500),
      description: BaseText(message),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 1500),
      showIcon: true,
      showProgressBar: false,
      primaryColor: Colors.red,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 35, vertical: 20),
      borderRadius: BorderRadius.circular(12),
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => log('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            log('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            log('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) => log('Toast ${toastItem.id} dismissed'),
      ),
    );
  }
}
