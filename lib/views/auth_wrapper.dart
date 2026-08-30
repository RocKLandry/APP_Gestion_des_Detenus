import 'package:app_gestion_detenus/views/accueil.dart';
import 'package:app_gestion_detenus/views/auth_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData) {
          // Utilisateur connecté, afficher la page d'accueil
          return const PageAccueil();
        } else {
          // Utilisateur non connecté, afficher la page d'authentification
          return const AuthPage();
        }
      },
    );
  }
}