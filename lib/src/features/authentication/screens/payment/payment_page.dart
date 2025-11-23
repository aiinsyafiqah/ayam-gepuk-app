import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  PaymentPage({super.key});

  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Payment Confirmation',
        style: Theme.of(context).textTheme.headlineMedium,),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.payment, size: 80, color: Colors.green),
              SizedBox(height: 20),
              Text(
                'Proceed with payment?',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              SizedBox(height: 40),

              ElevatedButton(
                  onPressed: () async {
                    // Show loading popup
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(child: CircularProgressIndicator()),
                    );

                    try {
                      final user = FirebaseAuth.instance.currentUser;

                      // Get cart items
                      final cartSnapshot = await FirebaseFirestore.instance
                          .collection('carts')
                          .where('userId', isEqualTo: user!.uid)
                          .get();

                      if (cartSnapshot.docs.isEmpty) {
                        Navigator.pop(context); // Close loading popup
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Cart is empty')),
                        );
                        return;
                      }

                      // Prepare order items
                      final orderItems = cartSnapshot.docs.map((doc) => doc.data()).toList();

                      // Save order to Firebase
                      await FirebaseFirestore.instance.collection('orders').add({
                        'userId': user.uid,
                        'items': orderItems,
                        'orderDate': Timestamp.now(),
                        'status': 'Pending',
                      });

                      // Clear cart
                      for (var doc in cartSnapshot.docs) {
                        await doc.reference.delete();
                      }

                      Navigator.pop(context); // Close loading popup

                      // Show success popup
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Payment Successful'),
                          content: Text('Thank you for your order!'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close popup
                                Navigator.popUntil(context, (route) => route.isFirst); // Back to Home
                              },
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    } catch (e) {
                      Navigator.pop(context); // Close loading popup
                      print('Error processing order: $e');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error processing order')),
                      );
                    }
                  },
                  child: Text('Make Payment'),

                ),
            ],
          ),
        ),
      ),
    );
  }
}
