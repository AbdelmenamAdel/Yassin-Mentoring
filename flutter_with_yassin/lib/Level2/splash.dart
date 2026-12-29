import 'package:flutter/material.dart';
import 'package:flutter_with_yassin/Level2/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5)).then((v) {
      if (mounted) {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: ((context) {
        //       return HomeScreen();
        //     }),
        //   ),
        // );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7F9FC),
      body: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: .center,
                  children: [
                    CircleAvatar(
                      backgroundColor: Color(0xffE0F2FE),
                      radius: 105,
                    ),
                    Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(36),
                      ),

                      width: 175,
                      child: Image.asset("assets/icon/icon.png"),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Container(
                      height: 7,
                      width: 24,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(3),
                          bottomLeft: Radius.circular(3),
                        ),
                        color: Color(0xff0055D4),
                      ),
                    ),
                    Container(
                      height: 7,
                      width: 24,
                      decoration: BoxDecoration(color: Color(0xffFFFFFF)),
                    ),
                    Container(
                      height: 7,
                      width: 24,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(3),
                          bottomRight: Radius.circular(3),
                        ),
                        color: Color(0xffE62E2D),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  "Parle Français",
                  style: GoogleFonts.nunito(
                    fontSize: 28,
                    fontWeight: .w900,
                    color: Color(0xff172B4D),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Learn French words & phrases with clear\n slow audio.",
                  textAlign: .center,
                  style: TextStyle(
                    color: Color(0xff64748B),
                    fontSize: 16,
                    fontWeight: .w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(24),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: BoxBorder.all(width: 1, color: Color(0xffE6ECF5)),
              color: Colors.white,
            ),
            child: Row(
              spacing: 8,
              mainAxisSize: .min,
              children: [
                Icon(Icons.headphones, color: Color(0xff0055D4)),
                Text(
                  "Beginner A1 • 140 Audio Lessons",
                  style: GoogleFonts.nunito(
                    color: Color(0xff64748B),
                    fontSize: 13,
                    fontWeight: .bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
