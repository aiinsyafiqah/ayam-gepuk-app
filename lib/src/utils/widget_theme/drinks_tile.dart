import 'package:ayam_gepuk_food/src/models/drinks.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class DrinksTile extends StatelessWidget {

  final void Function()? onTap;
  final Drinks drinks ;

  const DrinksTile({
  super.key,
  required this.drinks, 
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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //image
            Image.asset(
              drinks.imagePathDrink,
              height: 140,
            ),
      
            //text
            Text(
              drinks.nameDrink,
              style: Theme.of(context).textTheme.headlineMedium, 
            ),
      
            //price 
            SizedBox(
              width: 160,
              child: Row(
                children: [
                  //price
                  Text("RM" + drinks.priceDrink), 
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}