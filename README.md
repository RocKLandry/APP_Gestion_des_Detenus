# Application de Gestion des Détenus

## Description du Projet

Cette application Flutter permet de gérer une liste de détenus dans un établissement pénitentiaire. Elle utilise l'architecture MVVM (Model-View-ViewModel) pour une séparation claire des responsabilités, Firebase pour le backend (authentification et base de données), et respecte les principes SOLID pour un code maintenable et extensible.

## Architecture MVVM

### Modèles (Models)
- **DetenuModel** : Représente un détenu avec ses propriétés (nom, prénom, âge, genre, identifiant)
- Définit les règles métier et validations

### Vues (Views)
- **AuthPage** : Page de connexion/inscription
- **PageAccueil** : Liste des détenus
- **SettingsPage** : Paramètres de l'application
- **AuthWrapper** : Gestion automatique de l'authentification

### ViewModels
- **AuthViewModel** : Gestion de l'état d'authentification
- **DetenusViewModel** : Gestion de l'état des données des détenus
- **AppState** : État global de l'application (thème, etc.)

### Repository Pattern
- **DetenusRepository** (interface) : Définit les opérations CRUD
- **FirebaseDetenusRepository** : Implémentation concrète avec Firestore
- **AuthRepository** : Gestion de l'authentification Firebase

## Principes SOLID Respectés

### S - Single Responsibility Principle
Chaque classe a une responsabilité unique :
- Les ViewModels gèrent uniquement l'état de leur domaine
- Les Repositories gèrent uniquement l'accès aux données
- Les Services (Logging, ErrorHandler) ont des responsabilités spécifiques

### O - Open/Closed Principle
Le code est ouvert à l'extension mais fermé à la modification :
- Nouvelles implémentations de repository peuvent être ajoutées sans modifier l'existant
- Routes dynamiques permettent d'ajouter de nouvelles pages facilement

### L - Liskov Substitution Principle
Les sous-classes peuvent remplacer leurs classes parentes :
- Toute implémentation de DetenusRepository peut être utilisée à la place de l'interface

### I - Interface Segregation Principle
Les interfaces sont spécifiques à leur domaine :
- DetenusRepository ne contient que les méthodes nécessaires pour les détenus
- AuthRepository gère uniquement l'authentification

### D - Dependency Inversion Principle
Le code dépend d'abstractions, pas de concret :
- Les ViewModels dépendent d'interfaces (DetenusRepository), pas d'implémentations concrètes
- Injection de dépendances dans main.dart

## Fonctionnalités

### Authentification
- Connexion/Inscription avec email et mot de passe
- Préparation pour connexion Google, Apple, téléphone
- Gestion automatique de l'état de connexion

### Gestion des Détenus
- Affichage de la liste des détenus depuis Firestore
- Interface utilisateur moderne avec Material Design
- Gestion des états de chargement et d'erreur

### Paramètres
- Changement de thème (clair/sombre/système)
- Informations sur l'application
- Déconnexion

## Technologies Utilisées

- **Flutter** : Framework UI cross-platform
- **Firebase** :
  - Authentication : Gestion des utilisateurs
  - Firestore : Base de données NoSQL
- **Provider** : Gestion d'état avec MultiProvider
- **Logger** : Service de logging structuré
- **Routes dynamiques** : Navigation flexible

## Services Utilitaires

### LoggingService
- Logging centralisé avec différents niveaux (debug, info, warning, error)
- Formatage amélioré pour le débogage
- Utilisé dans tous les ViewModels pour tracer les opérations

### ErrorHandler
- Gestion globale des erreurs Flutter
- Gestion des erreurs asynchrones
- Affichage d'erreurs utilisateur-friendly via SnackBar

## Configuration Firebase

1. Créer un projet Firebase Console
2. Activer Authentication (Email/Password)
3. Activer Firestore Database
4. Télécharger les fichiers de configuration :
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`

## Structure du Projet

```
lib/
├── models/
│   └── detenu_model.dart
├── views/
│   ├── accueil.dart
│   ├── auth_page.dart
│   ├── auth_wrapper.dart
│   ├── settings_page.dart
│   └── cellule.dart
├── views_models/
│   ├── auth_view_model.dart
│   ├── detenus_view_model.dart
│   └── app_state.dart
├── repository/
│   ├── detenus_repository.dart
│   ├── firebase_detenus_repository.dart
│   └── auth_repository.dart
├── utils/
│   ├── routeur.dart
│   ├── theme_perso.dart
│   ├── logging_service.dart
│   └── error_handler.dart
├── component/
│   └── drawer_perso.dart
├── dto/
│   └── detenus_dto.dart
└── main.dart
```

## Points Forts pour l'Évaluation

1. **Architecture propre** : Séparation claire des couches
2. **Respect des principes SOLID** : Code maintenable et extensible
3. **Gestion d'état moderne** : Provider avec MultiProvider
4. **Authentification sécurisée** : Firebase Auth
5. **Base de données cloud** : Firestore pour la persistance
6. **Routes dynamiques** : Flexibilité de navigation
7. **Logging et gestion d'erreurs** : Robustesse et débogage facilité
8. **Injection de dépendances** : Testabilité et modularité
9. **Interface utilisateur** : Material Design, thèmes, internationalisation

Cette architecture permet une évolution facile du projet et facilite les tests unitaires et d'intégration.
