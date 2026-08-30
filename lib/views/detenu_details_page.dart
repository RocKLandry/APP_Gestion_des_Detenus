import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/repository/firebase_detenus_repository.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';
import 'package:app_gestion_detenus/views/edit_detenu_page.dart';
import 'package:app_gestion_detenus/views/suivi_judiciaire/suivi_judiciaire_page.dart';
import 'package:app_gestion_detenus/views/dossier_medical/dossier_medical_page.dart';
import 'package:app_gestion_detenus/views/incidents/incidents_page.dart';

class DetenuDetailsPage extends StatefulWidget {
  final DetenuModel detenu;

  const DetenuDetailsPage({super.key, required this.detenu});

  @override
  State<DetenuDetailsPage> createState() => _DetenuDetailsPageState();
}

class _DetenuDetailsPageState extends State<DetenuDetailsPage> {
  late DetenuModel currentDetenu;

  @override
  void initState() {
    super.initState();
    currentDetenu = widget.detenu;
  }

  void _confirmerSuppression(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmation de suppression'),
        content: const Text('Voulez-vous vraiment supprimer ce détenu de manière irréversible ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(ctx); 
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Suppression en cours...')),
              );
              final dvm = DetenusViewModel(monRepository: FirebaseDetenusRepository());
              await dvm.supprimerDetenu(currentDetenu.identifiant);
              if (mounted) {
                Navigator.pop(context, true); // Relais the true result back to list page to refresh
              }
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil du Détenu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () => _confirmerSuppression(context),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditDetenuPage(detenu: currentDetenu),
            ),
          );
          if (result != null && result is DetenuModel) {
            setState(() {
              currentDetenu = result;
            });
          }
        },
        child: const Icon(Icons.edit),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec photo et informations principales
            Center(
              child: Column(
                children: [
                   CircleAvatar(
                    radius: 50,
                    // Utilisation de DiceBear pour générer des avatars avec des teintes de peau spécifiques
                    backgroundImage: NetworkImage(
                      "https://api.dicebear.com/8.x/avataaars/png?seed=${currentDetenu.identifiant}&skinColor=614335,d08b5b,ae5d29&backgroundColor=cddc39,ffeb3b,ffc107",
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${currentDetenu.prenomDetenu} ${currentDetenu.nomDetenu}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${currentDetenu.ageDetenu} ans • ${currentDetenu.genreDetenu}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Divider(height: 32),
            _buildSectionTitle(context, 'Informations Personnelles'),
            _buildInfoRow('ID Unique', currentDetenu.identifiant),
            _buildInfoRow('Date de Naissance', currentDetenu.dateNaissance.isEmpty ? 'Non renseignée' : currentDetenu.dateNaissance),
            _buildInfoRow('Nationalité', currentDetenu.nationalite.isEmpty ? 'Non renseignée' : currentDetenu.nationalite),
            
            const Divider(height: 32),
            _buildSectionTitle(context, 'Coordonnées'),
            _buildInfoRow('Téléphone', currentDetenu.telephone.isEmpty ? 'Non renseigné' : currentDetenu.telephone),
            _buildInfoRow('Adresse', currentDetenu.adresse.isEmpty ? 'Non renseignée' : currentDetenu.adresse),
            
            const Divider(height: 32),
            _buildSectionTitle(context, 'Contacts d\'Urgence'),
            _buildInfoRow('Nom', currentDetenu.contactUrgenceNom.isEmpty ? 'Non renseigné' : currentDetenu.contactUrgenceNom),
            _buildInfoRow('Téléphone', currentDetenu.contactUrgenceTelephone.isEmpty ? 'Non renseigné' : currentDetenu.contactUrgenceTelephone),
            _buildInfoRow('Lien de parenté', currentDetenu.contactUrgenceLien.isEmpty ? 'Non renseigné' : currentDetenu.contactUrgenceLien),
            
            const Divider(height: 32),
            _buildSectionTitle(context, 'Informations Juridiques'),
            _buildInfoRow('Avocat', currentDetenu.avocatNom.isEmpty ? 'Non renseigné' : currentDetenu.avocatNom),
            _buildInfoRow('Téléphone Avocat', currentDetenu.avocatTelephone.isEmpty ? 'Non renseigné' : currentDetenu.avocatTelephone),
            
            const Divider(height: 32),
            _buildSectionTitle(context, 'Modules Avancés'),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SuiviJudiciairePage(detenuId: currentDetenu.identifiant),
                      ),
                    );
                  },
                  icon: const Icon(Icons.gavel),
                  label: const Text('Suivi Judiciaire'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DossierMedicalPage(detenuId: currentDetenu.identifiant),
                      ),
                    );
                  },
                  icon: const Icon(Icons.medical_services),
                  label: const Text('Dossier Médical'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => IncidentsPage(detenuId: currentDetenu.identifiant),
                      ),
                    );
                  },
                  icon: const Icon(Icons.warning),
                  label: const Text('Incidents'),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
