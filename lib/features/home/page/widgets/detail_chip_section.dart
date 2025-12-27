import 'package:flutter/material.dart';

import 'detail_chip.dart';

class DetailChipSection extends StatelessWidget {
  final String title;
  final List<String> items;
  final Color color;
  final IconData icon;

  const DetailChipSection({
    super.key,
    required this.title,
    required this.items,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items
              .take(12)
              .map(
                (item) => DetailChip(
                  label: item,
                  icon: icon,
                  backgroundColor: color.withOpacity(0.12),
                  textColor: color,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
