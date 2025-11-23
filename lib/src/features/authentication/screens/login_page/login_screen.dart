import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_form_footer.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_form_widget.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_header_widget.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        backgroundColor: tPrimaryColor,
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoginHeaderWidget(size: size), 
                const LoginForm(),
                 Center(
                  child: LoginFormFooter()),        
              ],
             ),
            ),
          ),
        ),
      );
  }
}





