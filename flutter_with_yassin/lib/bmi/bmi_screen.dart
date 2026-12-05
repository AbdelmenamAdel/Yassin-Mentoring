import 'package:flutter/material.dart';

import 'custom_bmi_status_item.dart';
import 'gender_item.dart';

final Color primaryColor = Colors.deepPurpleAccent;

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  bool isMale = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: .bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8,
          children: [
            // ! BMI Status
            Row(
              mainAxisAlignment: .center,
              children: [
                CustomBMIStatusItem(
                  color: Colors.blue,
                  status: "Underweight",
                  bmiTrigger: "<18.5",
                ),
                CustomBMIStatusItem(
                  color: Colors.green,
                  status: 'Normal',
                  bmiTrigger: '18.5 - 24.9',
                ),
                CustomBMIStatusItem(
                  color: Colors.orangeAccent,
                  status: 'Overweight',
                  bmiTrigger: '25 - 29.9',
                ),
                CustomBMIStatusItem(
                  color: Colors.deepOrange,
                  status: 'Obese',
                  bmiTrigger: '30+',
                ),
              ],
            ),

            // ! Gender Toggle
            Row(
              spacing: 8,
              children: [
                // ! male
                GenderItem(
                  icon: Icons.male,
                  text: 'Male',
                  isSelected: isMale,
                  tap: () {
                    isMale = true;
                    setState(() {});
                  },
                ),

                // ! female
                GenderItem(
                  icon: Icons.female,
                  text: 'Female',

                  isSelected: !isMale,
                  tap: () {
                    isMale = false;
                    setState(() {});
                  },
                ),
              ],
            ),
           
            // ! Height
            // ! Weight & Age
            // ! Calculate Button
          ],
        ),
      ),
    );
  }
}

