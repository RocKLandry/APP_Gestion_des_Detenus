import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/cellule_model.dart';
import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/views_models/cellules_view_model.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';
import 'package:app_gestion_detenus/repository/firebase_detenus_repository.dart';
import 'package:app_gestion_detenus/repository/firebase_cellules_repository.dart';

class Cellule extends StatefulWidget {
  final CelluleModel cellule;
  final CellulesViewModel? cvm;

  const Cellule({super.key, required this.cellule, this.cvm});

  @override
  State<Cellule> createState() => _CelluleState();
}

class _CelluleState extends State<Cellule> {
  late DetenusViewModel _dvm;
  late CellulesViewModel _cvm;

  @override
  void initState() {
    super.initState();
    _dvm = DetenusViewModel(monRepository: FirebaseDetenusRepository());
    _cvm = widget.cvm ?? CellulesViewModel(repository: FirebaseCellulesRepository());
    _dvm.recupererTousLesDetenus().then((_) {
      if (mounted) setState(() {});
    });
  }

  void _showAddDetenuModal() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        if (_dvm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        
        final candidats = _dvm.listeDetenus.where((d) => !widget.cellule.detenusIds.contains(d.identifiant)).toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Affecter un détenu à ${widget.cellule.nomCellule}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: candidats.isEmpty
                  ? const Center(child: Text("Aucun détenu disponible ou existant."))
                  : ListView.builder(
                      itemCount: candidats.length,
                      itemBuilder: (ctx, index) {
                        final d = candidats[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                              "https://api.dicebear.com/8.x/avataaars/png?seed=${d.identifiant}&skinColor=614335,d08b5b,ae5d29",
                            ),
                          ),
                          title: Text('${d.prenomDetenu} ${d.nomDetenu}'),
                          subtitle: Text('ID: ${d.identifiant.length > 8 ? d.identifiant.substring(0, 8) : d.identifiant}...'),
                          onTap: () async {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Affectation en cours...')));
                            await _cvm.affecterDetenu(widget.cellule.identifiant, d.identifiant);
                            setState(() {}); 
                          },
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Affectation - ${widget.cellule.nomCellule}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Gestion des Affectations',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
                ),
                Chip(
                  label: Text('${widget.cellule.occupation} / ${widget.cellule.capaciteMaximale}'),
                  backgroundColor: widget.cellule.isFull ? Colors.red.shade100 : Colors.blue.shade100,
                  labelStyle: TextStyle(
                    color: widget.cellule.isFull ? Colors.red.shade900 : Colors.blue.shade900,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Détenus actuellement assignés à cette cellule:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: widget.cellule.detenusIds.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.person_off, size: 60, color: Colors.grey),
                          const SizedBox(height: 16),
                          const Text('Aucun détenu assigné pour le moment'),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: widget.cellule.isFull ? null : _showAddDetenuModal,
                            icon: const Icon(Icons.add),
                            label: const Text('Affecter un détenu'),
                          )
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: widget.cellule.detenusIds.length,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        final detenuId = widget.cellule.detenusIds[index];
                        
                        DetenuModel? localDetenu;
                        try {
                          localDetenu = _dvm.listeDetenus.firstWhere((d) => d.identifiant == detenuId);
                        } catch (e) {
                          localDetenu = null;
                        }

                        final titleText = localDetenu != null 
                            ? '${localDetenu.prenomDetenu} ${localDetenu.nomDetenu}' 
                            : 'Chargement ou ID ($detenuId)';

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            backgroundImage: localDetenu != null ? NetworkImage(
                              "https://api.dicebear.com/8.x/avataaars/png?seed=${localDetenu.identifiant}&skinColor=614335,d08b5b,ae5d29",
                            ) : null,
                            child: localDetenu == null ? const Icon(Icons.person, color: Colors.blue) : null,
                          ),
                          title: Text(titleText),
                          subtitle: const Text('Géré dans cette cellule'),
                          trailing: IconButton(
                            icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                            onPressed: () async {
                              await _cvm.retirerDetenu(widget.cellule.identifiant, detenuId);
                              setState(() {});
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.cellule.isFull ? null : _showAddDetenuModal,
        icon: const Icon(Icons.add),
        label: const Text('Affecter'),
        backgroundColor: widget.cellule.isFull ? Colors.grey : Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
    );
  }
}