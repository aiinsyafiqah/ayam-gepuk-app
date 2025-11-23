import 'package:ayam_gepuk_food/src/models/drinks.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DrinkDetailsPage extends StatefulWidget {

  final Drinks drink;
  
  const DrinkDetailsPage({
    super.key,
    required this.drink
  });

  @override
  State<DrinkDetailsPage> createState() => _DrinkDetailsPage();
}

class _DrinkDetailsPage extends State<DrinkDetailsPage> {

  // quantity 
  int quantityCount  =0;

  //decrement quantity 
  void decrementQuantity(){
    setState(() {
      if(quantityCount>0){
        quantityCount--;
      }
    });
  }

  //increment quantity 
  void incrementQuantity (){
    setState(() {
      quantityCount++;
    });
  }

  //add to cart
void addToCart() async {
  if (quantityCount == 0) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Please select quantity')),
    );
    return;
  }

  try {
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection('carts').add({
      'userId': user!.uid,               
      'foodName': widget.drink.nameDrink,      
      'foodPrice': widget.drink.priceDrink,   
      'quantity': quantityCount, 
      'type': 'drink',        
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Item added to cart')),
    );

    // Optionally, reset quantity to 0 after adding
    setState(() {
      quantityCount = 0;
    });

  } catch (e) {
    print('Error adding to cart: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to add item to cart')),
    );
  }
}

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: tPage3,
      ),
      body: Column(
        children: [
          //listview of food details 
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: ListView(
                children: [
                  Image.asset(
                    widget.drink.imagePathDrink,
                    height: 200,  
                  ), 
              
                  const SizedBox(width: 25,),
                  
                  //drink name

                  Center(
                    child: Text(
                      widget.drink.nameDrink,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
              
                  const SizedBox(height: 20,),

                  //Description Tajuk 
                  Text("Description",
                  style: Theme.of(context).textTheme.headlineMedium,),

                  const SizedBox(height: 10,),
              
                  //description air
                  Text(
                    widget.drink.descriptionDrink,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //price + quantity + add to cart 
          Container(
            color: tPage3,
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    //price
                    Text("RM${widget.drink.priceDrink}",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    )
                  ),

                  //quantity 
                  Row(
                    children: [
                      // minus button 
                      Container(
                        decoration: BoxDecoration(
                          color: tPage4,
                          shape: BoxShape.circle
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.remove,
                          color: Colors.white,),
                          onPressed: decrementQuantity,
                          ),
                      ),



                      //quantity button
                      SizedBox(
                        width: 40,
                        child: Center(
                          child: Text(quantityCount.toString(),
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white
                          ) ,),
                        ),
                      ),


                      //plus button 
                      Container(
                        decoration: BoxDecoration(
                          color: tPage4,
                          shape: BoxShape.circle
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.add,
                          color: Colors.white,),
                          onPressed: incrementQuantity,
                          ),
                      )


                    ],
                  )
                  ],
                ),

                const SizedBox(height: 25,),

                //add to cart button 
                MyButton(
                  text: "Add to Cart",
                   onTap: addToCart),
              ],
            ),
          )
        ],
      ),

    );
  }
}