import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/utils/widgets/custom_button.dart';
import 'package:talky_app/views/chat_home_view.dart';
import 'package:talky_app/views/widgets/already_have_account.dart';
import 'package:talky_app/views/widgets/arrow_back.dart';
import 'package:talky_app/views/widgets/custom_text_field.dart';
import 'package:talky_app/views/widgets/sign_up_option.dart';
import 'package:talky_app/views/widgets/talky_header.dart';

class SignInWithEmailAndPasswordViewBody extends StatefulWidget {
  const SignInWithEmailAndPasswordViewBody({super.key});

  @override
  State<SignInWithEmailAndPasswordViewBody> createState() =>
      _SignInWithEmailAndPasswordViewBodyState();
}

class _SignInWithEmailAndPasswordViewBodyState
    extends State<SignInWithEmailAndPasswordViewBody> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? emailError;
  String? passwordError;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 50),
          ArrowBack(
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 20),
          TalkyHeader(height: 8, width: 8, textStyle: Styles.styleBold40),
          const SizedBox(height: 40),
          Center(
            child: Text('Sign in with Email', style: Styles.styleSemiBold18),
          ),
          const SizedBox(height: 40),
          // ===== Email =====
          CustomTextField(
            hintText: 'Enter your email address',
            controller: _emailController,
            errorText: emailError,
          ),
          const SizedBox(height: 24),
          // ===== Password =====
          CustomTextField(
            hintText: 'Enter your password',
            controller: _passwordController,
            isPassword: true,
            errorText: passwordError,
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 32),
            child: Row(
              children: [
                Text(
                  'Forgot password?',
                  style: Styles.styleMedium14.copyWith(
                    color: Colors.black,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 130),
          // ===== Sign In Button =====
          _isLoading
              ? const CircularProgressIndicator()
              : CustomButton(text: 'Sign in', onTap: validateAndSubmit),

          const SizedBox(height: 30),
          AlreadyHaveAccount(),
          const SizedBox(height: 6),
          SignUpOption(),
        ],
      ),
    );
  }

  void validateAndSubmit() async {
    setState(() {
      emailError = null;
      passwordError = null;
      _isLoading = true;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    bool isValid = true;

    if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email)) {
      emailError = 'Please enter a valid email address';
      isValid = false;
    }

    if (password.isEmpty || password.length < 6) {
      passwordError = 'Password must be at least 6 characters';
      isValid = false;
    }

    if (!isValid) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      final User? user = userCredential.user;

      if (user != null) {
        await _saveUserToFirestore(user);
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ChatHomeView()),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.code} - ${e.message}');
      if (e.code == 'user-not-found') {
        setState(() {
          emailError = 'No user found for that email.';
        });
      } else if (e.code == 'wrong-password') {
        setState(() {
          passwordError = 'Wrong password provided.';
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${e.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Unexpected error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unexpected error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveUserToFirestore(User user) async {
    final usersRef = FirebaseFirestore.instance.collection('users');
    final doc = await usersRef.doc(user.uid).get();

    String displayName = user.displayName ?? '';

    // ✅ لو مفيش اسم، اطلبه من المستخدم
    if (displayName.isEmpty) {
      displayName = await _askForDisplayName(context);
      await user.updateDisplayName(displayName);
    }

    final data = {
      'uid': user.uid,
      'email': user.email ?? '',
      'displayName': displayName,
      'photoURL': user.photoURL ?? '',
      'lastSeen': FieldValue.serverTimestamp(),
      'isOnline': true,
    };

    if (!doc.exists) {
      data['createdAt'] = FieldValue.serverTimestamp();
    }

    await usersRef.doc(user.uid).set(data, SetOptions(merge: true));
  }

  Future<String> _askForDisplayName(BuildContext context) async {
    String name = '';
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final TextEditingController nameController = TextEditingController();
        return AlertDialog(
          title: const Text('Enter Your Name'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(hintText: 'Your name'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                name = nameController.text.trim();
                if (name.isNotEmpty) {
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    return name;
  }
}
