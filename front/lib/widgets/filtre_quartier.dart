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
    return DropdownButton<String?>(
      isExpanded: true,
      value: choix,
      items: [
        const DropdownMenuItem(value: null, child: Text('Tous les quartiers')),
        ...quartiers.map((q) => DropdownMenuItem(value: q, child: Text(q))),
      ],
      onChanged: onChanged,
    );
  }
}