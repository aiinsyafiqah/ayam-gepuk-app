import 'package:flutter/material.dart';

class FormHeaderWidget extends StatelessWidget {
  const FormHeaderWidget({
    super.key,
    required this.size,
    required this.image,
    required this.subTitle,
    required this.title
  });
  final String image, title, subTitle;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(image: AssetImage(image), height: size.height * 0.2, width: 200,
        ),
        Text(title, style: Theme.of(context).textTheme.headlineLarge,),
        Text(subTitle, style: Theme.of(context).textTheme.headlineMedium,),  
      ],
    );
  }
}