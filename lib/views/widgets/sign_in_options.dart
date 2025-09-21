import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talky_app/utils/styles.dart';

class SignInOptions extends StatelessWidget {
  const SignInOptions({
    super.key,
    required this.text,
    required this.image,
    this.onTap,
  });

  final String text, image;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF), // أبيض كامل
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
          child: Row(
            children: [
              SvgPicture.asset(image, height: 28),
              SizedBox(width: 44),
              Text(text, style: Styles.styleMedium16),
            ],
          ),
        ),
      ),
    );
  }
}
