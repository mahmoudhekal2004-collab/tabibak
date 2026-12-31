import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SpecialtyChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const SpecialtyChip(this.label, {super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          decoration: BoxDecoration(
            color: pale,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(label,
              style: const TextStyle(
                  color: purple, fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      );
}
