import 'package:flutter/material.dart';
import 'package:app_gestion_detenus/models/detenu_model.dart';
import 'package:app_gestion_detenus/views_models/detenus_view_model.dart';

class AddDetenuPage extends StatefulWidget {
  final DetenusViewModel dvm;

  const AddDetenuPage({super.key, required this.dvm});

  @override
  State<AddDetenuPage> createState() => _AddDetenuPageState();
}

class _AddDetenuPageState extends State<AddDetenuPage> {
  final _formKey = GlobalKey<FormState>();

  final _prenomCtrl = TextEditingController();
  final _nomCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _genreCtrl = TextEditingController(text: 'Masculin');
  final _dateNaissanceCtrl = TextEditingController();
  final _nationaliteCtrl = TextEditingController();

  @override
  void dispose() {
    _prenomCtrl.dispose(); _nomCtrl.dispose(); _ageCtrl.dispose(); _genreCtrl.dispose();
    _dateNaissanceCtrl.dispose(); _nationaliteCtrl.dispose();
    super.dispose();
  }

  void _sauvegarder() async {
    if (_formKey.currentState!.validate()) {
      final nouveauDetenu = DetenuModel(
        identifiant: '',
        prenomDetenu: _prenomCtrl.text,
        nomDetenu: _nomCtrl.text,
        ageDetenu: int.tryParse(_ageCtrl.text) ?? 0,
        genreDetenu: _genreCtrl.text,
        dateNaissance: _dateNaissanceCtrl.text,
        nationalite: _nationaliteCtrl.text,
      );

      await widget.dvm.ajouterDetenu(nouveauDetenu);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Détenu ajouté avec succès !')));
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enregistrer un Détenu'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Informations Essentielles'),
              _buildTextField('Prénom', _prenomCtrl, required: true),
              _buildTextField('Nom', _nomCtrl, required: true),
              _buildTextField('Âge', _ageCtrl, required: true, isNumber: true),
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: DropdownButtonFormField<String>(
                  value: _genreCtrl.text,
                  decoration: const InputDecoration(labelText: 'Genre', border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'Masculin', child: Text('Masculin')),
                    DropdownMenuItem(value: 'Féminin', child: Text('Féminin')),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _genreCtrl.text = val);
                    }
                  },
                ),
              ),
              _buildTextField('Date de Naissance', _dateNaissanceCtrl),
              _buildTextField('Nationalité', _nationaliteCtrl),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _sauvegarder,
                  icon: const Icon(Icons.check),
                  label: const Text('Enregistrer'),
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
