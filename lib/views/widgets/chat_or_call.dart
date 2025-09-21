import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';

class ChatOrCall extends StatelessWidget {
  const ChatOrCall({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: ShapeDecoration(
          color: Colors.grey.shade200,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 1),
              width: 158,
              height: 40,
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  begin: Alignment(0.50, -0.00),
                  end: Alignment(0.50, 1.00),
                  colors: [Colors.white, Colors.white.withValues(alpha: 0)],
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                shadows: [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'Chat',
                  style: Styles.styleBold16.copyWith(color: Colors.black),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 1),
              width: 158,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'Call',
                  textAlign: TextAlign.center,
                  style: Styles.styleBold16.copyWith(color: Color(0xFFAAB0B7)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
