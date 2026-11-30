import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/annonce.dart';
import '../providers/favoris_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/info_ligne.dart';

class DetailScreen extends StatelessWidget {
  final Annonce annonce;

  const DetailScreen({super.key, required this.annonce});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final couleur = couleurType(annonce.type);
    final favoris = context.watch<FavorisProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail'),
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
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête : dégradé, type, titre et prix
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [couleur, Color.lerp(couleur, cs.primary, 0.5)!],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(iconeType(annonce.type),
                            size: 16, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          majuscule(annonce.type),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    annonce.titre,
                    style: const TextStyle(
                      fontSize: 22,
                      height: 1.25,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${annonce.prix}',
                        style: const TextStyle(
                          fontSize: 36,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          'DT / mois',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Informations détaillées
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    InfoLigne(
                      icone: iconeType(annonce.type),
                      libelle: 'Type',
                      valeur: majuscule(annonce.type),
                    ),
                    InfoLigne(
                      icone: Icons.location_on_outlined,
                      libelle: 'Quartier',
                      valeur: annonce.quartier,
                    ),
                    InfoLigne(
                      icone: Icons.event,
                      libelle: 'Disponible à partir du',
                      valeur: formatDate(annonce.dateDispo),
                    ),
                    InfoLigne(
                      icone:
                          annonce.meuble ? Icons.chair_outlined : Icons.block,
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
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            icon: const Icon(Icons.copy_rounded),
            label: Text('Copier le numéro · ${annonce.contact}'),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: annonce.contact));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Numéro copié')),
              );
            },
          ),
        ),
      ),
    );
  }
}
