import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StateDropdown extends StatelessWidget {
  final String? selectedState;
  final ValueChanged<String?> onChanged;
  final Color borderColor;

  const StateDropdown({
    super.key,
    required this.selectedState,
    required this.onChanged,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('states').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final states = snapshot.data!.docs.map((doc) => doc['name'] as String).toList();

        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButton<String>(
            hint: const Text('Choose your state'),
            value: selectedState,
            isExpanded: true,
            underline: const SizedBox(),
            icon: const Icon(Icons.arrow_drop_down),
            onChanged: onChanged,
            items: states.map((state) {
              return DropdownMenuItem<String>(
                value: state,
                child: Text(state),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
