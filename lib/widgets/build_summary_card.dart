import 'package:flutter/material.dart';

class BuildSummaryChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const BuildSummaryChip({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey)),
        Text(
          "$count",
          style: TextStyle(fontSize: 20, fontWeight: .bold, color: color),
        ),
      ],
    );
  }
}
