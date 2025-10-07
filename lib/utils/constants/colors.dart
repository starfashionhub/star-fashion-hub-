import 'package:flutter/material.dart';

class Tcolors{
  Tcolors._();

  static const Color primarycolor = Colors.blue;
  static const Color secondary = Color(0xFFFFE248);
  static const Color accent = Color(0XFFb0c7ff);

  static const Gradient linerGradiant = LinearGradient(
    begin: Alignment(0.0, 0.0),
      end: Alignment(0.707, -0.707),
      colors: [
        Color(0xffff9a9e),
        Color(0xfffad0c4),
        Color(0xfffad0c4),
      ]
  );

  static const Color  textprimary = Color(0xFF333333);
  static const Color textSeconadry =Color(0XFF6C7570);
  static const Color textWhite = Colors.white;

  static const Color light = Color(0XFFF6F6F6);
  static const Color dark = Color(0XFF272727);
  static const Color primarybackground =Color(0XFFF3F5FF);

  static const Color lightContainer = Color(0XFFF6F6F6);
  static const Color darkContainer = Colors.white;

  static const Color buttonPrimary =Color(0xFF4b68ff);
  static const Color CbuttonSecondary = Color(0xFF6C757D);
  static const Color buttondisabled = Color(0xFFC4C4C4);


  static const Color borderprimary = Color(0xFFC4C4C4);
  static const Color bordersecondary = Color(0xFFE6E6E6);

  static const Color error = Color(0xFFD32F2F);
  static const Color success =Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);


static const Color black = Color(0xFF232323);
static const Color darkergrey=Color(0xFF4F4F4F);
static const Color darkgrey=Color(0xFF939393);
static const Color grey=Color(0xFFE0E0E0);
static const Color softgrey=Color(0xFFF4F4F4);
static const Color lightgrey=Color(0xFFF9F9F9);
static const Color white=Color(0xFFFFFFFF);


}