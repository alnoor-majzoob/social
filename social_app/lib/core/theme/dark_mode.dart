import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData.from(
  useMaterial3: true,
  colorScheme:
      ColorScheme.fromSeed(brightness: Brightness.dark, seedColor: Colors.indigo

              //const Color(0xFF8383f7),
              )
          .copyWith(
              // primary: const Color(0xFF8383f7),
              // surface: const Color(0xFFf4f4f6),
              ),
).copyWith(
  inputDecorationTheme: InputDecorationTheme(
    // hintStyle: const TextStyle(
    //   color: Color(0xFFf4f4f6),
    // ),
    enabledBorder: const UnderlineInputBorder(
        // borderSide: BorderSide(
        //   color: Color(0xFFf4f4f6),
        // ),
        ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(
        color: const Color(0xFFf4f4f6).withOpacity(0.5),
      ),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      // backgroundColor: const Color(0xFFf4f4f6),
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(35),
      ),
      elevation: 0,
      sizeConstraints: const BoxConstraints(minWidth: 70, minHeight: 50)),
);
