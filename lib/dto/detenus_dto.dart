class DetenusDto {
  //attributs identiques à ceux de la BD ou l'API
  final int id;
  final String firstName;
  final String lastName;
  final int age;
  final String gender;

  // Constructeur de la classe DetenusDto avec les attribus publics et des paramètres nommés
  DetenusDto({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
  });

  // Methode FromJson pour convertir les données JSON en une instance de DetenusDto
  // Ici les données à Gauche sont les attributs de notre classe DetenusDto 
  //et à Droite ce sont les attibuts de l'API ou la BD de Type Map<String, dynamic>
  factory DetenusDto.fromJson(Map<String, dynamic> json) {
    return DetenusDto(
      id: json['id'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      age: json['age'] as int,
      gender: json['gender'] as String,
    );
  }

  // Methode toJson pour convertir une instance de DetenusDto en un format JSON et envoyer les données à la BD ou l'API
  // Ici les données à Gauche sont les attributs de l'API ou la BD et à Droite ce sont les
  //attibuts de l'objet DetenusDto
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'gender': gender,
    };
  }
}
