import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/suivi_judiciaire_model.dart';

class SuiviJudiciairePage extends StatefulWidget {
  final String detenuId;
  
  const SuiviJudiciairePage({super.key, required this.detenuId});

  @override
  State<SuiviJudiciairePage> createState() => _SuiviJudiciairePageState();
}

class _SuiviJudiciairePageState extends State<SuiviJudiciairePage> {
  // Mock data for demonstration
  late SuiviJudiciaireModel _suivi;

  @override
  void initState() {
    super.initState();
    // Default mock data
    _suivi = SuiviJudiciaireModel(
      id: 'mock_suivi_1',
      detenuId: widget.detenuId,
      dateDerniereAudience: '12/10/2025',
      dateProchaineAudience: '15/01/2026',
      typePeine: 'Emprisonnement ferme',
      dureePeineMois: 24,
      dateLiberationPrevue: '12/10/2027',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi Judiciaire'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Édition du suivi judiciaire en construction')),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(context),
            const SizedBox(height: 24),
            Text(
              'Chronologie des Événements',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildTimelineItem(context, 'Date d\'incarcération', '01/05/2025', isPast: true),
            _buildTimelineItem(context, 'Dernière audience', _suivi.dateDerniereAudience, isPast: true),
            _buildTimelineItem(context, 'Prochaine audience', _suivi.dateProchaineAudience, isPast: false, isAlert: true),
            _buildTimelineItem(context, 'Libération prévue', _suivi.dateLiberationPrevue, isPast: false),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.gavel, size: 40, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Détails de la Peine', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 4),
                      Text('Peine de ${_suivi.dureePeineMois} mois'),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 32),
            _buildDetailRow('Type de Peine', _suivi.typePeine),
            _buildDetailRow('Date de Libération', _suivi.dateLiberationPrevue),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, String title, String date, {bool isPast = false, bool isAlert = false}) {
    Color nodeColor = isAlert ? Colors.orange : (isPast ? Colors.green : Colors.grey);
    IconData icon = isAlert ? Icons.warning : (isPast ? Icons.check_circle : Icons.radio_button_unchecked);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(icon, color: nodeColor),
              Container(
                width: 2,
                height: 40,
                color: Colors.grey.shade300,
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(date, style: TextStyle(color: isAlert ? Colors.orange : Colors.grey.shade700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
