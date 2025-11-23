import 'package:ayam_gepuk_food/src/features/authentication/screens/payment/payment_page.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('My Cart', style: Theme.of(context).textTheme.headlineMedium,),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('carts')
            .where('userId', isEqualTo: user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('Your cart is empty.'));
          }

          final cartItems = snapshot.data!.docs;

          // ✅ Calculate Total
          double totalPrice = 0;
          for (var item in cartItems) {
            double price = double.tryParse(item['foodPrice'].toString()) ?? 0.0;
            int quantity = item['quantity'];
            totalPrice += price * quantity;
          }

          return Column(
            children: [

              //  Cart Items List
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    final data = item.data() as Map<String, dynamic>;
                    final foodName = data['foodName'];
                    final foodPrice = double.tryParse(data['foodPrice'].toString()) ?? 0.0;
                    final quantity = data['quantity'];
                    final type = data['type'];

                    //  check if spicyLevel exists
                    final spicyLevel = data.containsKey(
                      'spicyLevel') ? data['spicyLevel'] : '😊 Bumbu Kacang';

                    return Dismissible(
                        key: Key(item.id), // unique key for each item
                        direction: DismissDirection.endToStart, // swipe from right to left
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          // remove item from Firestore
                          FirebaseFirestore.instance
                              .collection('carts')
                              .doc(item.id)
                              .delete();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('$foodName removed from cart')),
                          );
                        },
                        child: ListTile(
                          title: Text(foodName, style: TextStyle(color: Colors.black)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('RM ${foodPrice.toStringAsFixed(2)} x $quantity', style: TextStyle(color: Colors.black)),

                              SizedBox(height: 8),

                              if(type == 'food')
                              Row(
                                children: [
                                  Text('Spicy: ', style: TextStyle(color: Colors.black)),

                                  DropdownButton<String>(
                                    value: spicyLevel, // ✅ use this variable
                                    items: ['😊 Bumbu Kacang', '🌶️ Biasa', '🌶️🔥 Pedas', '🔥🔥🔥 Extra Pedas'].map((level) {
                                      return DropdownMenuItem<String>(
                                        value: level,
                                        child: Text(level),
                                      );
                                    }).toList(),
                                    onChanged: (newLevel) {
                                      FirebaseFirestore.instance
                                          .collection('carts')
                                          .doc(item.id)
                                          .update({'spicyLevel': newLevel});
                                    },
                                  ),
                                ],
                              ),

                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Remove Button
                              IconButton(
                                icon: Icon(Icons.remove, color: Colors.red),
                                onPressed: () {
                                  if (quantity > 1) {
                                    FirebaseFirestore.instance
                                        .collection('carts')
                                        .doc(item.id)
                                        .update({'quantity': quantity - 1});
                                  } else {
                                    FirebaseFirestore.instance
                                        .collection('carts')
                                        .doc(item.id)
                                        .delete();
                                  }
                                },
                              ),

                              Text(quantity.toString(), style: TextStyle(color: Colors.black, fontSize: 16)),

                              // Add Button
                              IconButton(
                                icon: Icon(Icons.add, color: Colors.green),
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('carts')
                                      .doc(item.id)
                                      .update({'quantity': quantity + 1});
                                },
                              ),
                            ],
                          ),
                        ),

                      );
                  },
                ),
              ),

              // Total Price + Make Payment Section (Styled like your "Add to Cart")
                Container(
                  color: tPage3,
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    children: [
                      // Total Price Display
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total: RM ${totalPrice.toStringAsFixed(2)}",
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25,),

                      // Make Payment Button (Using MyButton)
                     MyButton(
                        text: "Make Payment",
                        onTap: () async {
                          // Show loading dialog
                          showDialog(
                            context: context,
                            barrierDismissible: false, // Prevent dismiss by tapping outside
                            builder: (context) {
                              return AlertDialog(
                                content: Row(
                                  children: [
                                    CircularProgressIndicator(),
                                    SizedBox(width: 20),
                                    Text("Processing..."),
                                  ],
                                ),
                              );
                            },
                          );

                          // Wait for 2 seconds (simulate loading)
                          await Future.delayed(Duration(seconds: 2));

                          // Close the loading dialog
                          Navigator.pop(context);

                          // Navigate to payment page
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => PaymentPage()),
                          );
                        },
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}




