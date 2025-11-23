import 'package:ayam_gepuk_food/src/constants/sizes.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/sign_up/signup_screen.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class LoginFormFooter extends StatelessWidget {
  const LoginFormFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: formHeight - 20,),
              TextButton(
                onPressed: () => Get.to(() => const SignupScreen()), 
                child: Text.rich( 
                  TextSpan(
                  text: tDontHaveAccount,
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: const[
                    TextSpan(
                      text: tSignup,
                      style: TextStyle(color: tSecondaryButtonColor),
                    )
                  ]),
          ),
        ),
      ],
    );
  }
}