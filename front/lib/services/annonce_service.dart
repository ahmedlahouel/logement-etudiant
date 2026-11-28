import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/annonce.dart';

class AnnonceService {
  // Émulateur Android : 10.0.2.2 = ton PC.
  // Téléphone réel : remplace par l'IP du PC (ex. 192.168.1.20).
  static const String baseUrl = 'http://10.0.2.2:8081/api/annonces';

  Future<List<Annonce>> getAnnonces() async {
    final response = await http
        .get(Uri.parse(baseUrl))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Erreur serveur (${response.statusCode})');
    }
    final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
    return data.map((e) => Annonce.fromJson(e)).toList();
  }
}