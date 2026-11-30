import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/annonce.dart';
import '../providers/favoris_provider.dart';
import '../screens/detail_screen.dart';
import '../theme/app_theme.dart';

class AnnonceCard extends StatelessWidget {
  final Annonce annonce;

  const AnnonceCard({super.key, required this.annonce});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final couleur = couleurType(annonce.type);
    final favoris = context.watch<FavorisProvider>();
    final estFavori = favoris.estFavori(annonce.id);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(annonce: annonce),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pastille colorée selon le type
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: couleur.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(iconeType(annonce.type), color: couleur, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      annonce.titre,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 16, color: cs.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${majuscule(annonce.type)} · ${annonce.quartier}',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: cs.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _Tag(
                          icone: annonce.meuble
                              ? Icons.chair_outlined
                              : Icons.block,
                          texte: annonce.meuble ? 'Meublé' : 'Non meublé',
                        ),
                        _Tag(
                          icone: Icons.event,
                          texte: formatDate(annonce.dateDispo),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Prix
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                    icon: Icon(
                      estFavori ? Icons.favorite : Icons.favorite_border,
                      color: cs.primary,
                    ),
                    tooltip: 'Favori',
                    onPressed: () => favoris.basculer(annonce.id),
                  ),
                  Text(
                    '${annonce.prix}',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: cs.primary,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    'DT / mois',
                    style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final IconData icone;
  final String texte;

  const _Tag({required this.icone, required this.texte});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 14, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            texte,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
