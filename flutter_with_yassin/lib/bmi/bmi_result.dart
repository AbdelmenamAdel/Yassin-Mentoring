import 'package:flutter/material.dart';

class BMIResult extends StatelessWidget {
  const BMIResult({
    super.key,
    required this.bmi,
    required this.status,
    required this.advice,
    required this.color,
  });
  final double bmi;
  final String status;
  final String advice;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Your BMI Result",
                  style: TextStyle(fontSize: 24, fontWeight: .bold),
                ),
                Text("BMI: $bmi"),
                Text("Status: $status", style: TextStyle(color: color)),
                Text("Advice: $advice"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
