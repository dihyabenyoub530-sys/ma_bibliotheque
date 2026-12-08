import '../models/livre.dart';

class LivreService {
  static final List<Livre> livres = [
    Livre(
      id: '1',
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      description: 'Une histoire poétique sur la vie et l’amitié.',
      image: 'https://covers.openlibrary.org/b/isbn/9780156012195-L.jpg',
      categorie: 'Roman',
      prix: 12.99,
      disponible: true,
    ),
    Livre(
      id: '2',
      titre: 'Les Misérables',
      auteur: 'Victor Hugo',
      description: 'Une histoire de justice et de solidarité.',
      image: 'https://covers.openlibrary.org/b/isbn/9780140444308-L.jpg',
      categorie: 'Classique',
      prix: 19.99,
      disponible: true,
    ),
    Livre(
      id: '3',
      titre: 'L’Alchimiste',
      auteur: 'Paulo Coelho',
      description: 'Un voyage à la recherche de ses rêves.',
      image: 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg',
      categorie: 'Aventure',
      prix: 15.99,
      disponible: true,
    ),
    Livre(
      id: '4',
      titre: 'Harry Potter',
      auteur: 'J. K. Rowling',
      description: 'Les aventures d’un jeune sorcier.',
      image: 'https://covers.openlibrary.org/b/isbn/9780439708180-L.jpg',
      categorie: 'Fantastique',
      prix: 24.99,
      disponible: true,
    ),
  ];
}