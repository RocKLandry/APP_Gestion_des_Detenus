import 'package:app_gestion_detenus/repository/auth_repository.dart';
import 'package:app_gestion_detenus/utils/logging_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();
  final LoggingService _logger = LoggingService();

  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Écouter les changements d'état d'authentification
  Stream<User?> get authStateChanges => _authRepository.authStateChanges;

  // Connexion avec email et mot de passe
  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    _logger.info('Tentative de connexion pour l\'email: $email');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentUser = await _authRepository.signInWithEmailAndPassword(email, password);
      _logger.info('Connexion réussie pour l\'utilisateur: ${_currentUser?.email}');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _logger.error('Erreur de connexion', e);
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Inscription avec email et mot de passe
  Future<bool> createUserWithEmailAndPassword(String email, String password) async {
    _logger.info('Tentative d\'inscription pour l\'email: $email');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentUser = await _authRepository.createUserWithEmailAndPassword(email, password);
      _logger.info('Inscription réussie pour l\'utilisateur: ${_currentUser?.email}');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _logger.error('Erreur d\'inscription', e);
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Connexion avec Google
  Future<bool> signInWithGoogle() async {
    _logger.info('Tentative de connexion avec Google');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentUser = await _authRepository.signInWithGoogle();
      
      if (_currentUser == null) {
        _logger.info('Connexion Google annulée par l\'utilisateur');
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _logger.info('Connexion Google réussie: ${_currentUser?.email}');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _logger.error('Erreur de connexion Google', e);
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Déconnexion
  Future<void> signOut() async {
    _logger.info('Déconnexion de l\'utilisateur: ${_currentUser?.email}');
    await _authRepository.signOut();
    _currentUser = null;
    notifyListeners();
  }
}