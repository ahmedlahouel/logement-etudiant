import 'package:material_ui/material_ui.dart';

import '../models/annonce.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';
import '../widgets/search_box.dart';
import 'favoris_screen.dart';
import 'publier_screen.dart';
import '../widgets/filtre_type.dart';
import '../widgets/filtre_prix.dart';
import '../widgets/filtre_quartier.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mes_annonces_screen.dart';
import '../widgets/etat_vide.dart';

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final _service = AnnonceService();
  late Future<List<Annonce>> _annonces;
  String _recherche = '';
  String? _typeChoisi;
  int? _prixMax;
  String? _quartierChoisi;
  final _rechercheCtrl = TextEditingController();
  final _prixCtrl = TextEditingController();


  @override
  void initState() {
    super.initState();
    _annonces = _service.getAnnonces();
  }
  @override
  void dispose() {
    _prixCtrl.dispose();
    _rechercheCtrl.dispose();
    super.dispose();
  }
  void _recharger() {
    setState(() {
      _annonces = _service.getAnnonces();
    });
  }
  void _reinitialiser() {
    setState(() {
      _recherche = '';
      _typeChoisi = null;
      _prixMax = null;
      _quartierChoisi = null;
      _prixCtrl.clear();
      _rechercheCtrl.clear();
    });
  }
    Future<void> _publier() async {
    final resultat = await Navigator.push<Annonce>(
      context,
      MaterialPageRoute(builder: (context) => const PublierScreen()),
    );
    if (!mounted || resultat == null) return;
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('mesAnnonces') ?? [];
    ids.add(resultat.id);
    await prefs.setStringList('mesAnnonces', ids);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Annonce publiée')),
    );
    _recharger();
  }
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logement Étudiant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'Mes annonces',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MesAnnoncesScreen(),
                ),
              );
              if (!mounted) return;
              _recharger();
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            tooltip: 'Favoris',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavorisScreen()),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          SearchBox(
            controller: _rechercheCtrl,
            onChanged: (texte) => setState(() => _recherche = texte),
          ),
          FiltreType(
            choix: _typeChoisi,
            onChanged: (t) => setState(() => _typeChoisi = t),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: FiltreQuartier(
                    choix: _quartierChoisi,
                    onChanged: (q) => setState(() => _quartierChoisi = q),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: FiltrePrix(
                    controller: _prixCtrl,
                    onChanged: (p) => setState(() => _prixMax = p),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Annonce>>(
              future: _annonces,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return EtatVide(
                    icone: Icons.wifi_off_rounded,
                    titre: 'Impossible de charger les annonces',
                    message: 'Vérifiez votre connexion puis réessayez.',
                    actionLabel: 'Réessayer',
                    onAction: _recharger,
                  );
                }
                final texte = _recherche.trim().toLowerCase();
                final annonces = snapshot.data!.where((a) {
                  final okTexte = a.titre.toLowerCase().contains(texte) ||
                      a.quartier.toLowerCase().contains(texte);
                  final okType = _typeChoisi == null || a.type == _typeChoisi;
                  final okPrix = _prixMax == null || a.prix <= _prixMax!;
                  final okQuartier =
                      _quartierChoisi == null || a.quartier == _quartierChoisi;
                  return okTexte && okType && okPrix && okQuartier;
                }).toList();
                if (annonces.isEmpty) {
                  return EtatVide(
                    icone: Icons.search_off_rounded,
                    titre: 'Aucune annonce ne correspond',
                    message: 'Essayez de modifier ou de retirer vos filtres.',
                    actionLabel: 'Réinitialiser',
                    onAction: _reinitialiser,
                  );
                }
                return RefreshIndicator(
                  onRefresh: () async {
                    _recharger();
                    await _annonces.catchError((_) => <Annonce>[]);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 4, bottom: 96),
                    itemCount: annonces.length + 1,
                    itemBuilder: (context, i) {
                      if (i == 0) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                          child: Text(
                            annonces.length == 1
                                ? '1 logement disponible'
                                : '${annonces.length} logements disponibles',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        );
                      }
                      return AnnonceCard(annonce: annonces[i - 1]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _publier,
        icon: const Icon(Icons.add),
        label: const Text('Publier'),
      ),
    );
  }
}
