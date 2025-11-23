import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationHistory extends StatelessWidget {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    if (user == null) {
      return Center(child: Text('Please sign in to view reservations.'));
    }

    DateTime now = DateTime.now();

    return StreamBuilder<QuerySnapshot>(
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
          return Center(child: Text('No reservation history found.'));
        }

        //  Filter only past reservations
        final history = snapshot.data!.docs.where((doc) {
          final date = DateTime.parse(doc['date']);
          return date.isBefore(DateTime(now.year, now.month, now.day));
        }).toList();

        if (history.isEmpty) {
          return Center(child: Text('No reservation history found.'));
        }

        return ListView.builder(
          itemCount: history.length,
          itemBuilder: (context, index) {
            final doc = history[index];
            final data = doc.data() as Map<String, dynamic>;
            final date = DateTime.parse(data['date']);
            final formattedDate = DateFormat('dd/MM/yyyy').format(date);
            final time = data['time'];

            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              elevation: 2,
              child: ListTile(
                title: Text('${data['branch']} - ${data['state']}'),
                subtitle: Text('$formattedDate at $time'),
              ),
            );
          },
        );
      },
    );
  }
}

