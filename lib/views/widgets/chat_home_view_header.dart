import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:talky_app/views/sign_in_view.dart';

class ChatHomeViewHeader extends StatelessWidget {
  const ChatHomeViewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ===== صورة البروفايل =====
        Container(
          width: 50,
          height: 50,
          decoration: ShapeDecoration(
            image: const DecorationImage(
              image: AssetImage('assets/images/Profile22.png'),
              fit: BoxFit.cover,
            ),
            shape: const OvalBorder(),
          ),
        ),

        // ===== نقطة الحالة =====
        Transform.translate(
          offset: const Offset(-10, 18),
          child: Container(
            width: 12,
            height: 12,
            decoration: ShapeDecoration(
              color: const Color(0xFF2DCA8C),
              shape: const OvalBorder(
                side: BorderSide(
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignOutside,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        const Spacer(),

        // ===== زر القائمة =====
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert), // ← أيقونة القائمة
          onSelected: (value) async {
            if (value == 'logout') {
              await FirebaseAuth.instance.signOut();

              // ارجع لصفحة تسجيل الدخول أو الرئيسية
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInView()),
                  (route) => false,
                );
              }
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'logout', child: Text('log out')),
          ],
        ),

        const SizedBox(width: 16),
      ],
    );
  }
}
