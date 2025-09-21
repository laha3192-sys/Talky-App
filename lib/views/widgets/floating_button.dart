import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(shape: BoxShape.circle),
      child: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xff377DFF),
        shape: CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SvgPicture.asset('assets/icons/chat.svg'),
        ),
      ),
    );
  }
}
