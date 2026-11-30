import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/annonce.dart';

class AnnonceService {
  // Émulateur Android : 10.0.2.2 = ton PC.
  // Téléphone réel : remplace par l'IP du PC (ex. 192.168.1.20).
  static const String _host =
      String.fromEnvironment('API_HOST', defaultValue: '10.0.2.2');
  static const String baseUrl = 'http://$_host:8081/api/annonces';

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
  
  Future<Annonce> creerAnnonce(Annonce annonce) async {
    final response = await http
        .post(
          Uri.parse(baseUrl),
          headers: {'Content-Type': 'application/json; charset=utf-8'},
          body: jsonEncode(annonce.toJson()),
        )
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 400) {
      throw Exception('Annonce invalide : vérifiez les champs');
    }
    if (response.statusCode != 201) {
      throw Exception('Erreur serveur (${response.statusCode})');
    }
    return Annonce.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
  }
  
  Future<void> supprimerAnnonce(String id) async {
    final response = await http
        .delete(Uri.parse('$baseUrl/$id'))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Erreur serveur (${response.statusCode})');
    }
  }
}