import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EditImageProfile extends StatelessWidget {
  const EditImageProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 190,
          height: 190,
          decoration: ShapeDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/Profile22.png'),
              fit: BoxFit.cover,
            ),
            shape: OvalBorder(),
          ),
        ),
        Transform.translate(
          offset: Offset(-55, 72),
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(12),
              width: 50,
              height: 50,
              decoration: ShapeDecoration(
                color: const Color(0xFF377DFF),
                shape: OvalBorder(),
              ),
              child: SvgPicture.asset('assets/icons/Edit.svg'),
            ),
          ),
        ),
      ],
    );
  }
}
