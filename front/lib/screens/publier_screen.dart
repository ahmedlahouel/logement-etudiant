import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../models/annonce.dart';
import '../services/annonce_service.dart';
import '../theme/app_theme.dart';

class PublierScreen extends StatefulWidget {
  const PublierScreen({super.key});

  @override
  State<PublierScreen> createState() => _PublierScreenState();
}

class _PublierScreenState extends State<PublierScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titreCtrl = TextEditingController();
  final _prixCtrl = TextEditingController();
  final _contactCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();

  AutovalidateMode _mode = AutovalidateMode.disabled;
  static const _types = ['chambre', 'studio', 'colocation'];
  static const _quartiers = [
    'Zarzouna',
    'Bizerte Centre',
    'Corniche',
    'Remel',
    'Menzel Abderrahmen',
    'Hammam Jebli',
  ];

  String? _type;
  String? _quartier;
  DateTime? _date;
  bool _meuble = false;
  bool _envoi = false;

  @override
  void dispose() {
    _titreCtrl.dispose();
    _prixCtrl.dispose();
    _contactCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  String? _validerTitre(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Le titre est obligatoire';
    }
    if (v.trim().length < 3) {
      return 'Au moins 3 caractères';
    }
    return null;
  }

  String? _validerPrix(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Le prix est obligatoire';
    }
    final prix = int.tryParse(v.trim());
    if (prix == null || prix <= 0) {
      return 'Entrez un prix supérieur à 0';
    }
    return null;
  }

  String? _validerContact(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Le contact est obligatoire';
    }
    if (!RegExp(r'^\d{8}$').hasMatch(v.trim())) {
      return '8 chiffres attendus';
    }
    return null;
  }

  Future<void> _choisirDate() async {
    final aujourdhui = DateTime.now();
    final choix = await showDatePicker(
      context: context,
      initialDate: _date ?? aujourdhui,
      firstDate: aujourdhui,
      lastDate: DateTime(aujourdhui.year + 2),
    );
    if (!mounted || choix == null) return;

    setState(() {
      _date = choix;
      final jour = choix.day.toString().padLeft(2, '0');
      final mois = choix.month.toString().padLeft(2, '0');
      _dateCtrl.text = '$jour/$mois/${choix.year}';
    });
  }

    Future<void> _valider() async {
    setState(() => _mode = AutovalidateMode.onUserInteraction);
    if (!_formKey.currentState!.validate()) return;

    final annonce = Annonce(
      id: '',
      titre: _titreCtrl.text.trim(),
      prix: int.parse(_prixCtrl.text.trim()),
      type: _type!,
      quartier: _quartier!,
      dateDispo: _date!,
      contact: _contactCtrl.text.trim(),
      meuble: _meuble,
    );
    setState(() => _envoi = true);
    try {
      final creee = await AnnonceService().creerAnnonce(annonce);
      if (!mounted) return;
      Navigator.pop(context, creee);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Envoi impossible, réessayez")),
      );
    } finally {
      if (mounted) setState(() => _envoi = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Publier une annonce')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: _mode,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Section('Informations'),
              TextFormField(
                controller: _titreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Titre',
                  prefixIcon: Icon(Icons.title),
                ),
                textInputAction: TextInputAction.next,
                validator: _validerTitre,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _prixCtrl,
                decoration: const InputDecoration(
                  labelText: 'Prix mensuel (DT)',
                  prefixIcon: Icon(Icons.payments_outlined),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                validator: _validerPrix,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactCtrl,
                decoration: const InputDecoration(
                  labelText: 'Contact (téléphone)',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(8),
                ],
                validator: _validerContact,
              ),
              const SizedBox(height: 24),
              const _Section('Le logement'),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(
                  labelText: 'Type',
                  prefixIcon: Icon(Icons.home_outlined),
                ),
                items: _types
                    .map((t) => DropdownMenuItem(value: t, child: Text(majuscule(t))))
                    .toList(),
                onChanged: (v) => setState(() => _type = v),
                validator: (v) => v == null ? 'Choisissez un type' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _quartier,
                decoration: const InputDecoration(
                  labelText: 'Quartier',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                items: _quartiers
                    .map((q) => DropdownMenuItem(value: q, child: Text(q)))
                    .toList(),
                onChanged: (v) => setState(() => _quartier = v),
                validator: (v) => v == null ? 'Choisissez un quartier' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dateCtrl,
                readOnly: true,
                onTap: _choisirDate,
                decoration: const InputDecoration(
                  labelText: 'Date de disponibilité',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Choisissez une date' : null,
              ),
              const SizedBox(height: 16),
              Card(
                child: SwitchListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  secondary: const Icon(Icons.chair_outlined),
                  title: const Text(
                    'Meublé',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  value: _meuble,
                  onChanged: (v) => setState(() => _meuble = v),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _envoi ? null : _valider,
            child: _envoi
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Publier'),
          ),
          ),
        ),
      );
  }
}

class _Section extends StatelessWidget {
  final String texte;
  const _Section(this.texte);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        texte,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
