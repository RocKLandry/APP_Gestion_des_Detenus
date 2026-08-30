class DetenuModel {
  final String identifiant;
  String prenomDetenu;   
  String nomDetenu;
  int ageDetenu;
  String genreDetenu;

  // Nouveaux champs
  String dateNaissance;
  String nationalite;
  String antecedentsMedicaux;
  String telephone;
  String adresse;
  String contactUrgenceNom;
  String contactUrgenceTelephone;
  String contactUrgenceLien;
  String avocatNom;
  String avocatTelephone;
  List<String> prochesAutorises;

  DetenuModel({
    required this.identifiant,
    required this.prenomDetenu,
    required this.nomDetenu,
    required this.ageDetenu,
    required this.genreDetenu,
    this.dateNaissance = '',
    this.nationalite = '',
    this.antecedentsMedicaux = '',
    this.telephone = '',
    this.adresse = '',
    this.contactUrgenceNom = '',
    this.contactUrgenceTelephone = '',
    this.contactUrgenceLien = '',
    this.avocatNom = '',
    this.avocatTelephone = '',
    this.prochesAutorises = const [],
  });

  // Pour Firebase
  Map<String, dynamic> toMap() {
    return {
      'identifiant': identifiant,
      'prenomDetenu': prenomDetenu,
      'nomDetenu': nomDetenu,
      'ageDetenu': ageDetenu,
      'genreDetenu': genreDetenu,
      'dateNaissance': dateNaissance,
      'nationalite': nationalite,
      'antecedentsMedicaux': antecedentsMedicaux,
      'telephone': telephone,
      'adresse': adresse,
      'contactUrgenceNom': contactUrgenceNom,
      'contactUrgenceTelephone': contactUrgenceTelephone,
      'contactUrgenceLien': contactUrgenceLien,
      'avocatNom': avocatNom,
      'avocatTelephone': avocatTelephone,
      'prochesAutorises': prochesAutorises,
    };
  }

  factory DetenuModel.fromMap(Map<String, dynamic> map, String documentId) {
    return DetenuModel(
      identifiant: documentId,
      prenomDetenu: map['prenomDetenu'] ?? '',
      nomDetenu: map['nomDetenu'] ?? '',
      ageDetenu: map['ageDetenu']?.toInt() ?? 0,
      genreDetenu: map['genreDetenu'] ?? '',
      dateNaissance: map['dateNaissance'] ?? '',
      nationalite: map['nationalite'] ?? '',
      antecedentsMedicaux: map['antecedentsMedicaux'] ?? '',
      telephone: map['telephone'] ?? '',
      adresse: map['adresse'] ?? '',
      contactUrgenceNom: map['contactUrgenceNom'] ?? '',
      contactUrgenceTelephone: map['contactUrgenceTelephone'] ?? '',
      contactUrgenceLien: map['contactUrgenceLien'] ?? '',
      avocatNom: map['avocatNom'] ?? '',
      avocatTelephone: map['avocatTelephone'] ?? '',
      prochesAutorises: List<String>.from(map['prochesAutorises'] ?? []),
    );
  }

  // Compatibilité avec d'anciennes méthodes si utilisées
  void modifierPrenomDetenu(String nouveauPrenom) {
    prenomDetenu = nouveauPrenom;
  }
  
  void modifierNomDetenu(String nouveauNom) {
    nomDetenu = nouveauNom;
  }
}
