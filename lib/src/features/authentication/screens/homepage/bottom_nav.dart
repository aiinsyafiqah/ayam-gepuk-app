import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/homepage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/menu_page/menu.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/upcoming_history.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';


class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
  });

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return; // Do nothing if current tab is clicked

    Widget nextPage;

    switch (index) {
      case 0:
        nextPage = Homepage();
        break;
      case 1:
        nextPage = MenuPage();
        break;
      case 2:
        nextPage = MyReservationsPage();
        break;
      default:
        nextPage = Homepage();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => nextPage),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: tPage2,
      currentIndex: currentIndex,
      onTap: (index) => _onItemTapped(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.restaurant_menu),
          label: 'Menu',
        ),
        BottomNavigationBarItem(  
          icon: Icon(Icons.event),
          label: 'Reservation',
        ),
      ],
      selectedItemColor: tSecondaryButtonColor,
      unselectedItemColor: Colors.white,
    );
  }
}

