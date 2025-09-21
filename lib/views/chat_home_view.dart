import 'package:flutter/material.dart';
import 'package:talky_app/constants.dart';
import 'package:talky_app/views/widgets/chat_home_view_body.dart';
import 'package:talky_app/views/widgets/floating_button.dart';

class ChatHomeView extends StatelessWidget {
  const ChatHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kThemeColor,
      floatingActionButton: const FloatingButton(),
      body: SafeArea(child: const ChatHomeViewBody()),
    );
  }
}
