// ce fichier assurera la gestion d'etat, c'est ici que nous declarerons toutes les
//variables et ferons des appels des fonctions du repository concret pour faire le lien entre la vue et le repository concret,
// c'est à dire que c'est dans ce fichier que nous allons faire les appels à l'API et ensuite retourner les données à la vue pour
//les afficher

// Mais pour ce projet on va declarer une class APP_STATE pour gerer les autres variables d'etat comme le Theme de l'application,
// la langue, etc... et dans ce fichier DetenuViewModel on va se concentrer uniquement sur la gestion de l'etat des detenus

import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/repository/detenus_repository.dart';
import 'package:app_gestion_detenus/utils/logging_service.dart';
import 'package:flutter/material.dart';

class DetenusViewModel extends ChangeNotifier {
  // Declaration de la variable MonRepository de type DetenusRepository, c'est à dire que cette variable peut contenir
  //n'importe quelle classe qui implémente l'interface DetenusRepository
  final DetenusRepository monRepository;
  final LoggingService _logger = LoggingService();

  // Constructeur de la classe detenuViewModel qui prend en paramètre une instance de DetenusRepository; ce parametre est
  // non positionnel et obligatoire,

  DetenusViewModel({required this.monRepository});

  // Declaration de la variable listeDestnus qui est une liste de DetenuModel, cette variable contiendra la liste des detenus récupérée
  //de l'API
  List<DetenuModel> listeDetenus = [];

  // declaration de la variable erreur pour la gestion des erreurs
  String? erreur;

  // Declaration d'une variable isLoading qui indique l'etat de chargement
  bool isLoading = false;

  // Methode pour récupérer la liste de tous les détenus, cette méthode est asynchrone car elle fait
  //appel à une fonction qui est asynchrone
  // void car cette méthode ne retourne rien, elle se contente de mettre à jour les variables d'etat de la classe

  Future<void> recupererTousLesDetenus() async {
    _logger.info('Récupération de la liste des détenus');
    try {
      // Avant de faire l'appel à l'API, on met isLoading à true pour indiquer que le chargement est en cours
      isLoading = true;
      notifyListeners();

      // Appel de la méthode getAllDetenus du repository concret pour récupérer la liste des détenus, cette méthode
      //est asynchrone donc on utilise await
      listeDetenus = await monRepository.getAllDetenus();
      _logger.info('${listeDetenus.length} détenus récupérés');

      // Après avoir récupéré les données, on met isLoading à false pour indiquer que le chargement est terminé
      isLoading = false;
      notifyListeners();
    } catch (e) {
      // En cas d'erreur, on stocke le message d'erreur dans la variable erreur
      _logger.error('Erreur lors de la récupération des détenus', e);
      erreur = e.toString();

      // On met isLoading à false pour indiquer que le chargement est terminé même en cas d'erreur
      isLoading = false;
      notifyListeners();
    } finally {
      // Peu importe l'evenement qui se produit, il faut mettre isLoading à false à la fin
      isLoading = false;
      notifyListeners();
    }
  }

  // On peut aussi par la suite definire les fonctionne permettant 

  // AJOUTER UN DETENU
  Future<void> ajouterDetenu(DetenuModel detenu) async {
    _logger.info("Ajout d'un nouveau détenu: ${detenu.prenomDetenu} ${detenu.nomDetenu}");
    try {
      isLoading = true;
      notifyListeners();

      await monRepository.addDetenu(detenu);
      
      // On recharge la liste après l'ajout pour afficher le nouveau détenu
      await recupererTousLesDetenus();
    } catch (e) {
      _logger.error("Erreur lors de l'ajout", e);
      erreur = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  // MODIFIER UN DETENU
  Future<void> modifierDetenu(DetenuModel detenu) async {
    _logger.info("Modification du détenu: ${detenu.identifiant}");
    try {
      isLoading = true;
      notifyListeners();

      await monRepository.updateDetenu(detenu);
      
      await recupererTousLesDetenus();
    } catch (e) {
      _logger.error("Erreur lors de la modification", e);
      erreur = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  // SUPPPRIMER UN DETENU
  Future<void> supprimerDetenu(String id) async {
    _logger.info("Suppression du détenu: $id");
    try {
      isLoading = true;
      notifyListeners();

      await monRepository.deleteDetenu(id);
      
      await recupererTousLesDetenus();
    } catch (e) {
      _logger.error("Erreur lors de la suppression", e);
      erreur = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }
}
