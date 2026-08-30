import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/consultation_model.dart';

class DossierMedicalPage extends StatefulWidget {
  final String detenuId;

  const DossierMedicalPage({super.key, required this.detenuId});

  @override
  State<DossierMedicalPage> createState() => _DossierMedicalPageState();
}

class _DossierMedicalPageState extends State<DossierMedicalPage> {
  final List<ConsultationModel> _consultations = [
    ConsultationModel(
      id: 'mock_c1',
      detenuId: 'mock_detenu',
      dateConsultation: '10/11/2025',
      medecin: 'Dr. Sarr',
      diagnostic: 'Évaluation initiale',
      traitementPrescrit: 'Paracétamol, Vitamines',
      dateRenouvellement: '10/12/2025',
    ),
    ConsultationModel(
      id: 'mock_c2',
      detenuId: 'mock_detenu',
      dateConsultation: '05/12/2025',
      medecin: 'Dr. Diop',
      diagnostic: 'Contrôle de routine',
      traitementPrescrit: 'Aucun',
      dateRenouvellement: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dossier Médical'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ajour d\'une consultation en construction')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle Visite'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _consultations.length,
        itemBuilder: (context, index) {
          final consult = _consultations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            elevation: 2,
            child: ExpansionTile(
              leading: const Icon(Icons.medical_information, color: Colors.blue),
              title: Text('${consult.dateConsultation} - ${consult.medecin}'),
              subtitle: Text(consult.diagnostic),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailRow('Traitement:', consult.traitementPrescrit),
                      const SizedBox(height: 8),
                      _buildDetailRow('Renouvellement préscrit:', consult.dateRenouvellement.isNotEmpty ? consult.dateRenouvellement : 'N/A'),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 8),
        Expanded(child: Text(value)),
      ],
    );
  }
}
