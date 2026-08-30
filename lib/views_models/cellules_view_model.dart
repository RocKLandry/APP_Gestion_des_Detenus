import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/cellule_model.dart';
import 'package:app_gestion_detenus/repository/cellules_repository.dart';

class CellulesViewModel extends ChangeNotifier {
  final CellulesRepository repository;
  
  List<CelluleModel> listeCellules = [];
  bool isLoading = false;
  String? erreur;

  CellulesViewModel({required this.repository});

  Future<void> chargerCellules() async {
    isLoading = true;
    erreur = null;
    notifyListeners();

    try {
      listeCellules = await repository.getAllCellules();
      if (listeCellules.isEmpty) {
        // Initialize mock cells on first run if database is empty
        final mocks = [
          CelluleModel(identifiant: 'c1', nomCellule: 'Bloc A - 01', capaciteMaximale: 4),
          CelluleModel(identifiant: 'c2', nomCellule: 'Bloc A - 02', capaciteMaximale: 2),
          CelluleModel(identifiant: 'c3', nomCellule: 'Bloc B - 01', capaciteMaximale: 6),
          CelluleModel(identifiant: 'c4', nomCellule: 'Isolement 1', capaciteMaximale: 1),
        ];
        for (var m in mocks) {
          await repository.addCellule(m);
        }
        listeCellules = await repository.getAllCellules();
      }
    } catch (e) {
      erreur = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> affecterDetenu(String celluleId, String detenuId) async {
    final index = listeCellules.indexWhere((c) => c.identifiant == celluleId);
    if (index != -1 && !listeCellules[index].isFull) {
      // Remove from any other cell first
      for (var cell in listeCellules) {
        if (cell.detenusIds.contains(detenuId)) {
          cell.detenusIds.remove(detenuId);
          await repository.updateCellule(cell);
        }
      }

      listeCellules[index].detenusIds.add(detenuId);
      await repository.updateCellule(listeCellules[index]);
      notifyListeners();
    }
  }

  Future<void> retirerDetenu(String celluleId, String detenuId) async {
    final index = listeCellules.indexWhere((c) => c.identifiant == celluleId);
    if (index != -1) {
      listeCellules[index].detenusIds.remove(detenuId);
      await repository.updateCellule(listeCellules[index]);
      notifyListeners();
    }
  }
}
