import 'package:flutter/material.dart';

class TierHeaderWidget extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback? onEdit;

  const TierHeaderWidget({
    super.key,
    required this.title,
    required this.color,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
        const SizedBox(width: 8),
        if (onEdit != null)
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: onEdit,
          ),
      ],
    );
  }
}
