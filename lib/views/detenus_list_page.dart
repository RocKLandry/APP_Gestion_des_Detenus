import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/repository/firebase_detenus_repository.dart';
import 'package:app_gestion_detenus/views/detenu_details_page.dart';
import 'package:app_gestion_detenus/views/add_detenu_page.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';
import 'package:flutter/material.dart';

class DetenusListPage extends StatefulWidget {
  const DetenusListPage({super.key});

  @override
  State<DetenusListPage> createState() => _DetenusListPageState();
}

class _DetenusListPageState extends State<DetenusListPage> {
  late DetenusViewModel _dvm;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _dvm = DetenusViewModel(monRepository: FirebaseDetenusRepository());
    _recupereDetenus();
  }

  Future<void> _recupereDetenus() async {
    setState(() {});
    await _dvm.recupererTousLesDetenus();
    setState(() {});
  }

  void _ajouterDetenuTest() async {
    final nouveauDetenu = DetenuModel(
      identifiant: '',
      prenomDetenu: 'Jean',
      nomDetenu: 'Dupont',
      ageDetenu: 35,
      genreDetenu: 'Masculin',
    );
    await _dvm.ajouterDetenu(nouveauDetenu);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddDetenuPage(dvm: _dvm),
            ),
          );
          if (result == true) {
            _recupereDetenus();
          }
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_dvm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_dvm.erreur != null) {
      return Center(
        child: Text(
          "Une erreur est survenue : ${_dvm.erreur!}",
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      );
    }

    if (_dvm.listeDetenus.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            "Aucun détenu trouvé dans la base de données",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              _ajouterDetenuTest();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Détenu test en cours d\'ajout...')),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text("Ajouter un détenu (Test)"),
          ),
        ],
      );
    }

    final detenusFiltres = _dvm.listeDetenus.where((detenu) {
      final nomComplet = '${detenu.prenomDetenu} ${detenu.nomDetenu}'.toLowerCase();
      return nomComplet.contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Rechercher un détenu...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: detenusFiltres.isEmpty 
              ? const Center(child: Text("Aucun détenu ne correspond à la recherche"))
              : ListView.separated(
                  itemBuilder: (context, index) {
                    final detenu = detenusFiltres[index];
                    return ListTile(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetenuDetailsPage(detenu: detenu),
                          ),
                        );
                        if (result == true) {
                          _recupereDetenus();
                        }
                      },
                      title: Text("${detenu.prenomDetenu} ${detenu.nomDetenu}"),
                      subtitle: Text("${detenu.ageDetenu} ans, ${detenu.genreDetenu}"),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(
                          "https://api.dicebear.com/8.x/avataaars/png?seed=${detenu.identifiant}&skinColor=614335,d08b5b,ae5d29&backgroundColor=cddc39,ffeb3b,ffc107",
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                    );
                  },
                  separatorBuilder: (context, index) => const Divider(height: 3),
                  itemCount: detenusFiltres.length,
                ),
        ),
      ],
    );
  }
}
