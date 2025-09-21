import 'package:cloud_firestore/cloud_firestore.dart';

class ChatItemModel {
  final String uid;
  final String name;
  final String email;
  final String? image;
  final String date;
  final String? lastMessage;
  final Timestamp? lastMessageTime;
  ChatItemModel({
    required this.uid,
    required this.name,
    required this.email,
    this.image,
    this.lastMessage,
    this.lastMessageTime,
    this.date = '',
    // افتراضي فاضي لو مش موجود
  });

  // // ✅ لتحويل من Firestore document إلى model
  // factory ChatItemModel.fromMap(Map<String, dynamic> data) {
  //   return ChatItemModel(
  //     lastMessage: data['lastMessage'] ?? '',
  //     uid: data['uid'] ?? '',
  //     name: data['displayName'] ?? 'No Name',
  //     email: data['email'] ?? '',
  //     image: data['photoURL'],
  //     date: '', // يمكنك استخدام createdAt أو lastSeen إذا أردت
  //   );
  // }
}
