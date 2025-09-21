import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/views/widgets/arrow_back.dart';

class MessagesViewHeader extends StatelessWidget {
  const MessagesViewHeader({
    super.key,
    required this.userName,
    required this.userPhotoURL,
  });

  final String userName;
  final String userPhotoURL;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ArrowBack(
            onTap: () {
              Navigator.pop(context);
            },
          ),
          Expanded(
            child: Text(
              userName,
              style: Styles.styleBold16.copyWith(color: Colors.black),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // عرض صورة المستخدم بدل الرسمة الافتراضية
          CircleAvatar(
            radius: 20,
            backgroundImage: userPhotoURL.isNotEmpty
                ? NetworkImage(userPhotoURL)
                : AssetImage('assets/images/Profile22.png') as ImageProvider,
          ),
        ],
      ),
    );
  }
}
