import 'package:flutter/cupertino.dart';

class Appcolor {
  Appcolor._();
  static Color Orange = Color(0xFFEF2D1A);
  static Color White = Color(0xFFFFFFFF);
  static LinearGradient gradientorange = LinearGradient(
    colors: [Color(0xFFFF8F71), Color(0xFFEF2D1A)],
  );
  static LinearGradient gradientyellow = LinearGradient(
    colors: [
      Color(0xFFF3BE00), // 0%
      Color(0xFFFBEC65),
    ],
  );

  static Color notactive_icon = Color(0xFFDADADA);
  static Color nonactive_category = Color(0xFFE2E2E2);
  static Color movie_year_in_search = Color(0xFFBCBCBC);
  static Color back_ground_color = Color(0xFF15141F);
}
