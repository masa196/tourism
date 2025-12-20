import 'package:flutter/cupertino.dart';
const Color firstBackColor = Color(0xFF95BAFF);
const Color secondBackColor = Color(0xFFFFFFFF);
const Color thirdBackColor = Color(0xFF97E1FF);
const Color fourthBackColor = Color(0xFF4C84FF);


const BoxDecoration gradientBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      firstBackColor,
      secondBackColor,
      thirdBackColor,
    ],
  ),
);
