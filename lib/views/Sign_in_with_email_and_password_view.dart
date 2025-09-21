import 'package:flutter/material.dart';
import 'package:talky_app/constants.dart';
import 'package:talky_app/views/widgets/sign_in_with_email_and_password_view_body.dart';

class SignInWithEmailAndPasswordView extends StatelessWidget {
  const SignInWithEmailAndPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kThemeColor,
      body: SignInWithEmailAndPasswordViewBody(),
    );
  }
}
