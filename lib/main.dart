// Importation de tous les packages et fichiers nécessaires pour le bon fonctionnement de notre application
import 'package:app_gestion_detenus/app_state.dart';
import 'package:app_gestion_detenus/repository/firebase_detenus_repository.dart';
import 'package:app_gestion_detenus/utils/error_handler.dart';
import 'package:app_gestion_detenus/utils/routeur.dart';
import 'package:app_gestion_detenus/utils/theme_perso.dart';
import 'package:app_gestion_detenus/views_models/auth_view_model.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configuration de la gestion d'erreurs globale
  // Cela améliore la robustesse de l'application
  FlutterError.onError = ErrorHandler().handleFlutterError;
  PlatformDispatcher.instance.onError = (error, stack) {
    ErrorHandler().handleAsyncError(error, stack);
    return true;
  };

  await Firebase.initializeApp();
  
  // Injection de dépendances : Création des instances des ViewModels et repositories
  // Cela respecte le principe de Dependency Inversion (D de SOLID)
  final detenusRepository = FirebaseDetenusRepository();
  final detenusViewModel = DetenusViewModel(monRepository: detenusRepository);
  final authViewModel = AuthViewModel();
  final appState = AppState();

  runApp(
    // Utilisation de MultiProvider pour gérer plusieurs états partagés
    // Cela permet une meilleure séparation des responsabilités et facilite les tests
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: appState),
        ChangeNotifierProvider<AuthViewModel>.value(value: authViewModel),
        ChangeNotifierProvider<DetenusViewModel>.value(value: detenusViewModel),
      ],
      child: const Monapplication(),
    ),
  );
}

class Monapplication extends StatelessWidget {
  const Monapplication({super.key});

  @override
  Widget build(BuildContext context) {
    // Cette phrase nous permet de verifier si les pages abonnées au provider ont été rebuildées
    print("Construction de l'application");

    // cette instruction  permet d'abonner notre page ou WIDGET à l'AppState pour effetuer un REBUILD global
    // En occurence c'est MaterialApp qu'on a abonné à AppState C'est très IMPORTANT
    context.watch<AppState>();

    // Dans materialApp on definit tous les parametres globaux de notre application
    return MaterialApp(
      // On supprime la banniere indiquant que nous sommes en mode debogage
      debugShowCheckedModeBanner: false,

      // definition de la route initiale de nontre application
      initialRoute: Routeur.routeInitiale,

      // Utilisation de onGenerateRoute pour des routes dynamiques
      // Cela permet une meilleure flexibilité et respecte les principes SOLID
      onGenerateRoute: Routeur.onGenerateRoute,

      // Definition des parametres de langues pour l'internationalisation de l'application
      // langue initiale francais de FRANCE, les autres langue c'est dans le fichier pubspec.yaml
      // qu'il faut les importer
      locale: const Locale("fr", "FR"),
      supportedLocales: const [Locale("fr", "FR"), Locale("en", "US")],

      // Pour la gestion de l'affichage des elements dn fonction de la langue à utiliser
      localizationsDelegates: const [
        GlobalWidgetsLocalizations
            .delegate, // Gestion Orientation des elements Gauche à droite ou Inversement
        GlobalMaterialLocalizations
            .delegate, // Gestion Orientation des elements selon la langue Gauche à droite ou Inversement
        GlobalCupertinoLocalizations
            .delegate, // Gestion Orientation des elements pour IOS
      ],

      // Nous allons configurer les themes de notre papplication
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      // La selection du Theme par defaut OU bien on pourra mettre un theme qu'on a configuré( clair ou sombre)
      // On met AppState().themeChoisi??   les ?? signifiant que la variable peu etre nulle et si c'est le cas,
      // on prends la valeur du themeMode system
      // Cependant lorsque l'utilisateur clique sur un bouton et choisi un Theme, alors le theme 
      // choisi est affecté à la varaible  AppState().themeChoisi Defini dans le Provider
      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}

