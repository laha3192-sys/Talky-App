import 'package:flutter/material.dart';
import 'package:talky_app/constants.dart';
import 'package:talky_app/views/widgets/messages_view_body.dart';

class MessagesView extends StatelessWidget {
  final String chatUserId;
  final String chatUserName;
  final String chatUserEmail;
  final String chatUserPhotoURL;

  const MessagesView({
    super.key,
    required this.chatUserId,
    required this.chatUserName,
    required this.chatUserEmail,
    required this.chatUserPhotoURL,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kThemeColor,
      body: MessagesViewBody(
        chatUserId: chatUserId,
        chatUserName: chatUserName,
        chatUserEmail: chatUserEmail,
        chatUserPhotoURL: chatUserPhotoURL,
      ),
    );
  }
}
