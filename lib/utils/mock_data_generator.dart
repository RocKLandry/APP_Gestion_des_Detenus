import 'dart:math';
import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/repository/firebase_detenus_repository.dart';

class MockDataGenerator {
  static final Random _random = Random();
  
  static final List<String> _prenoms = [
    'Amadou', 'Fatou', 'Ousmane', 'Awa', 'Mamadou', 'Aminata', 'Cheikh', 'Mariama', 
    'Ibrahima', 'Ndeye', 'Abdoulaye', 'Aissatou', 'Modou', 'Khadija', 'Fallou', 'Amina'
  ];
  
  static final List<String> _noms = [
    'Diop', 'Fall', 'Ndiaye', 'Sarr', 'Gueye', 'Seck', 'Thiam', 'Ba', 
    'Kane', 'Mbodj', 'Diallo', 'Sow', 'Tall', 'Cisse'
  ];
  
  static final List<String> _villes = ['Dakar', 'Saint-Louis', 'Thiès', 'Ziguinchor', 'Kaolack'];

  static Future<void> generer50Detenus() async {
    final repo = FirebaseDetenusRepository();

    for (int i = 0; i < 50; i++) {
      final prenom = _prenoms[_random.nextInt(_prenoms.length)];
      final nom = _noms[_random.nextInt(_noms.length)];
      final age = 18 + _random.nextInt(50); // Age between 18 and 67
      final isMale = _random.nextBool();
      
      final d = DetenuModel(
        identifiant: '', 
        prenomDetenu: prenom,
        nomDetenu: nom,
        ageDetenu: age,
        genreDetenu: isMale ? 'Masculin' : 'Féminin',
        nationalite: 'Sénégalaise',
        adresse: 'Quartier ${_random.nextInt(10)}, ${_villes[_random.nextInt(_villes.length)]}',
        telephone: '+221 7${_random.nextInt(3)} ${_random.nextInt(999)} ${_random.nextInt(9999)}',
      );
      
      await repo.addDetenu(d);
    }
  }
}
