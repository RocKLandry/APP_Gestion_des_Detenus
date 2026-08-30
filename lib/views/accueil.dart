import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/app_state.dart';
import 'package:app_gestion_detenus/views/settings_page.dart';
import 'package:app_gestion_detenus/views/detenus_list_page.dart';
import 'package:app_gestion_detenus/views/visites/visites_global_page.dart';
import 'package:app_gestion_detenus/views/dossier_medical/medical_global_page.dart';
import 'package:app_gestion_detenus/views/cellules/cellules_list_page.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DetenusListPage(),
    const VisitesGlobalPage(),
    const MedicalGlobalPage(),
    const CellulesListPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des Détenus"),
        actions: [
          IconButton(
            onPressed: () {
              AppState().themeChoisi = ThemeMode.light;
              AppState().update(() {});
            },
            icon: const Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: const Icon(Icons.dark_mode),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Détenus'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Visites'),
          BottomNavigationBarItem(icon: Icon(Icons.local_hospital), label: 'Médical'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Cellules'),
        ],
      ),
    );
  }
}
