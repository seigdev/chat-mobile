import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final context_ = navigatorKey.currentContext;

Future<T?> pushTo<T>(Widget page, [PushStyle? pushStyle]) async {
  return await Navigator.push<T>(
      context_!,
      pushStyle == PushStyle.cupertino
          ? CupertinoPageRoute(builder: (context) => page)
          : MaterialPageRoute(builder: (context) => page));
}

Future<T> pushReplacementTo<T>(Widget page, [PushStyle? pushStyle]) async {
  return await Navigator.pushReplacement(
      context_!,
      pushStyle == PushStyle.cupertino
          ? CupertinoPageRoute(builder: (context) => page)
          : MaterialPageRoute(builder: (context) => page));
}

void pushToAndClearStack(Widget page) {
  Navigator.of(context_!).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page), (route) => false);
}

void pop<T>([T? value]) {
  return Navigator.pop<T>(context_!, value);
}

Future<T?> pushNamed<T>(String page, [PushStyle? pushStyle]) {
  return Navigator.pushNamed(context_!, page);
}

Future<T?> pushNamedAndClear<T>(String page, [PushStyle? pushStyle]) {
  return Navigator.pushNamedAndRemoveUntil(context_!, page, (route) => false);
}

enum PushStyle { material, cupertino }
