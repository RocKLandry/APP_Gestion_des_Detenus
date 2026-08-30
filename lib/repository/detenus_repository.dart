import 'package:app_gestion_detenus/models/detenu_model.dart';

//Dans ce fichier Repository Abstrait nous declarerons juste les fonctions, et c'est dans le Repository concret que nous allons 
//implementer ces fonctions 

abstract class DetenusRepository {

// Dans ce fichier on declare juste les methodes qui seront utilisées pour faire les appels à l'API.

// Cette méthode permet de récupérer la liste de tous les détenus.
Future<List<DetenuModel>> getAllDetenus();

// Cette méthode permet de récupérer les détails d'un détenu spécifique en utilisant son ID.
Future<DetenuModel> getDetenus(String id);

// Cette méthode permet d'ajouter un nouveau détenu à la base de données.
Future<void> addDetenu(DetenuModel detenu);

// Cette méthode permet de mettre à jour les informations d'un détenu existant.
Future<void> updateDetenu(DetenuModel detenu);

// Cette méthode permet de supprimer un détenu de la base de données en utilisant son ID.
Future<void> deleteDetenu(String id);

}