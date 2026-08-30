import 'package:app_gestion_detenus/utils/logging_service.dart';
import 'package:flutter/material.dart';

// Service de gestion d'erreurs globales
// Respecte le principe Single Responsibility : centralisation de la gestion d'erreurs
class ErrorHandler {
  static final ErrorHandler _instance = ErrorHandler._internal();
  final LoggingService _logger = LoggingService();

  factory ErrorHandler() {
    return _instance;
  }

  ErrorHandler._internal();

  // Gestion des erreurs Flutter
  void handleFlutterError(FlutterErrorDetails details) {
    _logger.error(
      'Erreur Flutter: ${details.exception}',
      details.exception,
      details.stack,
    );
  }

  // Gestion des erreurs asynchrones
  void handleAsyncError(Object error, StackTrace stackTrace) {
    _logger.error('Erreur asynchrone', error, stackTrace);
  }

  // Affichage d'une erreur à l'utilisateur
  void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  // Gestion des erreurs HTTP/Firebase
  String getErrorMessage(dynamic error) {
    if (error is String) {
      return error;
    }
    // Personnaliser les messages d'erreur selon le type
    return 'Une erreur inattendue s\'est produite';
  }
}