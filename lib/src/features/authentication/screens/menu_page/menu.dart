import 'package:ayam_gepuk_food/src/constants/image_strings.dart';
import 'package:ayam_gepuk_food/src/constants/text_strings.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/add_to_cart/cartpage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/bottom_nav.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/homepage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/menu_page/drink_details_page.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/menu_page/food_details_page.dart';
import 'package:ayam_gepuk_food/src/models/drinks.dart';
import 'package:ayam_gepuk_food/src/models/food.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/button.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/drinks_tile.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/food_tile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Food> filteredFoodMenu = [];
  List<Drinks> filteredDrinkMenu = [];

  // Food menu
  final List<Food> foodMenu = [
    Food(
      name: "Ayam Bumbu Original",
      price: 15.00,
      imagePath: ayamOri,
      description: tAyamOri,
    ),
    Food(
      name: "Ayam Bumbu Crispy",
      price: 15.00,
      imagePath: ayamCrispy,
      description: tAyamCrispy,
    ),
  ];

  // Drink menu
  final List<Drinks> drinkMenu = [
    Drinks(
      nameDrink: "Green Van Java",
      priceDrink: "2.00",
      imagePathDrink: greenvanjava,
      descriptionDrink: airJava,
    ),

    Drinks(
      nameDrink: "Ice Lemon Tea",
      priceDrink: "2.00",
      imagePathDrink: icelemon,
      descriptionDrink: airIceLemon,
    ),

    Drinks(
      nameDrink: "Honeydew Latte",
      priceDrink: "2.00",
      imagePathDrink: honeydew,
      descriptionDrink: airHoneyDew,
    ),

    Drinks(
      nameDrink: "Orange Fizz",
      priceDrink: "2.00",
      imagePathDrink: orangefizz,
      descriptionDrink: airOrangeFizz
    ),
  ];

  @override
  void initState() {
    super.initState();
    filteredFoodMenu = List.from(foodMenu);
    filteredDrinkMenu = List.from(drinkMenu);
    _searchController.addListener(_filterMenu);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterMenu() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredFoodMenu = foodMenu
          .where((food) => food.name.toLowerCase().contains(query))
          .toList();
      filteredDrinkMenu = drinkMenu
          .where((drink) => drink.nameDrink.toLowerCase().contains(query))
          .toList();
    });
  }

  void navigateToFoodDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailsPage(
          food: filteredFoodMenu[index],
        ),
      ),
    );
  }

  void navigateToDrinkDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DrinkDetailsPage(
          drink: filteredDrinkMenu[index],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        title: Text(
          'Menu',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Homepage()),
            );
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: tSecondaryButtonColor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Cartpage()),
                );
              },
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('carts')
                    .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
                    .snapshots(),
                builder: (context, snapshot) {
                  final cartItemCount = snapshot.data?.docs.length ?? 0;
                  return Stack(
                    children: [
                      Icon(
                        Icons.shopping_cart,
                        color: tSecondaryButtonColor,
                        size: 30,
                      ),
                      if (cartItemCount > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              cartItemCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          // Promotion banner
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: tPage2,
            ),
            margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            padding: const EdgeInsets.all(25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pak Gembus Special \nOffer",
                      style: GoogleFonts.inter(
                        fontSize: 20, 
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    MyButton(text: "Redeem", onTap: () {}),
                  ],
                ),
                Image.asset(pakGembusSpecial, height: 100),
              ],
            ),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: tPage2),
                  borderRadius: BorderRadius.circular(20),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(20),
                ),
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: "Search here...",
              ),
            ),
          ),

          const SizedBox(height: 25),

          // Food Menu Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text("Food Menu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),

          const SizedBox(height: 10),

          // Food Menu - Vertical
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredFoodMenu.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: FoodTile(
                food: filteredFoodMenu[index],
                onTap: () => navigateToFoodDetails(index),
              ),
            ),
          ),

          const SizedBox(height: 25),

          // Drinks Menu Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text("Drinks Menu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),

          const SizedBox(height: 10),

          // Drinks Menu - Vertical
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredDrinkMenu.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: DrinksTile(
                drinks: filteredDrinkMenu[index],
                onTap: () => navigateToDrinkDetails(index),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
      ),
    );
  }
}