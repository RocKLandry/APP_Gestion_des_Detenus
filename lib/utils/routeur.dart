import 'package:app_gestion_detenus/views/accueil.dart';
import 'package:app_gestion_detenus/views/auth_page.dart';
import 'package:app_gestion_detenus/views/auth_wrapper.dart';
import 'package:app_gestion_detenus/views/cellule.dart';
import 'package:app_gestion_detenus/models/cellule_model.dart';
import 'package:app_gestion_detenus/views/settings_page.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/";

  // Définition des noms des routes pour une meilleure maintenabilité
  static const String authWrapper = "/";
  static const String auth = "/auth";
  static const String home = "/home";
  static const String cellule = "/cellule";
  static const String settings = "/settings";

  // Utilisation de onGenerateRoute pour des routes dynamiques
  // Cela permet de passer des paramètres aux routes et respecte le principe Open/Closed
  static Route<dynamic>? onGenerateRoute(RouteSettings routeSettings) {
    final routeName = routeSettings.name;
    if (routeName == authWrapper) {
      return MaterialPageRoute(builder: (_) => const AuthWrapper());
    } else if (routeName == auth) {
      return MaterialPageRoute(builder: (_) => const AuthPage());
    } else if (routeName == home) {
      return MaterialPageRoute(builder: (_) => const PageAccueil());
    } else if (routeName == cellule) {
      // Exemple de route avec paramètres
      final args = routeSettings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => Cellule(
          cellule: args?['cellule'] ?? CelluleModel(identifiant: '?', nomCellule: 'Inconnu', capaciteMaximale: 0),
        ),
      );
    } else if (routeName == settings) {
      return MaterialPageRoute(builder: (_) => const SettingsPage());
    } else {
      // Route inconnue - redirection vers la page d'accueil
      return MaterialPageRoute(builder: (_) => const AuthWrapper());
    }
  }
}
