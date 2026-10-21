import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit():super(ThemeMode.dark);

  Future<void>loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeMode = prefs.getString('theme_mode');
    if(themeMode != null){
      emit(themeMode == "dark" ? ThemeMode.dark:ThemeMode.light);
    }
  }

  Future<void>toggleTheme() async {
    final newMode = state == ThemeMode.dark? ThemeMode.light : ThemeMode.dark;
    final prefs = await SharedPreferences.getInstance();
   await prefs.setString('theme_mode', newMode == ThemeMode.dark? 'dark': 'light');
    emit(newMode);
  }
}