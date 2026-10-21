// Theme can be use by 2 ways
//1: Theme.of(context) - for material widget/auto styling - appbar,scaffold,elevatedbutton,textfield,card
//2: style: AppTypography.h1 -  direct  in  custom  widget  -  container, text, row  etc


import 'package:flutter/material.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_colors.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_radius.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_typography.dart';

class AppTheme {
    AppTheme._();

    static  ThemeData get dark {
        return ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.background,

            //color schema - material widgets get colors from here..
            colorScheme: const ColorScheme.dark(
                primary: AppColors.primary,
                onPrimary: AppColors.background,
                surface: AppColors.surface,
                onSurface: AppColors.textPrimary,
                error: AppColors.error,
                onError: AppColors.textPrimary,
            ),


            //text theme
            textTheme: TextTheme(
                displayLarge: AppTypography.display,
                headlineLarge: AppTypography.h1,
                headlineMedium: AppTypography.h2,
                titleLarge: AppTypography.h3,
                bodyLarge: AppTypography.bodyLarge,
                bodyMedium: AppTypography.body,
                bodySmall: AppTypography.bodySmall,
                labelLarge: AppTypography.label,
                labelSmall: AppTypography.caption,
            ),

            //AppBar 
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: false,
              iconTheme: IconThemeData(color: AppColors.textPrimary),
              titleTextStyle: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),


            //Card
            cardTheme: CardThemeData(
              color: AppColors.surface,
              elevation: 0,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              )
            ),


            //divider
            dividerTheme: const DividerThemeData(
              color: AppColors.border,
              thickness: 1,
              space: 1,
            ),


            //input
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              hintStyle: AppTypography.body.copyWith(
                color: AppColors.textMuted,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),

            ),

        );
    }

}