import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:travel_and_hotel_booking_ui/core/localization/cubit/locale_cubit.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/cubit/theme_cubit.dart';
import 'package:travel_and_hotel_booking_ui/features/home/presentation/screens/home_screen.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_spacing.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_typography.dart';


void main() {
  runApp(const AshtourApp());
}

class AshtourApp extends StatelessWidget {
  const AshtourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
         providers: [
             BlocProvider(
         create: (context) => LocaleCubit()..loadSavedLocale() ,),
         BlocProvider(create: (context) => ThemeCubit()..loadSavedTheme(),),
         ],
 
        child: BlocBuilder<LocaleCubit,Locale>(
          builder: (context,locale) {
            return BlocBuilder<ThemeCubit,ThemeMode>(
              builder: (context,themeMode) {
                return MaterialApp(
                  title: 'ASHTOUR',
                  locale: locale,
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeMode ,

                  // ── Localization setup ──

                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: const [
                    Locale('en'),
                    Locale('bn'),
                  ],
                      
                  home: const HomeScreen(),
                );
              }
            );
          }
        ),
    );
  }
}

