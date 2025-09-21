import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Already have an account?',
      style: Styles.styleMedium14.copyWith(color: const Color(0xFF243443)),
    );
  }
}
