class ConsultationModel {
  String id;
  String detenuId;
  String dateConsultation;
  String medecin;
  String diagnostic;
  String traitementPrescrit;
  String dateRenouvellement;

  ConsultationModel({
    required this.id,
    required this.detenuId,
    this.dateConsultation = '',
    this.medecin = '',
    this.diagnostic = '',
    this.traitementPrescrit = '',
    this.dateRenouvellement = '',
  });
}
