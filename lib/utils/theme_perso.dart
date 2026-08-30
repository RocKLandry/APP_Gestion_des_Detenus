import 'package:flutter/material.dart';

abstract class ThemePerso {
  static final ThemeData modeClair = ThemeData
  (
    // ColorScheme est le schema des couleurs que nous utiliserons
    //seedColor est une couleur de Principale que nous definissons et flutter va se baser sur cette couleur pour generre
    //un Schema de couleur
    colorScheme: ColorScheme.fromSeed
    (
      seedColor: Colors.blue,

      // brightness est la luminosité cette proprité permet aux ecriture de passer en blanc quand on est en mode
      //sombre et en noir quand on est en mode clair  Là on a definit le mode Clair
      brightness: Brightness.light,
    ),

    useMaterial3: true,

    //Nous allons definir les couleurs de l'AppBar
    appBarTheme: AppBarTheme(
    // Couleur de l'arrier plan ou de l'AppBar
    backgroundColor: const Color(0xFF1976D2), // Bleu classique
    // Couleur des ecritures de l'AppBar
    foregroundColor: Colors.white,

    // On centre le titre de l'AppBar
    centerTitle: true,
    ),
  );


// Mode Sombre

  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed
    (
      seedColor: Colors.lightBlue,

      // Luminotsité permet de définitir le mode sombre ou le clair  Là on l'a mis à Dark
      brightness: Brightness.dark,
    ),

    useMaterial3: true,

    //Nous allons definir les couleurs de l'AppBar
    appBarTheme: AppBarTheme
    (
      // Couleur de l'arrier plan ou de l'AppBar
      backgroundColor: const Color(0xFF0D47A1), // Bleu foncé
      // Couleur des ecritures de l'AppBar
      foregroundColor: Colors.white,

      // On centre le titre de l'AppBar
      centerTitle: true,
    ),
  );
}
