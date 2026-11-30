import 'package:material_ui/material_ui.dart';

class FiltrePrix extends StatelessWidget {
  const FiltrePrix({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        hintText: 'Prix max',
        prefixIcon: Icon(Icons.payments_outlined),
        suffixText: 'DT',
        isDense: true,
      ),
      onChanged: (v) => onChanged(int.tryParse(v)),
    );
  }
}
