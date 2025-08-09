import 'package:flutter/material.dart';

class HeroWidget extends StatefulWidget {
  const HeroWidget({super.key});

  @override
  State<HeroWidget> createState() => _HeroWidgetState();
}

class _HeroWidgetState extends State<HeroWidget> {
  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'hero1',
      child: ClipRRect(
        child: Image.network(
          "https://bbau.samarth.ac.in/uploads/uims/8bc34ea38ee60e4ee9c2c467f95b2aa7dcc244c545f4fa54238bd50ce2468c341_1573196982_85199826_logo.png",
          height: 150,
          color: const Color.fromARGB(113, 0, 0, 0),
        ),
      ),
    );
  }
}
