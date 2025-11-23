import 'package:ayam_gepuk_food/src/features/authentication/screens/forget_password/forget_password.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/homepage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/intro_page/intro.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_screen.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/menu_page/menu.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/sign_up/signup_screen.dart';
import 'package:ayam_gepuk_food/src/features/authentication/welcome_screen/welcome_screen.dart';
import 'package:ayam_gepuk_food/src/utils/theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Check onboarding status from shared preferences
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool onboardingCompleted = prefs.getBool('onboardingCompleted') ?? false;

  runApp(MyApp(onboardingCompleted: onboardingCompleted));
}

class MyApp extends StatelessWidget {
  final bool onboardingCompleted;

  const MyApp({super.key, required this.onboardingCompleted});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: TAppTheme.lightTheme,
      
      // Start based on onboarding status
      initialRoute: onboardingCompleted ? '/welcomeScreen' : '/onboarding',

      getPages: [
        GetPage(name: '/onboarding', page: () => WelcomeScreen()),
        GetPage(name: '/welcomeScreen', page: () => helloScreen()),
        GetPage(name: '/signin', page: () => LoginScreen()),
        GetPage(name: '/signup', page: () => SignupScreen()),
        GetPage(name: '/homepage', page: () => Homepage()),
        GetPage(name: '/foodmenu', page: () => MenuPage()),
        GetPage(name: '/forgotPassword',page:() => ForgetPasswordScreen())
      ],
    );
  }
}




