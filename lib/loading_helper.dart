import 'package:flutter/material.dart';
import 'package:quiz_application/splash_screen.dart';

Future<void> showLoading(BuildContext context, int seconds) async {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const SplashScreen(),
      fullscreenDialog: true,
    ),
  );
  await Future.delayed(Duration(seconds: 2));
  Navigator.pop(context);
}
