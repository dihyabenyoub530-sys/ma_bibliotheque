import '../models/livre.dart';

class LivreService {
  static final List<Livre> livres = [
    Livre(
      id: '1',
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      description: 'Une histoire sur l’amitié et la vie.',
      image: 'https://covers.openlibrary.org/b/isbn/9782070612758-L.jpg',
      categorie: 'Roman',
    ),
    Livre(
      id: '2',
      titre: 'Les Misérables',
      auteur: 'Victor Hugo',
      description: 'Une histoire de justice et de solidarité.',
      image: 'https://covers.openlibrary.org/b/isbn/9780140444308-L.jpg',
      categorie: 'Classique',
    ),
    Livre(
      id: '3',
      titre: 'L’Alchimiste',
      auteur: 'Paulo Coelho',
      description: 'Un voyage à la recherche de ses rêves.',
      image: 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg',
      categorie: 'Aventure',
    ),
  ];
}