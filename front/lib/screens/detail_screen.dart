import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/annonce.dart';
import '../providers/favoris_provider.dart';
import '../widgets/info_ligne.dart';

class DetailScreen extends StatelessWidget {
  final Annonce annonce;

  const DetailScreen({super.key, required this.annonce});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final favoris = context.watch<FavorisProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(annonce.titre),
        actions: [
          IconButton(
            icon: Icon(
              favoris.estFavori(annonce.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
            tooltip: 'Favori',
            onPressed: () => favoris.basculer(annonce.id),
          ),
        ],
      ),
            body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre complet et prix
            Text(
              annonce.titre,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '${annonce.prix} DT / mois',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: cs.primary,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),

            // Informations détaillées
            InfoLigne(
              icone: Icons.home_outlined,
              libelle: 'Type',
              valeur: annonce.type,
            ),
            InfoLigne(
              icone: Icons.location_on_outlined,
              libelle: 'Quartier',
              valeur: annonce.quartier,
            ),
            InfoLigne(
              icone: Icons.event,
              libelle: 'Disponible à partir du',
              valeur:
                  '${annonce.dateDispo.day}/${annonce.dateDispo.month}/${annonce.dateDispo.year}',
            ),
            InfoLigne(
              icone: annonce.meuble ? Icons.chair_outlined : Icons.block,
              libelle: 'Ameublement',
              valeur: annonce.meuble ? 'Meublé' : 'Non meublé',
            ),
            InfoLigne(
              icone: Icons.phone_outlined,
              libelle: 'Contact',
              valeur: annonce.contact,
            ),
          ],
        ),
      ),
    );
  }
}
