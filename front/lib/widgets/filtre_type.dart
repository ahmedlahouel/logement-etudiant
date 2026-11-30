import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class FiltreType extends StatelessWidget {
  const FiltreType({super.key, required this.choix, required this.onChanged});

  final String? choix;
  final ValueChanged<String?> onChanged;

  static const _types = ['chambre', 'studio', 'colocation'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          ChoiceChip(
            avatar: const Icon(Icons.apps, size: 18),
            label: const Text('Tous'),
            selected: choix == null,
            onSelected: (_) => onChanged(null),
          ),
          for (final t in _types) ...[
            const SizedBox(width: 8),
            ChoiceChip(
              avatar: Icon(iconeType(t), size: 18),
              label: Text(majuscule(t)),
              selected: choix == t,
              onSelected: (actif) => onChanged(actif ? t : null),
            ),
          ],
        ],
      ),
    );
  }
}
