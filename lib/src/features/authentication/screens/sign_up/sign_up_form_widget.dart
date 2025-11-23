import 'package:ayam_gepuk_food/src/constants/sizes.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_screen.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SignUpFormWidget extends StatefulWidget {
  const SignUpFormWidget({super.key});

  @override
  State<SignUpFormWidget> createState() => _SignUpFormWidgetState();
}

class _SignUpFormWidgetState extends State<SignUpFormWidget> {
  
  bool _obscurePassword = true;
  bool _obscureReEnterPassword = true;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _reEnterPasswordController = TextEditingController();

  Future<void> signUp() async {
    if (_passwordController.text.trim() != _reEnterPasswordController.text.trim()) {
      Get.snackbar('Error', 'Passwords do not match',
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      //  Save user data to Firestore 
      User ? user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
      'userName': _usernameController.text.trim(),
      'email': user.email,
    });

      Get.snackbar('Success', 'Account created successfully!',
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green, colorText: Colors.white);

      // Navigate to Login Screen after successful signup
      Get.off(() => const LoginScreen());
    } on FirebaseAuthException catch (e) {
      String message = 'Registration Failed';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'An account already exists for that email.';
      }

      Get.snackbar('Error', message,
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  String? _validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Enter password';
  
  final password = value.trim();
  final hasUppercase = password.contains(RegExp(r'[A-Z]'));
  final hasSpecialCharacter = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  
  if (password.length < 12) return 'Password must be at least 12 characters';
  if (!hasUppercase) return 'Password must contain at least 1 uppercase letter';
  if (!hasSpecialCharacter) return 'Password must contain at least 1 special symbol';

  return null;
}


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: formHeight - 10),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Username
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                label: Text(tUsername),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
                prefixIcon: Icon(Icons.person_outline_rounded, color: tSecondaryButtonColor),
                labelStyle: TextStyle(color: tSecondaryButtonColor),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2.0, color: tSecondaryButtonColor)),
              ),
              validator: (value) => value == null || value.isEmpty ? 'Enter username' : null,
            ),

            const SizedBox(height: formHeight - 10),

            // Email
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                label: Text(tEmail),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
                prefixIcon: Icon(Icons.email_outlined, color: tSecondaryButtonColor),
                labelStyle: TextStyle(color: tSecondaryButtonColor),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2.0, color: tSecondaryButtonColor)),
              ),
              validator: (value) => value == null || value.isEmpty ? 'Enter email' : null,
            ),

            const SizedBox(height: formHeight - 10),

            // Password
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                label: Text(tPassword),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
                prefixIcon: Icon(Icons.fingerprint_outlined, color: tSecondaryButtonColor),
                labelStyle: TextStyle(color: tSecondaryButtonColor),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2.0, color: tSecondaryButtonColor)),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
              validator: (value) => _validatePassword(value),
            ),


            const SizedBox(height: formHeight - 10),

            // Re-enter Password
            TextFormField(
              controller: _reEnterPasswordController,
              obscureText: _obscureReEnterPassword,
              decoration: InputDecoration(
                label: Text(tReenterPassword),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
                prefixIcon: Icon(Icons.lock_outline, color: tSecondaryButtonColor),
                labelStyle: TextStyle(color: tSecondaryButtonColor),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2.0, color: tSecondaryButtonColor)),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureReEnterPassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureReEnterPassword = !_obscureReEnterPassword;
                    });
                  },
                ),
              ),
              validator: (value) => value == null || value.isEmpty ? 'Re-enter password' : null,
            ),


            const SizedBox(height: formHeight - 10),

            // Signup Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    signUp();
                  }
                },
                child: Text(tSignup.toUpperCase()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
