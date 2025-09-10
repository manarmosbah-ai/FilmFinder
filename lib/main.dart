import 'package:find_movie/app_colors/colors.dart';

import 'package:find_movie/screens/base_screen.dart';
import 'package:find_movie/screens/home_screen.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Appcolor.back_ground_color,
        primarySwatch: Colors.blue,

        fontFamily: "Lato"
      ),
      home: BaseScreen(),
    );
  }
}
