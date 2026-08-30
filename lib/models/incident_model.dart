class IncidentModel {
  String id;
  String detenuId;
  String dateIncident;
  String description;
  String gravite;
  String sanctionAppliquee;

  IncidentModel({
    required this.id,
    required this.detenuId,
    this.dateIncident = '',
    this.description = '',
    this.gravite = 'Faible',
    this.sanctionAppliquee = '',
  });
}
