

import 'package:flutter/material.dart';

abstract class AppColors {


  static const List<Color> backgroundColors=
  [
    Color(0xffffffff),  // light mode
    Color(0xff0d0d0d), // dark mode
  ];

  static const List<Color> foregroundColors = [
    Color(0xfff3f5f7), // light mode
    Color(0xff171717), // dark mode
  ];


  static const List<Color> textColors = [
    Color(0xff0D0D0D),  // light mode
    Color(0xffffffff), // dark mode
  ];


  static List<Color> inputDecorationColors =
  [
    Color(0xffF9FAFA), // light mode
    Color(0xff666666).withValues(alpha: 0.2), // dark mode
  ];

  static const Color cE6E9EA=Color(0xffE6E9EA);

  static const Color c949D9E=Color(0xff949D9E);

  static const Color white = Color(0xffffffff);

  static const Color primaryColor=Color(0xff1B5E37);

  static const Color darkerPrimaryColor=Color(0xff217242);

  static const Color lightPrimaryColor=Color(0xff2D9F5D);

  static const Color secondaryColor=Color(0xffF4A91F);

  static const Color cFFC6AE=Color(0xffFFC6AE);

  static const Color cFFE6CA=Color(0xffFFE6CA);

  static const Color cDDDFDF=Color(0xffDDDFDF);



}



