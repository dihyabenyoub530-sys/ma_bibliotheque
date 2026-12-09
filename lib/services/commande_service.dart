class Commande {
  final String id;
  final DateTime date;
  final List<String> livres;
  final double total;
  final String modeLivraison;
  final String statut;

  Commande({
    required this.id,
    required this.date,
    required this.livres,
    required this.total,
    required this.modeLivraison,
    this.statut = 'Confirmée',
  });
}

class CommandeService {
  static final List<Commande> _commandes = [];

  static List<Commande> get commandes =>
      List.unmodifiable(_commandes);

  static void ajouterCommande({
    required List<String> livres,
    required double total,
    required String modeLivraison,
  }) {
    final commande = Commande(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      livres: List.unmodifiable(livres),
      total: total,
      modeLivraison: modeLivraison,
    );

    _commandes.insert(0, commande);
  }
}