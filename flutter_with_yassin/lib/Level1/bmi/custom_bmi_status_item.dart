import 'package:flutter/material.dart';

class CustomBMIStatusItem extends StatelessWidget {
  const CustomBMIStatusItem({
    super.key,
    required this.color,
    required this.status,
    required this.bmiTrigger,
  });
  final Color color;
  final String status, bmiTrigger;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: color,
            ),
          ),
          SizedBox(height: 4),
          Text(status, style: TextStyle(fontWeight: .bold)),
          Text(bmiTrigger, style: TextStyle(fontWeight: .bold)),
        ],
      ),
    );
  }
}
