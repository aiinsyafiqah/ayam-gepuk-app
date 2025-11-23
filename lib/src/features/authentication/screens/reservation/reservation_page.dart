import 'package:ayam_gepuk_food/src/features/authentication/screens/homepage/homepage.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/bottom_confirmation.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/branch_dropdown.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/date_time_button.dart';
import 'package:ayam_gepuk_food/src/features/authentication/screens/reservation/widget/state_dropdown.dart';
import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';

class ReservationPage extends StatefulWidget {
  const ReservationPage({super.key});

  @override
  _ReservationPageState createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  String? selectedState;
  String? selectedBranch;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: tPage3,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: tPage3,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }


Future<void> _pickTime(BuildContext context) async {
  DateTime selected = DateTime.now();

  await showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            TimePickerSpinner(
              is24HourMode: false,
              normalTextStyle: TextStyle(fontSize: 24, color: Colors.grey),
              highlightedTextStyle: TextStyle(fontSize: 24, color: Colors.black),
              spacing: 40,
              itemHeight: 80,
              isForce2Digits: true,
              onTimeChange: (time) {
                selected = time;
              },
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (selected.hour >= 10 && selected.hour < 21) {
                  setState(() {
                    selectedTime = TimeOfDay(hour: selected.hour, minute: selected.minute);
                  });
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Reservation hours are between 10:00 AM - 9:00 PM'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: tSecondaryButtonColor,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: Text('Confirm', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      );
    },
  );
}


  Future<void> _confirmReservation() async {
    try {
      // Save to Firebase
      await FirebaseFirestore.instance.collection('reservations').add({
        'userId': FirebaseAuth.instance.currentUser!.uid,
        'state': selectedState,
        'branch': selectedBranch,
        'date': selectedDate!.toIso8601String(),
        'time': selectedTime!.format(context),
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Show Success Dialog
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Reservation Successful', style: TextStyle(color: tSecondaryButtonColor)),
          content: const Text('Your reservation has been confirmed. We look forward to serving you!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK', style: TextStyle(color: tSecondaryButtonColor)),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tPrimaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Make a Reservation',
        style: Theme.of(context).textTheme.headlineMedium,),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          onPressed: (){
           Navigator.push(
            context, MaterialPageRoute(
              builder: (context) => Homepage()));
          }, 
          icon: Icon(Icons.arrow_back_ios, color: tSecondaryButtonColor,)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  _buildSectionHeader('Location Information'),
                  const SizedBox(height: 15),
                  
                  // State Dropdown
                  StateDropdown(
                    selectedState: selectedState,
                    onChanged: (value) {
                      setState(() {
                        selectedState = value;
                        selectedBranch = null;
                      });
                    },
                    borderColor: tPage2,
                  ),

                  
                  const SizedBox(height: 25),
                  
                  // Branch Dropdown
                  if (selectedState != null) ...[
                    BranchDropdown(
                      selectedState: selectedState!,
                      selectedBranch: selectedBranch,
                      onChanged: (value) {
                        setState(() {
                          selectedBranch = value;
                        });
                      },
                      borderColor: tPage2,
                    ),

                    const SizedBox(height: 25),
                  ],
                  
                    DateTimeButton(
                      icon: Icons.calendar_today,
                      label: selectedDate == null
                          ? 'Select Date'
                          : 'Date: ${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}',
                      onPressed: () => _pickDate(context),
                    ),

                    const SizedBox(height: 15),

                    DateTimeButton(
                      icon: Icons.access_time,
                      label: selectedTime == null
                          ? 'Select Time'
                          : 'Time: ${selectedTime!.format(context)}',
                      onPressed: () => _pickTime(context),
                    ),

                  
                      const SizedBox(height: 40),
                      ],
                    ),
                  ),  
              ),
            ),
          ),
      
      // Bottom confirmation section
      bottomNavigationBar: BottomConfirmation(
        isComplete: selectedState != null && selectedBranch != null && selectedDate != null && selectedTime != null,
        selectedBranch: selectedBranch,
        selectedDate: selectedDate != null ? "${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2,'0')}-${selectedDate!.day.toString().padLeft(2,'0')}" : null,
        selectedTime: selectedTime?.format(context),
        onConfirm: _confirmReservation,
      ),
    );
  }

  Widget _buildSectionHeader(String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      textAlign: TextAlign.center,
    );
  }
}




