import 'package:flutter/material.dart';
import 'package:chatapp/core/core.dart';

import '../components/modal_component.dart';

Future showCustomModal({required Widget child, double? height}) => showDialog(
      context: context_!,
      builder: (context) => ModalComponent(
        height: height,
        child: child,
      ),
    );

void showCustomBottomSheet(
    {required Widget child, String? title, Widget? action, double? height}) {
  showModalBottomSheet(
    isScrollControlled: true,
    enableDrag: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20.0),
        topRight: Radius.circular(20.0),
      ),
    ),
    context: context_!,
    builder: (context) => BottomSheetComponent(
      title: title ?? "",
      action: action,
      height: height,
      child: child,
    ),
  );
}
