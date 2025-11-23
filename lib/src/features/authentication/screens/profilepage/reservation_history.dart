import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationHistoryPage extends StatelessWidget {
  final User? user = FirebaseAuth.instance.currentUser;

  ReservationHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservation History')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reservations')
            .where('userId', isEqualTo: user?.uid)
            .orderBy('date', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading reservations: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No reservation history found.'));
          }

          final reservations = snapshot.data!.docs;

          return ListView.builder(
            itemCount: reservations.length,
            itemBuilder: (context, index) {
              final reservation = reservations[index];
              final reservationData = reservation.data() as Map<String, dynamic>;

              // Parse date string to DateTime object
              final reservationDate = DateTime.parse(reservationData['date']);
              final formattedDate = DateFormat('dd/MM/yyyy').format(reservationDate);
              final reservationTime = reservationData['time'];

              final createdAt = reservationData['createdAt'] != null
                  ? reservationData['createdAt'].toDate()
                  : DateTime.now();

              final formattedCreated = DateFormat('dd/MM/yyyy HH:mm').format(createdAt);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'State: ${reservationData['state']}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Branch: ${reservationData['branch']}'),
                      Text('Date: $formattedDate'),
                      Text('Time: $reservationTime'),

                      const SizedBox(height: 10),
                      Text(
                        'Reservation Created: $formattedCreated',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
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
}

