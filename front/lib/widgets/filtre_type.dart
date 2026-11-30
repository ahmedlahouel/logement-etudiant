import 'package:material_ui/material_ui.dart';

class FiltreType extends StatelessWidget {
  const FiltreType({super.key, required this.choix, required this.onChanged});

  final String? choix;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: ['chambre', 'studio', 'colocation'].map((t) {
        return ChoiceChip(
          label: Text(t),
          selected: choix == t,
          onSelected: (actif) => onChanged(actif ? t : null),
        );
      }).toList(),
    );
  }
}