import 'package:flutter/material.dart';
import 'package:talky_app/constants.dart';
import 'package:talky_app/views/widgets/sign_in_view_body.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kThemeColor,
      body: SafeArea(child: SignInViewBody()),
    );
  }
}
