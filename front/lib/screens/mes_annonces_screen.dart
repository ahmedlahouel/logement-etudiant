import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/annonce.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';
import '../widgets/etat_vide.dart';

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
            style: FilledButton.styleFrom(
              minimumSize: const Size(110, 44),
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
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
            return const EtatVide(
              icone: Icons.wifi_off_rounded,
              titre: 'Impossible de charger les annonces',
              message: 'Vérifiez votre connexion puis réessayez.',
            );
          }
          final annonces = snapshot.data!;
          if (annonces.isEmpty) {
            return const EtatVide(
              icone: Icons.home_work_outlined,
              titre: 'Aucune annonce publiée',
              message: 'Vos annonces apparaîtront ici après publication.',
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.only(top: 4, bottom: 24),
            itemCount: annonces.length,
            itemBuilder: (context, i) {
              final a = annonces[i];
              return Column(
                children: [
                  AnnonceCard(annonce: a),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: TextButton.icon(
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: () => _supprimer(a),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Supprimer'),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}