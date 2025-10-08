import 'package:chatapp/app.dart';
import 'package:chatapp/core/core.dart';
import 'package:chatapp/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  Setups.run();

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    FocusScope.of(context).unfocus();
    return ToastificationWrapper(
      child: MaterialApp(
        title: 'Chat App',
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        theme: ThemeData(
          useMaterial3: false,
          fontFamily: 'GeneralSans',
        ),
        builder: (_, child) {
          return _UnFocus(
            child: child!,
          );
        },
        home: const App(),
      ),
    );
  }
}

class _UnFocus extends StatelessWidget {
  final Widget child;
  const _UnFocus({required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: child,
    );
  }
}
