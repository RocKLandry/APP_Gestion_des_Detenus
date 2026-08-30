import 'package:app_gestion_detenus/app_state.dart';
import 'package:app_gestion_detenus/views_models/auth_view_model.dart';
import 'package:app_gestion_detenus/utils/mock_data_generator.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final AuthViewModel _authViewModel = AuthViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: ListView(
        children: [
          // Section Thème
          const ListTile(
            title: Text(
              'Apparence',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.light_mode),
            title: const Text('Mode clair'),
            trailing: Radio<ThemeMode>(
              value: ThemeMode.light,
              groupValue: AppState().themeChoisi,
              onChanged: (value) {
                AppState().themeChoisi = value;
                AppState().update(() {});
                setState(() {});
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text('Mode sombre'),
            trailing: Radio<ThemeMode>(
              value: ThemeMode.dark,
              groupValue: AppState().themeChoisi,
              onChanged: (value) {
                AppState().themeChoisi = value;
                AppState().update(() {});
                setState(() {});
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings_system_daydream),
            title: const Text('Système'),
            trailing: Radio<ThemeMode>(
              value: ThemeMode.system,
              groupValue: AppState().themeChoisi,
              onChanged: (value) {
                AppState().themeChoisi = value;
                AppState().update(() {});
                setState(() {});
              },
            ),
          ),
          const Divider(),

          // Section Compte
          const ListTile(
            title: Text(
              'Compte',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.account_circle),
            title: const Text('Profil utilisateur'),
            subtitle: Text(_authViewModel.currentUser?.email ?? 'Non connecté'),
            onTap: () {
              // TODO: Naviguer vers la page de profil
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Déconnexion'),
            onTap: () async {
              await _authViewModel.signOut();
              if (mounted) {
                Navigator.of(context).pushReplacementNamed('/auth');
              }
            },
          ),
          const Divider(),

          // Section Développement
          const ListTile(
            title: Text(
              'Outils de Développement',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.bug_report),
            title: const Text('Générer 50 détenus de test'),
            onTap: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Génération en cours, veuillez patienter...')),
              );
              await MockDataGenerator.generer50Detenus();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('50 détenus générés avec succès !')),
                );
              }
            },
          ),
          const Divider(),

          // Section Application
          const ListTile(
            title: Text(
              'Application',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('À propos'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Gestion des Détenus',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2024 Votre Société',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Politique de confidentialité'),
            onTap: () {
              // TODO: Ouvrir la page de politique de confidentialité
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Aide'),
            onTap: () {
              // TODO: Ouvrir la page d'aide
            },
          ),
        ],
      ),
    );
  }
}