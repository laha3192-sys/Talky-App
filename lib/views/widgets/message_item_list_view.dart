import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:talky_app/views/widgets/message_item.dart';

class MessageItemListView extends StatelessWidget {
  final String chatUserId;

  const MessageItemListView({super.key, required this.chatUserId});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // تكوين chatDocId
    List<String> ids = [currentUser.uid, chatUserId];
    ids.sort();
    final chatDocId = ids.join('_');

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .doc(chatDocId)
          .collection('messages')
          .orderBy('timestamp', descending: false)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No messages yet'));
        }

        final messages = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index].data() as Map<String, dynamic>;
            final isMe = message['senderId'] == currentUser.uid;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: MessageItem(message: message['message'] ?? '', isMe: isMe),
            );
          },
        );
      },
    );
  }
}
