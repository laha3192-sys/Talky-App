import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/views/sign_up_view.dart';

class SignUpOption extends StatelessWidget {
  const SignUpOption({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SignUpView()),
        );
      },
      child: Text('Sign up here', style: Styles.styleBold14),
    );
  }
}
