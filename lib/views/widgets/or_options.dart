import 'package:flutter/material.dart';
import 'package:talky_app/views/widgets/already_have_account.dart';
import 'package:talky_app/views/widgets/or_text.dart';
import 'package:talky_app/views/widgets/phone_number_option.dart';
import 'package:talky_app/views/widgets/sign_up_option.dart';

class OrOptions extends StatelessWidget {
  const OrOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OrText(),
        SizedBox(height: 32),
        PhoneNumberOption(),
        SizedBox(height: 55),
        AlreadyHaveAccount(),
        SizedBox(height: 4),
        SignUpOption(),
      ],
    );
  }
}
