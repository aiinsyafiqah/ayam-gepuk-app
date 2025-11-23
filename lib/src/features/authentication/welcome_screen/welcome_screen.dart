import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_screen.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/sign_up/signup_screen.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class helloScreen extends StatelessWidget {
  const helloScreen({super.key});

  @override
  Widget build(BuildContext context) {
      var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: tPrimaryColor,
      body: Container(
        padding: EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image(image: AssetImage(tWelcomeScreenImage4), width: 250, height: height * 0.5,),
            Column(
              children: [
                Text(tWelcomeScreenText4, style: Theme.of(context).textTheme.headlineLarge, textAlign: TextAlign.center,),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.to(() => const LoginScreen()),
                   child: Text("Login".toUpperCase()),
                   ),
                ),

                //space between button
                SizedBox(
                  width: 10.0,
                ),

                 Expanded(
                   child: ElevatedButton(
                    onPressed: () => Get.to(() => const SignupScreen()),
                    child: Text("Signup".toUpperCase())
                    ),
                 ),
              ],
            )
          ],
        ),
      ),
    );
  }
}