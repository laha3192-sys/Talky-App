import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';

class OrText extends StatelessWidget {
  const OrText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 1,
          decoration: BoxDecoration(color: const Color(0xFF58616A)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or',
            textAlign: TextAlign.center,
            style: Styles.styleMedium14.copyWith(color: Color(0xFF58616A)),
          ),
        ),
        Container(
          width: 100,
          height: 1,
          decoration: BoxDecoration(color: const Color(0xFF58616A)),
        ),
      ],
    );
  }
}
