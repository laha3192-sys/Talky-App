// // chat_view.dart
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class ChatView extends StatefulWidget {
//   final String receiverId;
//   final String receiverName;
//   final String receiverPhoto;

//   const ChatView({
//     super.key,
//     required this.receiverId,
//     required this.receiverName,
//     required this.receiverPhoto,
//   });

//   @override
//   State<ChatView> createState() => _ChatViewState();
// }

// class _ChatViewState extends State<ChatView> {
//   final TextEditingController _controller = TextEditingController();
//   final currentUser = FirebaseAuth.instance.currentUser;

//   String getChatId() {
//     final ids = [currentUser!.uid, widget.receiverId];
//     ids.sort();
//     return ids.join('_');
//   }

//   void sendMessage() async {
//     final text = _controller.text.trim();
//     if (text.isEmpty) return;

//     final msg = {
//       'senderId': currentUser!.uid,
//       'receiverId': widget.receiverId,
//       'message': text,
//       'timestamp': Timestamp.now(),
//     };

//     await FirebaseFirestore.instance
//         .collection('chats')
//         .doc(getChatId())
//         .collection('messages')
//         .add(msg);

//     _controller.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final chatId = getChatId();

//     return Scaffold(
//       appBar: AppBar(
//         title: Row(
//           children: [
//             CircleAvatar(backgroundImage: NetworkImage(widget.receiverPhoto)),
//             const SizedBox(width: 8),
//             Text(widget.receiverName),
//           ],
//         ),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('chats')
//                   .doc(chatId)
//                   .collection('messages')
//                   .orderBy('timestamp')
//                   .snapshots(),
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//                 final msgs = snapshot.data!.docs;
//                 if (msgs.isEmpty) {
//                   return const Center(child: Text('لا توجد رسائل'));
//                 }
//                 return ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: msgs.length,
//                   itemBuilder: (context, index) {
//                     final msg = msgs[index];
//                     final isMe = msg['senderId'] == currentUser!.uid;
//                     return Align(
//                       alignment: isMe
//                           ? Alignment.centerRight
//                           : Alignment.centerLeft,
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(vertical: 4),
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: isMe ? Colors.blue : Colors.grey[300],
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           msg['message'],
//                           style: TextStyle(
//                             color: isMe ? Colors.white : Colors.black,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       hintText: 'اكتب رسالة...',
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.send),
//                   onPressed: sendMessage,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
