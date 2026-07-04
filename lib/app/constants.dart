import 'package:flutter/material.dart';

// Primary red gradient used across the app (app bar, cards, header).
final LinearGradient linearGrad = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [Colors.red.shade300, Colors.red.shade800],
);

// Colors that we use in our app.
const MaterialColor kPrimaryColor = Colors.red;
const Color kTextColor = Color(0xFF3C4046);
const Color kBackgroundColor = Color(0xFFF9F8FD);

const double kDefaultPadding = 20.0;
