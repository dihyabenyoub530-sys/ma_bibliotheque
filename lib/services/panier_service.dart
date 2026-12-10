
import '../models/livre.dart';

class PanierService {
  static final Map<Livre, int> articles = {};

  static const double tauxTaxes = 0.13;

  // Ajouter un livre au panier
  static void ajouter(Livre livre, int quantite) {
    if (quantite <= 0 || !livre.disponible) return;

    articles[livre] = (articles[livre] ?? 0) + quantite;
  }

  // Supprimer un livre
  static void supprimer(Livre livre) {
    articles.remove(livre);
  }

  // Augmenter la quantite
  static void augmenter(Livre livre) {
    ajouter(livre, 1);
  }

  // Diminuer la quantite
  static void diminuer(Livre livre) {
    if (!articles.containsKey(livre)) return;

    if (articles[livre]! > 1) {
      articles[livre] = articles[livre]! - 1;
    } else {
      supprimer(livre);
    }
  }

  // Calculer le sous-total
  static double get total {
    double montant = 0;

    articles.forEach((livre, quantite) {
      montant += livre.prix * quantite;
    });

    return montant;
  }

  // Calculer les taxes
  static double get taxes {
    return (total * tauxTaxes * 100).round() / 100;
  }

  // Calculer le total avec taxes
  static double get totalAvecTaxes {
    return total + taxes;
  }

  // Calculer le nombre total de livres
  static int get nombreArticles {
    return articles.values.fold(0, (total, q) => total + q);
  }

  // Vider le panier
  static void vider() {
    articles.clear();
  }
}
