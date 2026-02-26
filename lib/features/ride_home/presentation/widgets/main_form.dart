import 'package:flutter/material.dart';
import 'quick_chip_row.dart';

class WhereToPanel extends StatelessWidget {
  const WhereToPanel({
    super.key,
    required this.destinationController,
    required this.onTapDestination,
  });

  final TextEditingController destinationController;
  final VoidCallback onTapDestination;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Where to?",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: destinationController,
          readOnly: false,
          onTap: onTapDestination,
          decoration: const InputDecoration(
            hintText: "Enter location",
            prefixIcon: Icon(Icons.location_on_outlined),
            contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          ),
        ),
        const SizedBox(height: 12),
        QuickChipRow(
          chips: ["Home", "Office", "Apartment", "Mom's House"],
        ),
      ],
    );
  }
}
