import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
 // Open Sans H1, size 32, line height 40, letter spacing 0%
  static TextStyle h1() => GoogleFonts.notoSansThai(
        fontSize: 32,
        height: 1.25, // 40 / 32
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
      );

  static TextStyle h1Bold() => GoogleFonts.notoSansThai(
        fontSize: 32,
        height: 1.25, // 40 / 32
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
      );
      
  // Open Sans H2, size 24, line height 32, letter spacing 0%
  static TextStyle h2() => GoogleFonts.notoSansThai(
        fontSize: 24,
        height: 1.33, // 32 / 24
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
      );

  static TextStyle h2Bold() => GoogleFonts.notoSansThai(
        fontSize: 24,
        height: 1.33, // 32 / 24
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
      );
  
  // Open Sans H3, size 20, line height 28, letter spacing 0%
  static TextStyle h3() => GoogleFonts.notoSansThai(
        fontSize: 20,
        height: 1.4, // 28 / 20
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
      );

  static TextStyle h3Bold() => GoogleFonts.notoSansThai(
        fontSize: 20,
        height: 1.4, // 28 / 20
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
      );
      
  // Open Sans Regular, size 16, line height 24, letter spacing 0%
  static TextStyle body() => GoogleFonts.notoSansThai(
        fontSize: 16,
        height: 1.5, // 24 / 16
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
      );

  static TextStyle bodyBold() => GoogleFonts.notoSansThai(
        fontSize: 16,
        height: 1.5, // 24 / 16
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
      );

  // Open Sans semi, size 14, line height 22, letter spacing 0%
  static TextStyle semi() => GoogleFonts.notoSansThai(
    fontSize: 14,
    height: 1.57, // 22 / 14
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
  );

  static TextStyle semiBold() => GoogleFonts.notoSansThai(
    fontSize: 14,
    height: 1.57, // 22 / 14
    letterSpacing: 0,
    fontWeight: FontWeight.w700,
  );
  
  // Open Sans tiny, size 12, line height 20, letter spacing 0%
  static TextStyle tiny() => GoogleFonts.notoSansThai(
    fontSize: 12,
    height: 1.67, // 20 / 12
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
  );
  
  static TextStyle tinyBold() => GoogleFonts.notoSansThai(
    fontSize: 12,
    height: 1.67, // 20 / 12
    letterSpacing: 0,
    fontWeight: FontWeight.w700,
  );
  
}