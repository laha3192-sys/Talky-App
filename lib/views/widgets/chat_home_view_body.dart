import 'package:flutter/material.dart';
import 'package:talky_app/views/widgets/chat_home_view_header.dart';
import 'package:talky_app/views/widgets/chat_item_list_view.dart';
import 'package:talky_app/views/widgets/chat_or_call.dart';

class ChatHomeViewBody extends StatelessWidget {
  const ChatHomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        children: [
          SizedBox(height: 20),
          ChatHomeViewHeader(),
          SizedBox(height: 30),
          ChatOrCall(),
          SizedBox(height: 30),

          Expanded(child: ChatItemListView()),
        ],
      ),
    );
  }
}
