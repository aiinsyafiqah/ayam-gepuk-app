import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/homepage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/reservation_history.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/upcoming_reservations.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class MyReservationsPage extends StatelessWidget {
  const MyReservationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: tPrimaryColor,
          leading: IconButton(
            onPressed: (){
              Navigator.push(
              context, MaterialPageRoute(
              builder: (context) => Homepage()));
            },
             icon: Icon(Icons.arrow_back_ios)),
          title:  Text('My Reservations',
          style: Theme.of(context).textTheme.headlineMedium,),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'History'),
            ],
          ),
          
        ),
        body: TabBarView(
          children: [
            UpcomingReservations(),
            ReservationHistory(),
          ],
        ),
      ),
    );
  }
}
