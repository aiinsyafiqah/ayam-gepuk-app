import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:flutter/material.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(image: const AssetImage(tWelcomeScreenImage4), height: size.height * 0.2, width: 200,
        ),
        Text(tLoginTitle, style: Theme.of(context).textTheme.headlineLarge,),
        Text(tLoginSubtitle, style: Theme.of(context).textTheme.headlineMedium,),  
      ],
    );
  }
}