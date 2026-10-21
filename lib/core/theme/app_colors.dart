

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //dark theme
  static const Color background = Color(0xFF0B0B0F); //Page   background
  static const Color surface = Color(0xFF15151A); // card, container
  static const Color surfaceLight = Color(0xFF1E1E24); // card hover/selected
  static const Color border = Color(0xFF2A2A32); //divider, outline

   //Text - dark theme
    static const Color textPrimary = Color(0xFFF5F5F7); //heading , important
    static const Color textSecondary = Color(0xFFA1A1AA); //description
    static const Color textMuted = Color(0xFF6B6B75); //caption, hint

  //light theme
  static const Color lightBackground  = Color(0xFFFAFAFA); // page background- off white
  static const Color lightSurface  = Color(0xFFFFFFFF);  //card full white
  static const Color lightSurfaceLight = Color(0xFFF0F0F0);
  static const Color lightBorder  = Color(0xFFE0E0E0);

  //text dark theme
  static const Color lightTextPrimary = Color(0xFF0B0B0F); //black text
  static const Color lightTextSecondary = Color(0xFF52525B);
  static const Color lightTextMuted= Color(0xFF9CA3AF);


   //Brand - gold
   static const Color primary = Color(0xFFD4AF37); //main button/brand
    static const Color primaryDark = Color(0xFFB8941F); //button pressed
    static const Color primarySoft = Color(0x33D4AF37); //badge/chip background

   

    //status

      static const Color success = Color(0xFF4ADE80); //success message
      static const Color warning = Color(0xFFFBBF24); //warning message
      static const Color error = Color(0xFFEF4444); // error message
}