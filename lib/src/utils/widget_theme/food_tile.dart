import 'package:ayam_gepuk_food/src/models/food.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class FoodTile extends StatelessWidget {

  final void Function()? onTap;
  final Food food;

  const FoodTile({
  super.key,
  required this.food,
  required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: tPage2,
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.only(left:25),
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,        children: [
            //image
            Image.asset(
              food.imagePath,
              height: 140,
            ),
      
            //text
            Text(
              food.name,
              style: Theme.of(context).textTheme.headlineMedium, 
            ),
      
            //price 
            SizedBox(
              width: 160,
              child: Row(
                children: [
                  //price
                  Text("RM ${food.price.toStringAsFixed(2)}"), 
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}