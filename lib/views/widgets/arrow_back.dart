import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talky_app/utils/styles.dart';

class ArrowBack extends StatelessWidget {
  const ArrowBack({super.key, this.onTap});

  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(4),
            margin: EdgeInsets.symmetric(horizontal: 8),
            width: 34,
            height: 34,
            decoration: ShapeDecoration(
              color: const Color(0xFFE5F1FF),
              shape: OvalBorder(),
            ),
            child: SvgPicture.asset('assets/icons/Back.svg', fit: BoxFit.fill),
          ),
          Text('Back', style: Styles.styleBold16),
        ],
      ),
    );
  }
}
