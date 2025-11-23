import 'package:ayam_gepuk_food/src/features/authentication/screens/intro_page/intro_controller.dart';
import 'package:ayam_gepuk_food/src/features/authentication/welcome_screen/welcome_screen.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/get.dart';


class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});

  final controller = Get.put(WelcomeScreenController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            LiquidSwipe(
              pages: [
                buildPage(size, tPage1, tCiliJatuh, tWelcomeScreenImage1, tWelcomeScreenText1, pageNumber1, 150),
                buildPage(size, tPage2, null, tWelcomeScreenImage3, tWelcomeScreenText2, pageNumber2, 150),
                buildPage(size, tPage3, null, tWelcomeScreenImage2, tWelcomeScreenText3, pageNumber3, 150),
              ],
              liquidController: controller.controller,
              onPageChangeCallback: (index) => controller.changePage(index),
              
            ),

            // Smooth Indicator 
            Positioned(
              bottom: 30.0,
              child: Obx(() => AnimatedSmoothIndicator(
                    activeIndex: controller.currentPage.value,
                    count: 3,
                    effect: const WormEffect(
                      activeDotColor: Colors.yellow,
                      dotHeight: 5.0,
                    ),
                  )),
            ),

            // Next Button
              Positioned(
                bottom: 60.0,
                child: OutlinedButton(
                  onPressed: () {
                    int nextPage = controller.controller.currentPage + 1;
                    if (nextPage < 3) {
                      controller.controller.animateToPage(
                        page: nextPage,
                        duration: 300,
                      );
                    } else {
                      Get.off(helloScreen());
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black26), // Border color
                    shape: const CircleBorder(), // Circle shape
                    padding: const EdgeInsets.all(20), // Circle size
                    foregroundColor: Colors.black, // Icon color
                    backgroundColor: Colors.transparent, // Transparent button background
                  ),
                  child: const Icon(Icons.arrow_forward_ios),
                ),
              ),

            // Skip Button 
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: (){
                  Get.off(helloScreen());
                },
                child: const Text("Skip", style: TextStyle(color: Colors.black, fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage(Size size, Color color, String? bgImage, String fgImage,
      String text, String pageNumber, double bottomPadding) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (bgImage != null)
                  Image.asset(
                    bgImage,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                Image.asset(fgImage, width: 500),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: bottomPadding),
            child: Column(
              children: [
                Text(
                  text,
                  style: const TextStyle(fontSize: 20 ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10.0),
                Text(pageNumber, textAlign: TextAlign.center),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


