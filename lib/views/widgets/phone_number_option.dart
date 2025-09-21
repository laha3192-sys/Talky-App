import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';

class PhoneNumberOption extends StatelessWidget {
  const PhoneNumberOption({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Color(0x33000000), // حدود بلون أسود شفاف بنسبة 20%
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x0D000000), // ظل خفيف بلون أسود شفاف بنسبة 5%
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 50),
          child: Center(
            child: Text(
              'Continue with phone number',
              style: Styles.styleMedium16.copyWith(color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
