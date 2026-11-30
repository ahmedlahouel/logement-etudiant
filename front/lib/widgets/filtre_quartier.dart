import 'package:material_ui/material_ui.dart';

class FiltreQuartier extends StatelessWidget {
  const FiltreQuartier({super.key, required this.choix, required this.onChanged});

  final String? choix;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    const quartiers = [
      'Zarzouna', 'Bizerte Centre', 'Corniche',
      'Remel', 'Menzel Abderrahmen', 'Hammam Jebli',
    ];
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String?>(
          isExpanded: true,
          value: choix,
          borderRadius: BorderRadius.circular(14),
          icon: const Icon(Icons.expand_more),
          items: [
            const DropdownMenuItem(
              value: null,
              child: Text('Tous les quartiers', overflow: TextOverflow.ellipsis),
            ),
            ...quartiers.map(
              (q) => DropdownMenuItem(
                value: q,
                child: Text(q, overflow: TextOverflow.ellipsis),
              ),
            ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}
