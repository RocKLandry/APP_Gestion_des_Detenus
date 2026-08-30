import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/incident_model.dart';

class IncidentsPage extends StatefulWidget {
  final String detenuId;

  const IncidentsPage({super.key, required this.detenuId});

  @override
  State<IncidentsPage> createState() => _IncidentsPageState();
}

class _IncidentsPageState extends State<IncidentsPage> {
  final List<IncidentModel> _incidents = [
    IncidentModel(
      id: 'mock_i1',
      detenuId: 'mock_detenu',
      dateIncident: '20/11/2025',
      description: 'Altercation avec un autre détenu lors de la promenade.',
      gravite: 'Grave',
      sanctionAppliquee: '1 semaine d\'isolement',
    ),
    IncidentModel(
      id: 'mock_i2',
      detenuId: 'mock_detenu',
      dateIncident: '02/12/2025',
      description: 'Refus d\'obtempérer aux ordres du gardien.',
      gravite: 'Moyenne',
      sanctionAppliquee: 'Avertissement verbal',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incidents Disciplinaires'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Signalement d\'incident en construction')),
          );
        },
        icon: const Icon(Icons.report_problem),
        label: const Text('Signaler un Incident'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _incidents.length,
        itemBuilder: (context, index) {
          final incident = _incidents[index];
          
          Color badgeColor;
          switch (incident.gravite.toLowerCase()) {
            case 'grave': badgeColor = Colors.red; break;
            case 'moyenne': badgeColor = Colors.orange; break;
            default: badgeColor = Colors.yellow.shade700;
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            elevation: 3,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: badgeColor, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        incident.dateIncident,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          incident.gravite,
                          style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Text('Description:', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(incident.description, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 16),
                  const Text('Sanction Appliquée:', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(incident.sanctionAppliquee, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
