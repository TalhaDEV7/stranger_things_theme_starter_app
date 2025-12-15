import 'package:flutter/material.dart';
import 'package:stranger_things/core/constants/colors.dart';



ThemeData appTheme = ThemeData(
scaffoldBackgroundColor: AppColors.background,
fontFamily: 'StrangerFont',
textTheme: const TextTheme(
displayLarge: TextStyle(
color: AppColors.red,
fontSize: 48,
letterSpacing: 6,
fontWeight: FontWeight.bold,
),
),
);