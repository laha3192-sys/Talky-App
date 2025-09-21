import 'package:flutter/material.dart';

class MessagesImageHeader extends StatelessWidget {
  const MessagesImageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: ShapeDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/Profile22.png'),
              fit: BoxFit.cover,
            ),
            shape: OvalBorder(),
          ),
        ),
        Transform.translate(
          offset: Offset(-10, 18),
          child: Container(
            width: 12,
            height: 12,
            decoration: ShapeDecoration(
              color: const Color(0xFF2DCA8C),
              shape: OvalBorder(
                side: BorderSide(
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignOutside,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
