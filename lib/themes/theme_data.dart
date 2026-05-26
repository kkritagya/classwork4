import 'package:flutter/material.dart';

ThemeData getApplicationTheme(){
  return ThemeData(
    primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey[200],
        fontFamily: 'Montserrat Italic',
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              textStyle: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight(500),
                fontFamily: 'Montserrat Bold'
              ),
              backgroundColor: Color(0xFF5B16D0),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: .circular(50)),
            ),
          ),
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            color: Colors.yellow,
            elevation: 4,
            shadowColor: Colors.black,
            titleTextStyle: TextStyle(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          inputDecorationTheme: InputDecorationThemeData(
            filled: true
          )
        );
}