class CelluleModel {
  String identifiant;
  String nomCellule;
  int capaciteMaximale;
  List<String> detenusIds;

  CelluleModel({
    required this.identifiant,
    required this.nomCellule,
    required this.capaciteMaximale,
    this.detenusIds = const [],
  });

  bool get isFull => detenusIds.length >= capaciteMaximale;
  int get occupation => detenusIds.length;
}
