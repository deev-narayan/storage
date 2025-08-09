import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class KTextStyle {
  static const TextStyle h3 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Color.fromARGB(54, 255, 255, 255),
    decoration: TextDecoration.none,
    letterSpacing: 1,
  );
  static const TextStyle h1 = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: Color.fromARGB(82, 0, 0, 0),
    decoration: TextDecoration.none,
    letterSpacing: 2,
  );
}

class KDecoration {
  static const BoxDecoration bg1a = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        const Color.fromARGB(139, 0, 255, 229),
        const Color.fromARGB(132, 24, 24, 24),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );
}
