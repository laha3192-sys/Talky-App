import 'package:flutter/material.dart';
import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/views/Sign_in_with_email_and_password_view.dart';
import 'package:talky_app/views/widgets/or_options.dart';
import 'package:talky_app/views/widgets/sign_in_options.dart';
import 'package:talky_app/views/widgets/talky_header.dart';

class SignInViewBody extends StatefulWidget {
  const SignInViewBody({super.key});

  @override
  State<SignInViewBody> createState() => _SignInViewBodyState();
}

class _SignInViewBodyState extends State<SignInViewBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 70),
            TalkyHeader(height: 12, width: 12, textStyle: Styles.styleBold60),
            const SizedBox(height: 50),

            SignInOptions(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignInWithEmailAndPasswordView(),
                  ),
                );
              },
              text: 'Sign in with Email',
              image: 'assets/icons/iconGoogle.svg',
            ),

            const SizedBox(height: 24),

            // ✅ Facebook Sign-In
            SignInOptions(
              text: 'Sign in with Facebook',
              image: 'assets/icons/Facebook.svg',
            ),

            const SizedBox(height: 24),

            SignInOptions(
              text: 'Sign in with Apple',
              image: 'assets/icons/apple.svg',
            ),

            const SizedBox(height: 32),
            const OrOptions(),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:talky_app/utils/styles.dart';
// import 'package:talky_app/views/chat_home_view.dart';
// import 'package:talky_app/views/widgets/or_options.dart';
// import 'package:talky_app/views/widgets/sign_in_options.dart';
// import 'package:talky_app/views/widgets/talky_header.dart';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class SignInViewBody extends StatelessWidget {
//   const SignInViewBody({super.key});

//   // ✅ Google Sign-In - يعمل مع إصدار 7.x
//   Future<void> _handleGoogleSignIn(BuildContext context) async {
//     try {
//       print('🔍 بدء تسجيل الدخول بـ Google...');

//       // تهيئة GoogleSignIn
//       final GoogleSignIn googleSignIn = GoogleSignIn(
//         scopes: ['email', 'profile'],
//       );

//       // تسجيل الخروج من أي جلسة سابقة
//       await googleSignIn.signOut();

//       // بدء عملية تسجيل الدخول
//       final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

//       if (googleUser == null) {
//         print('❌ المستخدم ألغى العملية');
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('تم إلغاء تسجيل الدخول')));
//         return;
//       }

//       print('✅ تم الحصول على googleUser: ${googleUser.email}');

//       // الحصول على authentication tokens
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;
//       print('✅ تم الحصول على googleAuth');

//       // طباعة الـ tokens للتأكد
//       print('- idToken: ${googleAuth.idToken != null ? "موجود" : "غير موجود"}');

//       // التأكد من وجود idToken
//       if (googleAuth.idToken == null) {
//         throw Exception('لم يتم الحصول على ID Token');
//       }

//       // إنشاء Firebase credential
//       final AuthCredential credential = GoogleAuthProvider.credential(
//         idToken: googleAuth.idToken,
//         accessToken: googleAuth.accessToken, // قد يكون null لكن مش مشكلة
//       );

//       print('✅ تم إنشاء Firebase credential');

//       // تسجيل الدخول في Firebase
//       final UserCredential userCredential = await FirebaseAuth.instance
//           .signInWithCredential(credential);

//       print('✅ Firebase sign-in successful: ${userCredential.user?.email}');

//       // حفظ البيانات في Firestore
//       await _saveUserToFirestore(userCredential.user);

//       // الانتقال لصفحة البروفايل
//       if (context.mounted) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const ChatHomeView()),
//         );
//       }
//     } catch (e) {
//       print("❌ Google Sign-In Error: $e");
//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('خطأ في تسجيل الدخول: ${e.toString()}'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }

//   // ✅ Facebook Sign-In - محدث للإصدار 7.x
//   Future<void> _handleFacebookSignIn(BuildContext context) async {
//     try {
//       print('🔍 بدء تسجيل الدخول بـ Facebook...');

//       // تسجيل الدخول بـ Facebook
//       final LoginResult result = await FacebookAuth.instance.login(
//         permissions: ['email', 'public_profile'],
//       );

//       // التحقق من نجاح العملية
//       if (result.status != LoginStatus.success) {
//         print('❌ Facebook login failed: ${result.status}');
//         if (result.message != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('خطأ فيسبوك: ${result.message}'),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//         return;
//       }

//       // التأكد من وجود access token
//       if (result.accessToken == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('فشل في الحصول على Access Token'),
//             backgroundColor: Colors.red,
//           ),
//         );
//         return;
//       }

//       print('✅ تم الحصول على Facebook access token');

//       // إنشاء Firebase credential
//       final AuthCredential credential = FacebookAuthProvider.credential(
//         result.accessToken!.tokenString,
//       );

//       // تسجيل الدخول في Firebase
//       final UserCredential userCredential = await FirebaseAuth.instance
//           .signInWithCredential(credential);

//       print(
//         '✅ Facebook Firebase sign-in successful: ${userCredential.user?.email}',
//       );

//       // حفظ البيانات في Firestore
//       await _saveUserToFirestore(userCredential.user);

//       // الانتقال لصفحة البروفايل
//       if (context.mounted) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const ChatHomeView()),
//         );
//       }
//     } catch (e) {
//       print("❌ Facebook Sign-In Error: $e");
//       if (context.mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('خطأ فيسبوك: ${e.toString()}'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }

//   // ✅ حفظ بيانات المستخدم في Firestore
//   Future<void> _saveUserToFirestore(User? user) async {
//     if (user == null) {
//       print('❌ User is null, cannot save to Firestore');
//       return;
//     }

//     try {
//       print('🔍 حفظ المستخدم في Firestore...');

//       final CollectionReference usersRef = FirebaseFirestore.instance
//           .collection('users');

//       final Map<String, dynamic> userData = {
//         'uid': user.uid,
//         'email': user.email ?? '',
//         'displayName': user.displayName ?? 'مستخدم جديد',
//         'photoURL': user.photoURL ?? '',
//         'lastSeen': FieldValue.serverTimestamp(),
//         'isOnline': true,
//       };

//       // التحقق من وجود المستخدم
//       final DocumentSnapshot userDoc = await usersRef.doc(user.uid).get();

//       if (!userDoc.exists) {
//         // مستخدم جديد - إضافة createdAt
//         userData['createdAt'] = FieldValue.serverTimestamp();
//         print('✅ مستخدم جديد - سيتم إنشاء ملف شخصي');
//       } else {
//         print('✅ مستخدم موجود - سيتم تحديث البيانات');
//       }

//       await usersRef.doc(user.uid).set(userData, SetOptions(merge: true));
//       print('✅ User saved to Firestore successfully');
//     } catch (e) {
//       print('❌ Error saving user to Firestore: $e');
//       // لا نوقف العملية هنا، المستخدم يمكن أن يدخل حتى لو فشل حفظ Firestore
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         children: [
//           const SizedBox(height: 70),
//           TalkyHeader(height: 12, width: 12, textStyle: Styles.styleBold60),
//           const SizedBox(height: 50),

//           // ✅ Google Sign-In
//           SignInOptions(
//             onTap: () => _handleGoogleSignIn(context),
//             text: 'Sign in with Google',
//             image: 'assets/icons/iconGoogle.svg',
//           ),

//           const SizedBox(height: 24),

//           // ✅ Facebook Sign-In
//           SignInOptions(
//             onTap: () => _handleFacebookSignIn(context),
//             text: 'Sign in with Facebook',
//             image: 'assets/icons/Facebook.svg',
//           ),

//           const SizedBox(height: 24),

//           // ⏳ Apple Sign-In - قريباً
//           SignInOptions(
//             onTap: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text('Apple Sign-In قريباً!'),
//                   backgroundColor: Colors.orange,
//                 ),
//               );
//             },
//             text: 'Sign in with Apple',
//             image: 'assets/icons/apple.svg',
//           ),

//           const SizedBox(height: 32),
//           const OrOptions(),
//         ],
//       ),
//     );
//   }
// }
