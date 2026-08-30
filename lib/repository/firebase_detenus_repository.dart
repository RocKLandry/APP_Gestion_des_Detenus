import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/repository/detenus_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseDetenusRepository implements DetenusRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'detenus';

  @override
  Future<List<DetenuModel>> getAllDetenus() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return DetenuModel.fromMap(data, doc.id);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des détenus: $e');
    }
  }

  @override
  Future<DetenuModel> getDetenus(String id) async {
    try {
      DocumentSnapshot doc = await _firestore.collection(_collection).doc(id).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return DetenuModel.fromMap(data, doc.id);
      } else {
        throw Exception('Détenu non trouvé');
      }
    } catch (e) {
      throw Exception('Erreur lors de la récupération du détenu: $e');
    }
  }

  @override
  Future<void> addDetenu(DetenuModel detenu) async {
    try {
      await _firestore.collection(_collection).add(detenu.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout du détenu: $e');
    }
  }

  @override
  Future<void> updateDetenu(DetenuModel detenu) async {
    try {
      await _firestore.collection(_collection).doc(detenu.identifiant).update(detenu.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du détenu: $e');
    }
  }

  @override
  Future<void> deleteDetenu(String id) async {
    try {
      await _firestore.collection(_collection).doc(id).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression du détenu: $e');
    }
  }
}