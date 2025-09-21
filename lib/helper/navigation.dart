import 'package:flutter/material.dart';

import 'package:talky_app/views/sign_in_view.dart';

Future<void> navigateToSignInView(BuildContext context) {
  return Future.delayed(const Duration(seconds: 2), () {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const SignInView(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  });
}
