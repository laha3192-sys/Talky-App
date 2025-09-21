import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:talky_app/constants.dart';

import 'package:talky_app/utils/styles.dart';
import 'package:talky_app/utils/widgets/custom_button.dart';
import 'package:talky_app/views/chat_home_view.dart';
import 'package:talky_app/views/widgets/arrow_back.dart';
import 'package:talky_app/views/widgets/custom_text_field.dart';
import 'package:talky_app/views/widgets/talky_header.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String? emailError;
  String? passwordError;
  String? nameError;

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kThemeColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            ArrowBack(onTap: () => Navigator.pop(context)),
            const SizedBox(height: 20),
            TalkyHeader(height: 8, width: 8, textStyle: Styles.styleBold40),
            const SizedBox(height: 40),
            Center(
              child: Text('Create Account', style: Styles.styleSemiBold18),
            ),
            const SizedBox(height: 40),

            // ===== Name =====
            CustomTextField(
              hintText: 'Enter your name',
              controller: _nameController,
              errorText: nameError,
            ),
            const SizedBox(height: 24),

            // ===== Email =====
            CustomTextField(
              hintText: 'Enter your email',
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

            const SizedBox(height: 50),
            _isLoading
                ? const CircularProgressIndicator()
                : CustomButton(text: 'Sign Up', onTap: validateAndSubmit),
          ],
        ),
      ),
    );
  }

  void validateAndSubmit() async {
    setState(() {
      emailError = null;
      passwordError = null;
      nameError = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final name = _nameController.text.trim();

    bool isValid = true;

    if (name.isEmpty) {
      nameError = 'Name is required';
      isValid = false;
    }

    if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email)) {
      emailError = 'Enter a valid email address';
      isValid = false;
    }

    if (password.length < 6 || password.isEmpty) {
      passwordError = 'Password must be at least 6 characters';
      isValid = false;
    }

    if (!isValid) {
      setState(() {});
      return;
    }

    setState(() => _isLoading = true);

    try {
      // ✅ إنشاء المستخدم
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final user = userCredential.user;

      if (user != null) {
        await user.updateDisplayName(name);
        await _saveUserToFirestore(user, name);

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ChatHomeView()),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        setState(() {
          emailError = 'Email already in use';
        });
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Sign up failed: ${e.message}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unexpected error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveUserToFirestore(User user, String name) async {
    final usersRef = FirebaseFirestore.instance.collection('users');

    final data = {
      'uid': user.uid,
      'email': user.email ?? '',
      'displayName': name,
      'photoURL': '',
      'lastSeen': FieldValue.serverTimestamp(),
      'isOnline': true,
      'createdAt': FieldValue.serverTimestamp(),
    };

    await usersRef.doc(user.uid).set(data, SetOptions(merge: true));
  }
}
