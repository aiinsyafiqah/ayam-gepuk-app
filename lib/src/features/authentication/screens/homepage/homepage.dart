import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/add_to_cart/cartpage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/bottom_nav.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/promo_button.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/login_page/login_screen.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/menu_page/menu.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/change_password.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/order_history.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/reservation_history.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/reservation_page.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {


  String username = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        if (mounted) {
          setState(() {
            username = userDoc['userName'];
            isLoading = false;
          });
        }
      }
    } catch (e) {
      print('Error fetching user data: $e');
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _reorderItems(String orderId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // Get the order document
      final orderDoc = await FirebaseFirestore.instance
          .collection('orders')
          .doc(orderId)
          .get();

      if (!orderDoc.exists) {
        Navigator.pop(context); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order not found')),
        );
        return;
      }

      final orderData = orderDoc.data() as Map<String, dynamic>;
      final items = orderData['items'] as List<dynamic>;

      // Add each item to cart
      for (var item in items) {
        await FirebaseFirestore.instance.collection('carts').add({
          'userId': user.uid,
          'foodName': item['foodName'],
          'foodPrice': item['foodPrice'],
          'quantity': item['quantity'],
          'spicyLevel': item['spicyLevel'] ?? '😊 Bumbu Kacang',
          'type': 'food',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      Navigator.pop(context); // Close loading
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All items added to cart!')),
      );
    } catch (e) {
      Navigator.pop(context); // Close loading if still open
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: tPrimaryColor,

    // Add Drawer
    drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: tPage3,
            ),
            child: Text(
              'Hello, $username', // You can display user info here
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.event),
            title: Text('Reservation History'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReservationHistoryPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text('Order History'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderHistoryPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Change Password'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChangePasswordPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    ),

    appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      // Drawer button
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(Icons.menu, color: tSecondaryButtonColor),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),

      // Cart Icon
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cartpage()),
              );
            },
            child: Stack(
              children: [
                Icon(Icons.shopping_cart, color: tSecondaryButtonColor, size: 30),

                // Cart count
                Positioned(
                  right: 0,
                  top: 0,
                  child: StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection('carts')
                        .where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        int cartItemCount = snapshot.data!.docs.length;

                        return cartItemCount == 0
                            ? SizedBox()
                            : Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  cartItemCount.toString(),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              );
                      } else {
                        return SizedBox();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Text(
                isLoading ? 'Loading...' : 'Hello, $username :)',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: tSecondaryButtonColor,
                ),
              ),
            ),

            // Promotions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Text(
                'Promotions',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  PromotionCard(imagePath: pakGembusSpecial),
                  PromotionCard(imagePath: comboA),
                  PromotionCard(imagePath: comboB),
                  PromotionCard(imagePath: gepuk3Nasi),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Circular buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Pick Up Button
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MenuPage()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    side: BorderSide(color: tPage3),
                    padding: const EdgeInsets.all(50),
                    backgroundColor: tPage3,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(pickup, width: 80),
                      const SizedBox(height: 5),
                      const Text('Pick Up', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),

                const SizedBox(width: 20),

                // Reservation Button
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ReservationPage()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    side: BorderSide(color: tPage3),
                    padding: const EdgeInsets.all(50),
                    backgroundColor: tPage3,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(reservation, width: 80),
                      const SizedBox(height: 5),
                      const Text('Reservation', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
            
            // Order History Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Text(
                'Your Order History',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('orders')
                      .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid ?? '')
                      .orderBy('orderDate', descending: true)
                      .limit(5)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      // More detailed error handling
                      if (snapshot.error.toString().contains('index')) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Column(
                            children: [
                              const Text('Loading orders...'),
                              const SizedBox(height: 10),
                              Text(
                                'If this takes too long, please check your internet connection',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        );
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Text('Error: ${snapshot.error}'),
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text('No order history found.'),
                      );
                    }

                    final orders = snapshot.data!.docs;

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final order = orders[index];
                        final orderData = order.data() as Map<String, dynamic>;
                        final items = orderData['items'] as List<dynamic>;
                        final orderDate = (orderData['orderDate'] as Timestamp).toDate();
                        final totalItems = items.length;

                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Order #${order.id.substring(0, 8)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    '${orderDate.day}/${orderDate.month}/${orderDate.year}',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              
                              // Display first 2 items with quantity
                              Column(
                                children: items.take(2).map((item) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${item['quantity']}x',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(item['foodName']),
                                      ),
                                      Text(
                                    'RM ${double.parse(item['foodPrice'].toString()).toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                    ],
                                  ),
                                )).toList(),
                              ),
                              
                              if (totalItems > 2) ...[
                                const SizedBox(height: 5),
                                Text(
                                  '+ ${totalItems - 2} more items...',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                              
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  OutlinedButton(
                                    onPressed: () => _reorderItems(order.id),
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: tPage3,
                                      side: BorderSide(color: tPage3),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                    ),
                                    child: const Text(
                                      "Reorder All",
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),

          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 0),
    );
  }
}