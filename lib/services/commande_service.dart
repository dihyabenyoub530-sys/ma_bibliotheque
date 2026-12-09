import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Commande {
  final String id;
  final DateTime date;
  final List<String> livres;
  final double total;
  final String modeLivraison;

  Commande({
    required this.id,
    required this.date,
    required this.livres,
    required this.total,
    required this.modeLivraison,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'livres': livres,
      'total': total,
      'modeLivraison': modeLivraison,
    };
  }

  factory Commande.fromJson(Map<String, dynamic> json) {
    return Commande(
      id: json['id'],
      date: DateTime.parse(json['date']),
      livres: List<String>.from(json['livres']),
      total: (json['total'] as num).toDouble(),
      modeLivraison: json['modeLivraison'],
    );
  }
}

class CommandeService {
  static final List<Commande> _commandes = [];

  static List<Commande> get commandes =>
      List.unmodifiable(_commandes);

  static Future<void> chargerCommandes() async {
    final prefs = await SharedPreferences.getInstance();

    final donnees = prefs.getString('commandes');

    if (donnees != null) {
      final List<dynamic> liste = jsonDecode(donnees);

      _commandes
        ..clear()
        ..addAll(
          liste.map((json) => Commande.fromJson(json)),
        );
    }
  }

  static Future<void> sauvegarderCommandes() async {
    final prefs = await SharedPreferences.getInstance();

    final donnees = jsonEncode(
      _commandes.map((commande) => commande.toJson()).toList(),
    );

    final succes = await prefs.setString('commandes', donnees);

    if (!succes) {
      throw StateError('Impossible de sauvegarder les commandes');
    }
  }

  static Future<void> ajouterCommande({
    required List<String> livres,
    required double total,
    required String modeLivraison,
  }) async {
    final commande = Commande(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      date: DateTime.now(),
      livres: List.unmodifiable(livres),
      total: total,
      modeLivraison: modeLivraison,
    );

    _commandes.insert(0, commande);

    try {
      await sauvegarderCommandes();
    } catch (_) {
      _commandes.remove(commande);
      rethrow;
    }
  }
}