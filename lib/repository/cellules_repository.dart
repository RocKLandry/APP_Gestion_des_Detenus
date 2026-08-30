import 'package:app_gestion_detenus/models/cellule_model.dart';
abstract class CellulesRepository {
  Future<List<CelluleModel>> getAllCellules();
  Future<void> updateCellule(CelluleModel cellule);
  Future<void> addCellule(CelluleModel cellule);
}
