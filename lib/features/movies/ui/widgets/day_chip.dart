import 'package:flutter/material.dart';

class DayChip extends StatelessWidget {
  final String day;
  final String numDay;
  final bool selected;
  final VoidCallback? onTap;

  const DayChip({
    super.key,
    required this.day,
    required this.numDay,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFF3D5C);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? primaryColor : const Color(0xFFF4F5F9),
          borderRadius: BorderRadius.circular(22),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              day,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF99A0B5),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              numDay,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF242C47),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
