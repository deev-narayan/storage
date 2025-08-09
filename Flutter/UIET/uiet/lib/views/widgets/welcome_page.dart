import 'package:flutter/material.dart';
import 'package:uiet/views/pages/Login/login_page.dart';
import 'package:uiet/views/widgets/hero_widget.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final text = "Attendance Portal";
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        HeroWidget(),
        const SizedBox(height: 16), // Add this line for a vertical gap
        Text(
          text,
          style: TextStyle(
            color: const Color.fromARGB(62, 255, 255, 255),
            fontSize: 13,
            letterSpacing: 4,
            decoration: TextDecoration.none,
          ),
        ),
        SizedBox(height: 20),
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return LoginPage();
                },
              ),
            );
          },
          child: Icon(
            Icons.arrow_forward_ios_outlined,
            color: const Color.fromARGB(43, 255, 255, 255),
          ),
        ),
      ],
    );
  }
}
