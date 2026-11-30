import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavorisProvider extends ChangeNotifier {
  static const _cle = 'favoris_ids';

  final Set<String> _ids = {};

  Set<String> get ids => Set.unmodifiable(_ids);

  bool estFavori(String id) => _ids.contains(id);

  // Recharge les favoris sauvegardés (appelé une fois au démarrage).
  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();
    _ids
      ..clear()
      ..addAll(prefs.getStringList(_cle) ?? []);
    notifyListeners();
  }

  void basculer(String id) {
    if (!_ids.remove(id)) {
      _ids.add(id);
    }
    notifyListeners();
    _sauvegarder();
  }

  // Retire les favoris dont l'annonce n'existe plus côté backend.
  void nettoyer(Set<String> idsExistants) {
    final avant = _ids.length;
    _ids.removeWhere((id) => !idsExistants.contains(id));
    if (_ids.length != avant) {
      notifyListeners();
      _sauvegarder();
    }
  }

  Future<void> _sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_cle, _ids.toList());
  }
}