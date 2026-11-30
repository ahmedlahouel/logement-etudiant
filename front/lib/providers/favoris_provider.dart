import 'package:flutter/foundation.dart';

class FavorisProvider extends ChangeNotifier {
  final Set<String> _ids = {};

  Set<String> get ids => Set.unmodifiable(_ids);

  bool estFavori(String id) => _ids.contains(id);

  void basculer(String id) {
    if (!_ids.remove(id)) {
      _ids.add(id);
    }
    notifyListeners();
  }
}