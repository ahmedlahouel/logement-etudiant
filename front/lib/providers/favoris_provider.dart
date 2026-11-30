import 'package:flutter/foundation.dart';

class FavorisProvider extends ChangeNotifier {
  final Set<String> _ids = {};

  bool estFavori(String id) => _ids.contains(id);

  void basculer(String id) {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
  }
}