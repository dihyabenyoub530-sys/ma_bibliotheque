import 'package:shared_preferences/shared_preferences.dart';
import 'livre_service.dart';

class FavorisService {
  static Future<void> chargerFavoris() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList('favoris') ?? [];

    for (final livre in LivreService.livres) {
      livre.estFavori = ids.contains(livre.id);
    }
  }

  static Future<void> sauvegarderFavoris() async {
    final prefs = await SharedPreferences.getInstance();

    final ids = LivreService.livres
        .where((livre) => livre.estFavori)
        .map((livre) => livre.id)
        .toList();

    await prefs.setStringList('favoris', ids);
  }
}