import 'package:flutter/material.dart';

extension SpacingExtension on num {
  SizedBox get box => SizedBox(height: toDouble(), width: toDouble());
  SizedBox get hBox => SizedBox(height: toDouble());
  SizedBox get wBox => SizedBox(width: toDouble());
}
