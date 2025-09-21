import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';

class MessageItem extends StatelessWidget {
  final String message;
  final bool isMe;

  const MessageItem({super.key, required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: isMe
            ? const EdgeInsets.only(right: 80, left: 16)
            : const EdgeInsets.only(left: 80, right: 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF377DFF) : Colors.grey.shade300,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: isMe ? Radius.zero : const Radius.circular(12),
            bottomRight: isMe ? Radius.circular(12) : Radius.zero,
          ),
        ),
        child: Text(
          message,
          style: Styles.styleMedium16.copyWith(
            color: isMe ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
