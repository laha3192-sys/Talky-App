import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:talky_app/constants.dart';
import 'package:talky_app/views/widgets/message_item.dart';
import 'package:talky_app/views/widgets/messages_view_header.dart';

class MessagesViewBody extends StatefulWidget {
  final String chatUserId;
  final String chatUserName;
  final String chatUserEmail;
  final String chatUserPhotoURL;

  const MessagesViewBody({
    super.key,
    required this.chatUserId,
    required this.chatUserName,
    required this.chatUserEmail,
    required this.chatUserPhotoURL,
  });

  @override
  State<MessagesViewBody> createState() => _MessagesViewBodyState();
}

class _MessagesViewBodyState extends State<MessagesViewBody> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isSending = false;

  String getChatDocId(String currentUserId, String otherUserId) {
    final ids = [currentUserId, otherUserId]..sort();
    return ids.join('_');
  }

  void sendMessage() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() => _isSending = true);

    final chatDocId = getChatDocId(currentUser.uid, widget.chatUserId);

    final messageData = {
      kMessage: text,
      kSenderId: currentUser.uid,
      kReceiverId: widget.chatUserId,
      kTimestamp: FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance
        .collection(kChats)
        .doc(chatDocId)
        .collection(kMessages)
        .add(messageData);

    // تحديث أو إنشاء الوثيقة بدون participants
    await FirebaseFirestore.instance.collection(kChats).doc(chatDocId).set({
      'lastMessage': text,
      'lastMessageTime': FieldValue.serverTimestamp(),
      'uid_1': currentUser.uid,
      'uid_2': widget.chatUserId,
    }, SetOptions(merge: true));

    _messageController.clear();

    setState(() => _isSending = false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final chatDocId = getChatDocId(currentUser!.uid, widget.chatUserId);
    final messages = FirebaseFirestore.instance
        .collection(kChats)
        .doc(chatDocId)
        .collection(kMessages)
        .orderBy(kTimestamp, descending: true);

    return Column(
      children: [
        const SizedBox(height: 40),
        MessagesViewHeader(
          userName: widget.chatUserName,
          userPhotoURL: widget.chatUserPhotoURL,
        ),
        const SizedBox(height: 10),

        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: messages.snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final messages = snapshot.data?.docs ?? [];

              return ListView.builder(
                reverse: true,
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message =
                      messages[index].data() as Map<String, dynamic>;
                  final isMe = message[kSenderId] == currentUser.uid;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: MessageItem(
                      message: message[kMessage] ?? '',
                      isMe: isMe,
                    ),
                  );
                },
              );
            },
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 8,
            bottom: 24,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  decoration: const InputDecoration(
                    hintText: 'Type your message...',
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              _isSending
                  ? const CircularProgressIndicator()
                  : IconButton(
                      icon: const Icon(Icons.send, color: Colors.blue),
                      onPressed: sendMessage,
                    ),
            ],
          ),
        ),
      ],
    );
  }
}
