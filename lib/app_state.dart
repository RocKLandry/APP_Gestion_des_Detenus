// Ce fichier contiendra les variables qui sont globales à l'application et partout ou une variable contenue dans ce fichier sera utilisée;
//la page contenant cette variable sera rebuilder ce qui permet par exemple de REBUILDER un STATELESSWIDGET

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  // ChangeNotifier est une classe qui permet de notifier l'application d'une modification effetcuée sur un element

  // ICI _singleton n'est qu'une instance de notre application en cours d'utilisataion cette
  //variable permet de sauvegarder l'etat actuel de notre application d'ou l'instance de l'application

  // On a cree cette varibale _singleton qui est statique en l'initialisant avec le constructeur privé interne de la classe AppState,
  // ce qui signifie que cette variable contiendra l'instance de notre application
  static final AppState _singleton = AppState._internal();

  //Appel du Constructeur privé à la classe
  AppState._internal();

  // On retourne notre singleton QUI contient l'etat de notre application Ou instance de l'appli
  // factory est un constructeur qui retourne une instance deja existante de la classe, dans notre cas c'est l'instance _singleton
  factory AppState() => _singleton;

  //On va declarrer la variable ThemeChoisi qui recevra le theme que l'utilisateur choisira
  ThemeMode? themeChoisi;

  // On va declarrer la variable estConnecte qui indiquera si l'utilisateur est connecté ou pas,
  //cette variable est de type booléenne et par défaut elle est à false
  bool estConnecte = false;

  //Définition de la  Fonction update qui va notifier tous les widgets abonnés à notre instance ou observable ( _singleton de type AppState) et leur
  //demander de se rebuilder.

  // Cette fonction  update prend en paramètre une fonction de type VoidCallback qui est une fonction qui ne retourne rien,
  // Lors de l'appel de cette fonction update, on va lui passer en paramètre une fonction qui va modifier OU pas une variable d'etat de notre application,
  // et après la modification de cette variable d'etat, on va appeler la fonction notifyListeners pour rebuilder tous les widgets abonnés à notre
  //instance ou observable

  void update(VoidCallback callback) {
    
    // Cette ligne permet d'executer la fonction qui est passée en paramètre
    //lors de l'appel, fonction qui sera passée en paramètre de update est une fonction lambda "() {}" qui s'execute en effetuant aucune tache,
    callback();

    // rebuilder toutes les pages abonnées
    notifyListeners();
  }
}
