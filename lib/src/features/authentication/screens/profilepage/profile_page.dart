import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/bottom_nav.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/change_password.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/order_history.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/profilepage/reservation_history.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class ProfilePage extends StatelessWidget {
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Profile Info
            Text('Welcome,', style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(height: 5),
            Text(user?.email ?? 'No user', 
            style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold)),

            SizedBox(height: 40),

            // Menu List
            ProfileMenu(
              text: 'Change Password',
              icon: Icons.lock,
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => ChangePasswordPage()));
              },
            ),

            ProfileMenu(
              text: 'Order History',
              icon: Icons.history,
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => OrderHistoryPage()));
              },
            ),

            ProfileMenu(
              text: 'Reservation History',
              icon: Icons.event,
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => ReservationHistoryPage()));
              },
            ),

          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 2),
    );
  }
}

// Simple Profile Menu Button
class ProfileMenu extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const ProfileMenu({
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(text, style: TextStyle(fontSize: 18)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
