import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BranchDropdown extends StatelessWidget {
  final String selectedState;
  final String? selectedBranch;
  final ValueChanged<String?> onChanged;
  final Color borderColor;

  const BranchDropdown({
    super.key,
    required this.selectedState,
    required this.selectedBranch,
    required this.onChanged,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('states')
          .where('name', isEqualTo: selectedState)
          .snapshots(),
      builder: (context, stateSnapshot) {
        if (!stateSnapshot.hasData) return const Center(child: CircularProgressIndicator());
        if (stateSnapshot.data!.docs.isEmpty) return const Text('No branches available');

        final stateDocId = stateSnapshot.data!.docs.first.id;

        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('states')
              .doc(stateDocId)
              .collection('branch')
              .snapshots(),
          builder: (context, branchSnapshot) {
            if (!branchSnapshot.hasData) return const Center(child: CircularProgressIndicator());

            final branches = branchSnapshot.data!.docs
                .map((doc) => doc['branch_name'] as String)
                .toList();

            return Container(
              decoration: BoxDecoration(
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButton<String>(
                hint: const Text('Choose your branch'),
                value: selectedBranch,
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down),
                onChanged: onChanged,
                items: branches.map((branch) {
                  return DropdownMenuItem<String>(
                    value: branch,
                    child: Text(branch),
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }
}
