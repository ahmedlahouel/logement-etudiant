import 'package:material_ui/material_ui.dart';

import '../models/annonce.dart';
import '../services/annonce_service.dart';
import '../widgets/annonce_card.dart';
import '../widgets/search_box.dart';
import 'favoris_screen.dart';
import 'publier_screen.dart';

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final _service = AnnonceService();
  late Future<List<Annonce>> _annonces;

  @override
  void initState() {
    super.initState();
    _annonces = _service.getAnnonces();
  }

  void _recharger() {
    setState(() {
      _annonces = _service.getAnnonces();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logement Étudiant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavorisScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchBox(onChanged: (texte) {}),
          Expanded(
            child: FutureBuilder<List<Annonce>>(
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
                        const Text('Impossible de charger les annonces'),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: _recharger,
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  );
                }
                final annonces = snapshot.data!;
                return ListView(
                  children: annonces
                      .map((a) => AnnonceCard(annonce: a))
                      .toList(),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PublierScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
