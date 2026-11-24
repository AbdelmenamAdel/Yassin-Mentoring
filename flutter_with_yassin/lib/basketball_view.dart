import 'dart:developer';

import 'package:flutter/material.dart';

class BasketBallView extends StatefulWidget {
  const BasketBallView({super.key});

  @override
  State<BasketBallView> createState() => _BasketBallViewState();
}

class _BasketBallViewState extends State<BasketBallView> {
  int teamAScore = 0;
  int teamBScore = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "BasketBall View",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          //! child 1 Teams A & B
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                // ! Team A
                Column(
                  children: [
                    Text(
                      "Team A",
                      style: TextStyle(fontSize: 36, fontWeight: .w500),
                    ),
                    Text("$teamAScore", style: TextStyle(fontSize: 112)),
                    CustomButton(
                      text: "Add 1 Point",
                      onPressed: () {
                        teamAScore += 1;
                        setState(() {});
                        log(teamAScore.toString());
                      },
                    ),
                    CustomButton(
                      text: "Add 2 Points",
                      onPressed: () {
                        teamAScore += 2;
                        setState(() {});
                      },
                    ),
                    CustomButton(
                      text: "Add 3 Points",
                      onPressed: () {
                        teamAScore += 3;
                        setState(() {});
                      },
                    ),
                  ],
                ),
                // ! Separator
                Container(color: Colors.black, height: 300, width: 2),
                // ! Team B
                Column(
                  children: [
                    Text(
                      "Team B",
                      style: TextStyle(fontSize: 36, fontWeight: .w500),
                    ),
                    Text("$teamBScore", style: TextStyle(fontSize: 112)),
                    CustomButton(
                      text: "Add 1 Point",
                      onPressed: () {
                        teamBScore += 1;
                        setState(() {});
                      },
                    ),
                    CustomButton(
                      text: "Add 2 Points",
                      onPressed: () {
                        teamBScore += 2;
                        setState(() {});
                      },
                    ),
                    CustomButton(
                      text: "Add 3 Points",
                      onPressed: () {
                        teamBScore += 3;
                        setState(() {});
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          //! child 2 Reset button
          CustomButton(
            text: "Reset",
            onPressed: () {
              teamAScore = 0;
              teamBScore = 0;
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, this.onPressed});
  final String text;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          overlayColor: Colors.white,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
    );
  }
}
