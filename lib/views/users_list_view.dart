// // users_list_view.dart
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'chat_view.dart';

// class UsersListView extends StatelessWidget {
//   const UsersListView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final currentUser = FirebaseAuth.instance.currentUser;

//     return Scaffold(
//       appBar: AppBar(title: const Text("المستخدمون")),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance.collection('users').snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final users = snapshot.data!.docs.where((doc) {
//             return doc['uid'] != currentUser?.uid;
//           }).toList();

//           if (users.isEmpty) {
//             return const Center(child: Text('لا يوجد مستخدمون'));
//           }

//           return ListView.builder(
//             itemCount: users.length,
//             itemBuilder: (context, index) {
//               final user = users[index];
//               return ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage(user['photoURL'] ?? ''),
//                 ),
//                 title: Text(user['displayName'] ?? 'بدون اسم'),
//                 subtitle: Text(user['email'] ?? ''),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ChatView(
//                         receiverId: user['uid'],
//                         receiverName: user['displayName'],
//                         receiverPhoto: user['photoURL'],
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
