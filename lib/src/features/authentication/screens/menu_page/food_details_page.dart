import 'package:ayam_gepuk_food/src/models/food.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FoodDetailsPage extends StatefulWidget {

  final Food food;
  
  const FoodDetailsPage({
    super.key,
    required this.food
  });

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {


//masuk dalam firebase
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
      'foodName': widget.food.name,      
      'foodPrice': widget.food.price,   
      'quantity': quantityCount,
      'spicyLevel': selectedSpicyLevel,
      'type': 'food',        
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


  // quantity 
  int quantityCount =0;
 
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

  //level pedas 
    List<String> spicyLevels = [
  '😊 Bumbu Kacang',
  '🌶️ Biasa',
  '🌶️🔥 Pedas',
  '🔥🔥🔥 Extra Pedas',
];
    String selectedSpicyLevel = 'Biasa'; // default selection

    Widget buildSpicyLevelChips() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: spicyLevels.map((level) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: ChoiceChip(
          label: Text(level), // Emoji will automatically show here
          selected: selectedSpicyLevel == level,
          selectedColor: Colors.redAccent,
          onSelected: (bool selected) {
            setState(() {
              selectedSpicyLevel = level;
            });
          },
          labelStyle: TextStyle(
            color: selectedSpicyLevel == level ? Colors.white : Colors.black,
            fontSize: 16,
          ),
          backgroundColor: Colors.grey[300],
        ),
      );
    }).toList(),
  );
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
                    widget.food.imagePath,
                    height: 200,  
                  ), 
              
                  const SizedBox(width: 25,),
                  
                  //food name 
                  Center(
                    child: Text(
                      widget.food.name,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
              
                  const SizedBox(height: 20,),

                  //Description Tajuk 
                  Text("Description",
                  style: Theme.of(context).textTheme.headlineMedium,),

                  const SizedBox(height: 10,),
              
                  //description makanan
                  Text(
                    widget.food.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //level pedas
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose Spicy Level 🌶️',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),

                Column(
                  children: spicyLevels.map((level) {
                    return RadioListTile(
                      title: Text(level),
                      value: level,
                      groupValue: selectedSpicyLevel,
                      onChanged: (value) {
                        setState(() {
                          selectedSpicyLevel = value.toString();
                        });
                      },
                      activeColor: tPage3,
                    );
                  }).toList(),
                ),
              ],
            ),
          ),



          const SizedBox(height: 20),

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
                    Text("RM${widget.food.price.toStringAsFixed(2)}",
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