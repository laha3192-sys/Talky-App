import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:talky_app/constants.dart';

import 'package:talky_app/models/chat_item_model.dart';
import 'package:talky_app/views/widgets/chat_item.dart';

class ChatItemListView extends StatefulWidget {
  const ChatItemListView({super.key});

  @override
  State<ChatItemListView> createState() => _ChatItemListViewState();
}

class _ChatItemListViewState extends State<ChatItemListView> {
  List<ChatItemModel> chatItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (chatItems.isEmpty) {
      return const Center(child: Text("No users found."));
    }

    return ListView.builder(
      itemCount: chatItems.length,
      itemBuilder: (context, index) {
        return ChatItem(chatItemModel: chatItems[index]);
      },
    );
  }

  Future<void> fetchUsers() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) return;

      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .get();

      final List<ChatItemModel> fetchedUsers = [];

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final otherUserId = data['uid'];

        if (otherUserId == currentUser.uid) continue;

        final ids = [currentUser.uid, otherUserId]..sort();
        final chatDocId = ids.join('_');

        // جلب آخر رسالة من مجموعة الرسائل (messages)
        final messagesSnapshot = await FirebaseFirestore.instance
            .collection(kChats)
            .doc(chatDocId)
            .collection(kMessages)
            .orderBy(kTimestamp, descending: true) // افترض أنك عندك حقل date
            .limit(1)
            .get();

        String? lastMessage;
        Timestamp? lastMessageTime;

        if (messagesSnapshot.docs.isNotEmpty) {
          final messageData = messagesSnapshot.docs.first.data();
          final lastMessageSenderId = messageData[kSenderId];

          lastMessage = lastMessageSenderId == currentUser.uid
              ? 'Me: ${messageData[kMessage] ?? ''}'
              : messageData[kMessage] ?? '';

          lastMessageTime = messageData[kTimestamp]; // التصحيح هنا
        }

        fetchedUsers.add(
          ChatItemModel(
            uid: data['uid'] ?? '',
            name: data['displayName'] ?? 'No Name',
            email: data['email'] ?? '',
            image: data['photoURL'] ?? '',
            lastMessage: lastMessage,
            lastMessageTime: lastMessageTime,
          ),
        );
      }

      setState(() {
        chatItems = fetchedUsers;
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching users: $e');
      setState(() {
        isLoading = false;
      });
    }
  }
}
