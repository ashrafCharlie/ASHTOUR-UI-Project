import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale>{
  LocaleCubit():super(Locale('en'));

  Future<void> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('language_code');

    if(langCode != null){
      emit(Locale(langCode));
    }
  }

  Future<void> changeLocale( String langCode) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', langCode);
    emit(Locale(langCode));
  }
}