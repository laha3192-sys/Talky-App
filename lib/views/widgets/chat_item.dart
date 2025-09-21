import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/views/messages_view.dart';
import 'package:talky_app/models/chat_item_model.dart';

class ChatItem extends StatelessWidget {
  final ChatItemModel chatItemModel;

  const ChatItem({super.key, required this.chatItemModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16, bottom: 6),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MessagesView(
                chatUserId: chatItemModel.uid,
                chatUserName: chatItemModel.name,
                chatUserEmail: chatItemModel.email,
                chatUserPhotoURL: chatItemModel.image ?? '',
              ),
            ),
          );
        },
        child: Card(
          color: Colors.white,
          elevation: 0,
          child: ListTile(
            contentPadding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
            leading:
                chatItemModel.image != null && chatItemModel.image!.isNotEmpty
                ? CircleAvatar(
                    backgroundImage: NetworkImage(chatItemModel.image!),
                    radius: 24,
                  )
                : Image.asset('assets/images/Profile22.png'),
            title: Text(
              chatItemModel.name,
              style: Styles.styleSemiBold16.copyWith(color: Colors.black),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chatItemModel.lastMessage ?? 'no message',
                  style: const TextStyle(
                    color: Color(0xFF58616A),
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (chatItemModel.lastMessageTime != null)
                  Text(
                    DateFormat(
                      'hh:mm a',
                    ).format(chatItemModel.lastMessageTime!.toDate()),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
              ],
            ),

            trailing: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SvgPicture.asset('assets/icons/arrow_right.svg'),
            ),
          ),
        ),
      ),
    );
  }
}
