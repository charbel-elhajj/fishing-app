import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:flutter/material.dart';

final theme = ThemeData(
    useMaterial3: true,
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(iconColor: WidgetStateProperty.all(primaryColor)),
    ),
    canvasColor: Colors.white,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(
        color: blackTextColor,
      ),
      centerTitle: true,
      shadowColor: Colors.transparent,
    ),
    tabBarTheme: TabBarTheme(
      labelStyle: bodyStyle,
      unselectedLabelStyle: bodyStyle,
    ),
    dialogBackgroundColor: backgroundColor,
    dialogTheme: DialogTheme(
      backgroundColor: backgroundColor,
      contentTextStyle: bodyStyle,
      surfaceTintColor: backgroundColor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: primaryColor,
      unselectedItemColor: greyColor,
      selectedLabelStyle: headline5Style,
      unselectedLabelStyle: headline5Style,
    ),
    textTheme: TextTheme(
      displayLarge: headline1Style,
      displayMedium: headline2Style,
      displaySmall: headline3Style,
      headlineMedium: headline4Style,
      headlineSmall: headline5Style,
      bodyLarge: bodyStyle,
      bodySmall: linkStyle,
    ),
    primaryColor: primaryColor,
    focusColor: primaryActiveColor,
    disabledColor: greyColor,
    hoverColor: primaryHoverColor,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: inputFillColor,
      errorStyle: const TextStyle(fontSize: 16),
      errorBorder: buildOutlineInputBorder(errorColor),
      focusedErrorBorder: buildOutlineInputBorder(errorColor),
      focusedBorder: buildOutlineInputBorder(primaryActiveColor),
      enabledBorder: buildOutlineInputBorder(),
      disabledBorder: buildOutlineInputBorder(),
      border: buildOutlineInputBorder(),
      counterStyle: bodyStyle,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStateProperty.all(primaryHoverColor),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        textStyle: WidgetStateProperty.all(bodyStyle.copyWith(fontWeight: FontWeight.bold)),
        foregroundColor: WidgetStateProperty.all(inversePrimaryColor),
        backgroundColor: WidgetStateProperty.all(primaryColor),
        padding: WidgetStateProperty.all(const EdgeInsets.all(16.0)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              style: BorderStyle.solid,
              color: primaryColor,
            ),
          ),
        ),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 16)),
        textStyle: WidgetStateProperty.all(bodyStyle),
        backgroundColor: WidgetStateProperty.all(inversePrimaryColor),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        textStyle: WidgetStateProperty.all(bodyStyle),
        backgroundColor: WidgetStateProperty.all(inversePrimaryColor),
        surfaceTintColor: WidgetStateProperty.all(inversePrimaryColor.withOpacity(0)),
      ),
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: backgroundColor,
      error: errorColor,
      errorContainer: errorColor,
      inversePrimary: inversePrimaryColor,
    ));

OutlineInputBorder buildOutlineInputBorder([Color? color]) {
  return OutlineInputBorder(
    borderSide: color == null ? const BorderSide(style: BorderStyle.none) : buildBorderSide(color),
    borderRadius: BorderRadius.circular(12),
  );
}

BorderSide buildBorderSide(Color color) {
  return BorderSide(
    color: color,
  );
}
