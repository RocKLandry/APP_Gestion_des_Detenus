import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/views_models/cellules_view_model.dart';
import 'package:app_gestion_detenus/repository/firebase_cellules_repository.dart';
import 'package:app_gestion_detenus/views/cellule.dart'; 

class CellulesListPage extends StatefulWidget {
  const CellulesListPage({super.key});

  @override
  State<CellulesListPage> createState() => _CellulesListPageState();
}

class _CellulesListPageState extends State<CellulesListPage> {
  late CellulesViewModel _cvm;

  @override
  void initState() {
    super.initState();
    _cvm = CellulesViewModel(repository: FirebaseCellulesRepository());
    _cvm.chargerCellules();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _cvm,
        builder: (context, child) {
          if (_cvm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_cvm.erreur != null) {
            return Center(child: Text('Erreur: ${_cvm.erreur}'));
          }

          final _cellules = _cvm.listeCellules;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, 
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
            ),
            itemCount: _cellules.length,
            itemBuilder: (context, index) {
              final cellule = _cellules[index];
              final double ratio = cellule.capaciteMaximale > 0 
                  ? cellule.occupation / cellule.capaciteMaximale 
                  : 0;
              final bool isFull = cellule.isFull;

              return InkWell(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Cellule(cellule: cellule, cvm: _cvm),
                    ),
                  );
                  _cvm.chargerCellules();
                },
                borderRadius: BorderRadius.circular(12),
                child: Card(
                  elevation: isFull ? 6 : 2,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: isFull ? Colors.red.shade300 : Colors.transparent,
                      width: isFull ? 2 : 0,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.door_sliding,
                          size: 40,
                          color: isFull ? Colors.red : Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cellule.nomCellule,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isFull ? Colors.red.shade100 : Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${cellule.occupation} / ${cellule.capaciteMaximale}',
                            style: TextStyle(
                              color: isFull ? Colors.red.shade900 : Colors.blue.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: ratio,
                          backgroundColor: Colors.grey.shade300,
                          color: isFull ? Colors.red : Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
