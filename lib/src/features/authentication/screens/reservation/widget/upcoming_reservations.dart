import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UpcomingReservations extends StatelessWidget {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    if (user == null) {
      return Scaffold(
        backgroundColor : tPrimaryColor,
        body: Center(
          child: Text('Please sign in to view reservations.'),
        ),
      );
    }

    DateTime now = DateTime.now();

    

    return Scaffold(
      backgroundColor: tPrimaryColor, 
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('reservations')
            .where('userId', isEqualTo: user.uid)
            .orderBy('date')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
      
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No upcoming reservations.'));
          }
      
          final upcoming = snapshot.data!.docs.where((doc) {
            final date = DateTime.parse(doc['date']);
            return date.isAfter(now) || date.isAtSameMomentAs(DateTime(now.year, now.month, now.day));
          }).toList();
      
          if (upcoming.isEmpty) {
            return Center(child: Text('No upcoming reservations.'));
          }
      
          return ListView.builder(
            itemCount: upcoming.length,
            itemBuilder: (context, index) {
              final doc = upcoming[index];
              final data = doc.data() as Map<String, dynamic>;
              final date = DateTime.parse(data['date']);
              final formattedDate = DateFormat('dd/MM/yyyy').format(date);
              final time = data['time'];
      
              return Card(
                color: const Color.fromARGB(255, 254, 233, 152),
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${data['branch']} - ${data['state']}',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('$formattedDate at $time',
                       style: TextStyle(color: Colors.black)),
                      SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.all(10),
                            foregroundColor: Colors.white,
                            side: BorderSide(color: tSecondaryButtonColor),
                          ),
                          onPressed: () => _showCancelDialog(context, doc.id),
                          child: Text('Cancel Reservation'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showCancelDialog(BuildContext context, String reservationId) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Cancellation'),
          content: const Text('Are you sure you want to cancel this reservation?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _cancelReservation(context, reservationId);
              },
              child: const Text('Yes', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _cancelReservation(BuildContext context, String reservationId) async {
    try {
      await _firestore.collection('reservations').doc(reservationId).delete();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reservation cancelled successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to cancel: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
