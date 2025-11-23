import 'package:ayam_gepuk_food/src/common_widgets/form/form_header_widget.dart';
import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/constants/sizes.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/sign_up/sign_up_form_widget.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/sign_up/signup_footer_widget.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        backgroundColor: tPrimaryColor,
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(defaultSizing),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                FormHeaderWidget(
                  size: size , 
                  image: tWelcomeScreenImage4, 
                  subTitle: tLoginSubtitle, 
                  title: tSignup
                  ),
                  const SignUpFormWidget(),
                  Center(
                    child: SignUpFooterWidget()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



