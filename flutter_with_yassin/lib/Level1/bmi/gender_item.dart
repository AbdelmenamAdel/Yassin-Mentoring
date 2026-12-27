import 'package:flutter/material.dart';

import 'bmi_screen.dart';

class GenderItem extends StatelessWidget {
  const GenderItem({
    super.key,
    this.tap,
    required this.icon,
    required this.text,
    required this.isSelected,
  });
  final IconData icon;
  final String text;
  final bool isSelected;
  final void Function()? tap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: tap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? primaryColor : Colors.grey.shade300,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 96,
                  color: isSelected ? Colors.white : Colors.black,
                ),
                Text(
                  text,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontSize: 32,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
