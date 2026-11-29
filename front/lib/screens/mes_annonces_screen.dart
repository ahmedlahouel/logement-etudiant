import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/annonce.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';

class MesAnnoncesScreen extends StatefulWidget {
  const MesAnnoncesScreen({super.key});

  @override
  State<MesAnnoncesScreen> createState() => _MesAnnoncesScreenState();
}

class _MesAnnoncesScreenState extends State<MesAnnoncesScreen> {
  final _service = AnnonceService();
  late Future<List<Annonce>> _annonces;

  @override
  void initState() {
    super.initState();
    _annonces = _charger();
  }

  Future<List<Annonce>> _charger() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('mesAnnonces') ?? [];
    final toutes = await _service.getAnnonces();
    return toutes.where((a) => ids.contains(a.id)).toList();
  }
  Future<void> _supprimer(Annonce annonce) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer cette annonce ?'),
        content: Text(annonce.titre),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (!mounted || confirme != true) return;

    try {
      await _service.supprimerAnnonce(annonce.id);
      final prefs = await SharedPreferences.getInstance();
      final ids = prefs.getStringList('mesAnnonces') ?? [];
      ids.remove(annonce.id);
      await prefs.setStringList('mesAnnonces', ids);
      if (!mounted) return;
      setState(() {
        _annonces = _charger();
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Suppression impossible')),
      );
    }
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes annonces')),
      body: FutureBuilder<List<Annonce>>(
        future: _annonces,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text('Impossible de charger les annonces'),
            );
          }
          final annonces = snapshot.data!;
          if (annonces.isEmpty) {
            return const Center(child: Text('Aucune annonce publiée'));
          }
          return ListView(
            children: annonces.map((a) {
              return Column(
                children: [
                  AnnonceCard(annonce: a),
                  TextButton.icon(
                    onPressed: () => _supprimer(a),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Supprimer'),
                  ),
                ],
              );
            }).toList(),
          );
        },
      ),
    );
  }
}