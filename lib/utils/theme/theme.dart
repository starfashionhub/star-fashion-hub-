import 'package:flutter/material.dart';
import 'package:try001/utils/theme/customTheme/text_theme.dart';
import 'package:try001/utils/theme/customTheme/elevated_button_theme.dart';
import 'package:try001/utils/theme/customTheme/check_box.dart';
import 'package:try001/utils/theme/customTheme/chip_theme.dart';
import 'package:try001/utils/theme/customTheme/text_field_theme.dart';
import 'package:try001/utils/theme/customTheme/bottom_sheet_theme.dart';
import 'package:try001/utils/theme/customTheme/outline_button_theme.dart';

class Sfhtheme {
  Sfhtheme._();


  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: Ttexttheme.lightTextTheme,
    elevatedButtonTheme: Televatedbuttontheme.lightelevatedbuttontheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: outlitnebutontheme.lightoutlinebuttontheme,
    inputDecorationTheme: TtextFormField.lightinputdecorationtheme,
    chipTheme: Tchip_theme.lightChipTheme,
    checkboxTheme: checkboxtheme.lightcheckboxtheme,
  );
  static ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Poppins',
  brightness: Brightness.dark,
  primaryColor: Colors.blue,
  scaffoldBackgroundColor: Colors.black,
  textTheme: Ttexttheme.darkTextTheme,
    elevatedButtonTheme: Televatedbuttontheme.darklevatedbuttontheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    outlinedButtonTheme: outlitnebutontheme.darkoutlinebuttontheme,
    inputDecorationTheme: TtextFormField.darkinputdecorationtheme,
    chipTheme: Tchip_theme.darkChipTheme,
    checkboxTheme: checkboxtheme.darkcheckboxtheme,

  );
  }


