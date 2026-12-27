import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_with_yassin/Level1/bmi/bmi_result.dart';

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
  double height = 170;
  int weight = 70, age = 18;
  double getBMI() {
    // ! BMI = weight (kg) ÷ [height (m)]²
    return weight / ((height / 100) * (height / 100));
  }

  String getWeightStatus(double bmi) {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  Color getColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.blue;
    } else if (bmi < 25) {
      return Colors.green;
    } else if (bmi < 30) {
      return Colors.orangeAccent;
    } else {
      return Colors.deepOrange;
    }
  }

  String getHealthAdvice(double bmi) {
    if (bmi < 18.5) {
      return "Consider consulting a healthcare provider.";
    } else if (bmi < 25) {
      return "Keep up the good work!";
    } else if (bmi < 30) {
      return "Consider making lifestyle changes.";
    } else {
      return "Consider consulting a healthcare provider.";
    }
  }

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
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade300,
              ),
              width: double.infinity,

              child: Column(
                spacing: 12,
                children: [
                  Text("Height", style: TextStyle(fontSize: 32)),
                  Text(
                    "${height.toInt()} cm",
                    style: TextStyle(fontSize: 16, fontWeight: .bold),
                  ),
                  Slider(
                    min: 50,
                    max: 250,
                    value: height,
                    onChanged: (value) {
                      height = value;
                      setState(() {});
                    },
                    inactiveColor: Colors.white,
                    activeColor: primaryColor,
                  ),
                ],
              ),
            ),
            // ! Weight & Age
            Row(
              spacing: 12,
              children: [
                // ! Weight
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade300,
                    ),
                    child: Column(
                      spacing: 8,
                      children: [
                        Text("Weight", style: TextStyle(fontSize: 32)),
                        Text(
                          "$weight Kg",
                          style: TextStyle(fontSize: 16, fontWeight: .bold),
                        ),
                        Row(
                          mainAxisAlignment: .spaceEvenly,

                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                weight -= 1;
                                setState(() {});
                              },
                              backgroundColor: primaryColor,
                              shape: CircleBorder(),
                              mini: true,
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                            FloatingActionButton(
                              onPressed: () {
                                weight += 1;
                                setState(() {});
                              },
                              backgroundColor: primaryColor,
                              shape: CircleBorder(),
                              mini: true,
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                //  ! Age
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade300,
                    ),
                    child: Column(
                      spacing: 8,
                      children: [
                        Text("Age", style: TextStyle(fontSize: 32)),
                        Text(
                          "$age Yrs",
                          style: TextStyle(fontSize: 16, fontWeight: .bold),
                        ),
                        Row(
                          mainAxisAlignment: .spaceEvenly,
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                age -= 1;
                                setState(() {});
                              },
                              backgroundColor: primaryColor,
                              shape: CircleBorder(),
                              mini: true,
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                            FloatingActionButton(
                              onPressed: () {
                                age++;
                                setState(() {});
                              },
                              backgroundColor: primaryColor,
                              shape: CircleBorder(),
                              mini: true,
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // ! Calculate Button
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: MaterialButton(
                  color: primaryColor,
                  onPressed: () {
                    double bmiResult = getBMI();
                    String status = getWeightStatus(bmiResult);
                    String advice = getHealthAdvice(bmiResult);

                    log("The BMI is $bmiResult and you'are $status");
                    log("Health Advice: $advice");

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return BMIResult(
                            bmi: bmiResult,
                            status: status,
                            advice: advice,
                            color: getColor(bmiResult),
                          );
                        },
                      ),
                    );
                  },
                  child: Text(
                    "Calculate",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
