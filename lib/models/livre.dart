class Livre {
  final String id;
  final String titre;
  final String auteur;
  final String description;
  final String image;
  final String categorie;
  final double prix;
  final bool disponible;
  bool estFavori;

  Livre({
    required this.id,
    required this.titre,
    required this.auteur,
    required this.description,
    required this.image,
    required this.categorie,
    required this.prix,
    this.disponible = true,
    this.estFavori = false,
  });
}