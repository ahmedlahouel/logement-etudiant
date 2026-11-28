class Annonce {
  final String id;
  final String titre;
  final int prix;
  final String type;
  final String quartier;
  final DateTime dateDispo;
  final String contact;
  final bool meuble;

  const Annonce({
    required this.id,
    required this.titre,
    required this.prix,
    required this.type,
    required this.quartier,
    required this.dateDispo,
    required this.contact,
    required this.meuble,
  });
  
  factory Annonce.fromJson(Map<String, dynamic> json) {
    return Annonce(
      id: json['id'].toString(),
      titre: json['titre'],
      prix: json['prix'],
      type: json['type'],
      quartier: json['quartier'],
      dateDispo: DateTime.parse(json['dateDisponibilite']),
      contact: json['contact'],
      meuble: json['meuble'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'prix': prix,
      'type': type,
      'quartier': quartier,
      'dateDisponibilite': dateDispo.toIso8601String().substring(0, 10),
      'contact': contact,
      'meuble': meuble,
    };
  }
}