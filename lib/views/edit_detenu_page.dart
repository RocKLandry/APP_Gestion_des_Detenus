import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';

class EditDetenuPage extends StatefulWidget {
  final DetenuModel detenu;

  const EditDetenuPage({super.key, required this.detenu});

  @override
  State<EditDetenuPage> createState() => _EditDetenuPageState();
}

class _EditDetenuPageState extends State<EditDetenuPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers pour chaque champ
  late TextEditingController _prenomCtrl;
  late TextEditingController _nomCtrl;
  late TextEditingController _ageCtrl;
  late TextEditingController _genreCtrl;
  late TextEditingController _dateNaissanceCtrl;
  late TextEditingController _nationaliteCtrl;
  late TextEditingController _telephoneCtrl;
  late TextEditingController _adresseCtrl;
  late TextEditingController _contactUrgenceNomCtrl;
  late TextEditingController _contactUrgenceTelCtrl;
  late TextEditingController _contactUrgenceLienCtrl;
  late TextEditingController _avocatNomCtrl;
  late TextEditingController _avocatTelCtrl;

  @override
  void initState() {
    super.initState();
    _prenomCtrl = TextEditingController(text: widget.detenu.prenomDetenu);
    _nomCtrl = TextEditingController(text: widget.detenu.nomDetenu);
    _ageCtrl = TextEditingController(text: widget.detenu.ageDetenu.toString());
    _genreCtrl = TextEditingController(text: widget.detenu.genreDetenu);
    _dateNaissanceCtrl = TextEditingController(text: widget.detenu.dateNaissance);
    _nationaliteCtrl = TextEditingController(text: widget.detenu.nationalite);
    _telephoneCtrl = TextEditingController(text: widget.detenu.telephone);
    _adresseCtrl = TextEditingController(text: widget.detenu.adresse);
    _contactUrgenceNomCtrl = TextEditingController(text: widget.detenu.contactUrgenceNom);
    _contactUrgenceTelCtrl = TextEditingController(text: widget.detenu.contactUrgenceTelephone);
    _contactUrgenceLienCtrl = TextEditingController(text: widget.detenu.contactUrgenceLien);
    _avocatNomCtrl = TextEditingController(text: widget.detenu.avocatNom);
    _avocatTelCtrl = TextEditingController(text: widget.detenu.avocatTelephone);
  }

  @override
  void dispose() {
    _prenomCtrl.dispose(); _nomCtrl.dispose(); _ageCtrl.dispose(); _genreCtrl.dispose();
    _dateNaissanceCtrl.dispose(); _nationaliteCtrl.dispose(); _telephoneCtrl.dispose(); _adresseCtrl.dispose();
    _contactUrgenceNomCtrl.dispose(); _contactUrgenceTelCtrl.dispose(); _contactUrgenceLienCtrl.dispose();
    _avocatNomCtrl.dispose(); _avocatTelCtrl.dispose();
    super.dispose();
  }

  void _sauvegarder() async {
    if (_formKey.currentState!.validate()) {
      final detenuModifie = DetenuModel(
        identifiant: widget.detenu.identifiant,
        prenomDetenu: _prenomCtrl.text,
        nomDetenu: _nomCtrl.text,
        ageDetenu: int.tryParse(_ageCtrl.text) ?? 0,
        genreDetenu: _genreCtrl.text,
        dateNaissance: _dateNaissanceCtrl.text,
        nationalite: _nationaliteCtrl.text,
        telephone: _telephoneCtrl.text,
        adresse: _adresseCtrl.text,
        contactUrgenceNom: _contactUrgenceNomCtrl.text,
        contactUrgenceTelephone: _contactUrgenceTelCtrl.text,
        contactUrgenceLien: _contactUrgenceLienCtrl.text,
        avocatNom: _avocatNomCtrl.text,
        avocatTelephone: _avocatTelCtrl.text,
        prochesAutorises: widget.detenu.prochesAutorises,
        antecedentsMedicaux: widget.detenu.antecedentsMedicaux,
      );

      await Provider.of<DetenusViewModel>(context, listen: false).modifierDetenu(detenuModifie);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Détenu mis à jour')));
        Navigator.pop(context, detenuModifie); // Retourne la version modifiée
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le Détenu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _sauvegarder,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Informations Personnelles'),
              _buildTextField('Prénom', _prenomCtrl, required: true),
              _buildTextField('Nom', _nomCtrl, required: true),
              _buildTextField('Âge', _ageCtrl, required: true, isNumber: true),
              _buildTextField('Genre (Masculin/Féminin)', _genreCtrl, required: true),
              _buildTextField('Date de Naissance', _dateNaissanceCtrl),
              _buildTextField('Nationalité', _nationaliteCtrl),
              const Divider(height: 32),
              
              _buildSectionTitle('Coordonnées'),
              _buildTextField('Téléphone', _telephoneCtrl),
              _buildTextField('Adresse', _adresseCtrl),
              const Divider(height: 32),
              
              _buildSectionTitle('Contacts d\'Urgence'),
              _buildTextField('Nom complet', _contactUrgenceNomCtrl),
              _buildTextField('Téléphone d\'urgence', _contactUrgenceTelCtrl),
              _buildTextField('Lien de parenté', _contactUrgenceLienCtrl),
              const Divider(height: 32),

              _buildSectionTitle('Informations Juridiques'),
              _buildTextField('Nom de l\'avocat', _avocatNomCtrl),
              _buildTextField('Téléphone de l\'avocat', _avocatTelCtrl),
              
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _sauvegarder,
                  icon: const Icon(Icons.check),
                  label: const Text('Sauvegarder les modifications'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool required = false, bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          border: const OutlineInputBorder(),
        ),
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        validator: required ? (value) {
          if (value == null || value.isEmpty) return 'Ce champ est requis';
          return null;
        } : null,
      ),
    );
  }
}
