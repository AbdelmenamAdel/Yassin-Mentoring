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
              spacing: 12,
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Your BMI Result",
                  style: TextStyle(fontSize: 24, fontWeight: .bold),
                ),

                Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    border: Border.all(width: 3, color: color),
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        bmi.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                      Text(
                        "BMI",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black26,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  spacing: 8,
                  children: [
                    CircleAvatar(
                      backgroundColor: color,
                      child: Icon(
                        status == "Normal" ? Icons.check : Icons.close,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      status,
                      style: TextStyle(
                        color: color,
                        fontSize: 24,
                        fontWeight: .bold,
                      ),
                    ),
                  ],
                ),

                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: color),
                    color: color.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Health Advice",
                        style: TextStyle(fontSize: 24, fontWeight: .bold),
                      ),
                      Text(
                        advice,
                        style: TextStyle(fontSize: 16, fontWeight: .w500),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: color),
                    color: color.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    spacing: 6,
                    children: [
                      Text(
                        "BMI Categories",
                        style: TextStyle(fontSize: 24, fontWeight: .bold),
                      ),
                      StatusRowItem(
                        status: "Underweight",
                        range: '< 18.5',
                        color: Colors.blue,
                      ),
                      StatusRowItem(
                        status: 'Normal',
                        range: '18.5 - 24.9',
                        color: Colors.green,
                      ),
                      StatusRowItem(
                        status: 'Overweight',
                        range: '25 - 29.9',
                        color: Colors.orangeAccent,
                      ),
                      StatusRowItem(
                        status: 'Obese',
                        range: '+30',
                        color: Colors.deepOrange,
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    SizedBox(
                      width: 135,
                      child: MaterialButton(
                        //  rectangular border with rounded corners
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        color: Colors.deepPurpleAccent,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Back",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 135,
                      child: MaterialButton(
                        //  rectangular border with rounded corners
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        color: color,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Recalculate",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatusRowItem extends StatelessWidget {
  const StatusRowItem({
    super.key,
    required this.status,
    required this.range,
    required this.color,
  });
  final String status;
  final String range;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 28,
          width: 28,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        SizedBox(width: 8),
        Text(status, style: TextStyle(fontWeight: .bold)),
        Spacer(),
        Text(range, style: TextStyle(fontWeight: .bold)),
      ],
    );
  }
}
