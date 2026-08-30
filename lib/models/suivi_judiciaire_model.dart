class SuiviJudiciaireModel {
  String id;
  String detenuId;
  String dateDerniereAudience;
  String dateProchaineAudience;
  String typePeine;
  int dureePeineMois;
  String dateLiberationPrevue;

  SuiviJudiciaireModel({
    required this.id,
    required this.detenuId,
    this.dateDerniereAudience = '',
    this.dateProchaineAudience = '',
    this.typePeine = '',
    this.dureePeineMois = 0,
    this.dateLiberationPrevue = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'detenuId': detenuId,
      'dateDerniereAudience': dateDerniereAudience,
      'dateProchaineAudience': dateProchaineAudience,
      'typePeine': typePeine,
      'dureePeineMois': dureePeineMois,
      'dateLiberationPrevue': dateLiberationPrevue,
    };
  }

  factory SuiviJudiciaireModel.fromMap(Map<String, dynamic> map, String documentId) {
    return SuiviJudiciaireModel(
      id: documentId,
      detenuId: map['detenuId'] ?? '',
      dateDerniereAudience: map['dateDerniereAudience'] ?? '',
      dateProchaineAudience: map['dateProchaineAudience'] ?? '',
      typePeine: map['typePeine'] ?? '',
      dureePeineMois: map['dureePeineMois']?.toInt() ?? 0,
      dateLiberationPrevue: map['dateLiberationPrevue'] ?? '',
    );
  }
}
