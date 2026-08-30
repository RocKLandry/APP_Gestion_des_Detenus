import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app_gestion_detenus/models/cellule_model.dart';
import 'package:app_gestion_detenus/repository/cellules_repository.dart';

class FirebaseCellulesRepository implements CellulesRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<CelluleModel>> getAllCellules() async {
    final snapshot = await _firestore.collection('cellules').get();
    return snapshot.docs.map((doc) => _fromMap(doc.data(), doc.id)).toList();
  }

  @override
  Future<void> updateCellule(CelluleModel cellule) async {
    await _firestore.collection('cellules').doc(cellule.identifiant).update(_toMap(cellule));
  }

  @override
  Future<void> addCellule(CelluleModel cellule) async {
    if (cellule.identifiant.isEmpty) {
      final docRef = _firestore.collection('cellules').doc();
      cellule.identifiant = docRef.id;
      await docRef.set(_toMap(cellule));
    } else {
      await _firestore.collection('cellules').doc(cellule.identifiant).set(_toMap(cellule));
    }
  }

  Map<String, dynamic> _toMap(CelluleModel c) {
    return {
      'nomCellule': c.nomCellule,
      'capaciteMaximale': c.capaciteMaximale,
      'detenusIds': c.detenusIds,
    };
  }

  CelluleModel _fromMap(Map<String, dynamic> map, String id) {
    return CelluleModel(
      identifiant: id,
      nomCellule: map['nomCellule'] ?? '',
      capaciteMaximale: map['capaciteMaximale'] ?? 0,
      detenusIds: List<String>.from(map['detenusIds'] ?? []),
    );
  }
}
