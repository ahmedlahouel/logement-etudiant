import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/annonce.dart';
import '../providers/favoris_provider.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';
import '../widgets/etat_vide.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  final _service = AnnonceService();
  late Future<List<Annonce>> _annonces;

  @override
  void initState() {
    super.initState();
    _annonces = _service.getAnnonces().then((liste) {
      if (mounted) {
        context
            .read<FavorisProvider>()
            .nettoyer(liste.map((a) => a.id).toSet());
      }
      return liste;
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoris = context.watch<FavorisProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: FutureBuilder<List<Annonce>>(
        future: _annonces,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return EtatVide(
              icone: Icons.wifi_off,
              titre: 'Impossible de charger les favoris',
              message: 'Vérifiez que le serveur est lancé.',
              actionLabel: 'Réessayer',
              onAction: () {
                setState(() {
                  _annonces = _service.getAnnonces();
                });
              },
            );
          }
          final liste = snapshot.data!
              .where((a) => favoris.estFavori(a.id))
              .toList();
          if (liste.isEmpty) {
            return const EtatVide(
              icone: Icons.favorite_border,
              titre: 'Aucun favori pour le moment',
              message: 'Les annonces que vous aimez apparaîtront ici.',
            );
          }
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: liste.map((a) => AnnonceCard(annonce: a)).toList(),
          );
        },
      ),
    );
  }
}
