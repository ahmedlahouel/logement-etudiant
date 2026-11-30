import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/annonce.dart';
import '../providers/favoris_provider.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';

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
    _annonces = _service.getAnnonces();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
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
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 48),
                  const SizedBox(height: 16),
                  const Text('Impossible de charger les favoris'),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        _annonces = _service.getAnnonces();
                      });
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }
          final liste = snapshot.data!
              .where((a) => favoris.estFavori(a.id))
              .toList();
          if (liste.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: cs.onSurfaceVariant,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune annonce favorite pour le moment',
                    style: TextStyle(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            );
          }
          return ListView(
            children: liste.map((a) => AnnonceCard(annonce: a)).toList(),
          );
        },
      ),
    );
  }
}