import 'package:flutter/material.dart';

class TalkyHeader extends StatelessWidget {
  const TalkyHeader({
    super.key,
    required this.height,
    required this.width,
    required this.textStyle,
  });
  final double height, width;
  final TextStyle textStyle;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Talky", style: textStyle),
        SizedBox(width: 4),
        Transform.translate(
          offset: Offset(0, 14),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Color(0xff377DFF),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
