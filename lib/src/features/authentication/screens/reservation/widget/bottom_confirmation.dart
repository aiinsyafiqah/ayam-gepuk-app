import 'package:ayam_gepuk_food/src/utils/theme/colors.dart';
import 'package:ayam_gepuk_food/src/utils/widget_theme/button.dart';
import 'package:flutter/material.dart';

class BottomConfirmation extends StatelessWidget {
  final bool isComplete;
  final String? selectedBranch;
  final String? selectedDate;
  final String? selectedTime;
  final VoidCallback? onConfirm;

  const BottomConfirmation({
    super.key,
    required this.isComplete,
    required this.selectedBranch,
    required this.selectedDate,
    required this.selectedTime,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: tPage3,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(20.0),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isComplete) ...[
              _buildSummaryItem(Icons.location_on, 'Branch', selectedBranch ?? ''),
              const SizedBox(height: 8),
              _buildSummaryItem(Icons.calendar_today, 'Date & Time', '$selectedDate at $selectedTime'),
              const SizedBox(height: 20),
            ],
            MyButton(
              text: 'Confirm Reservation',
              onTap: isComplete ? onConfirm : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.white70),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
