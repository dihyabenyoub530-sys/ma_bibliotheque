import 'package:flutter/material.dart';
import '../services/livre_service.dart';
import '../theme/app_colors.dart';
import 'detail_livre_screen.dart';
import 'panier_screen.dart';
import 'favoris_screen.dart';

class LivresScreen extends StatefulWidget {
  const LivresScreen({super.key});

  @override
  State<LivresScreen> createState() => _LivresScreenState();
}

class _LivresScreenState extends State<LivresScreen> {
  String recherche = '';
  String categorie = 'Tous';

  final categories = [
    'Tous',
    'Romans',
    'Sciences',
    'Enfants',
  ];

  void ouvrirPanier() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PanierScreen(),
      ),
    );
  }

  void ouvrirFavoris() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FavorisScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final livres = LivreService.livres.where((livre) {
      final correspondRecherche =
          livre.titre.toLowerCase().contains(recherche.toLowerCase()) ||
          livre.auteur.toLowerCase().contains(recherche.toLowerCase());

      final correspondCategorie =
          categorie == 'Tous' ||
          livre.categorie == categorie ||
          '${livre.categorie}s' == categorie;

      return correspondRecherche && correspondCategorie;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: ouvrirPanier,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    setState(() {
                      recherche = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Rechercher un livre',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.jaune,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(item),
                          selected: categorie == item,
                          selectedColor: AppColors.jaune,
                          backgroundColor: const Color(0xFFF1F4F7),
                          showCheckmark: false,
                          onSelected: (value) {
                            setState(() {
                              categorie = item;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: livres.isEmpty
                      ? const Center(
                          child: Text('Aucun livre trouvé'),
                        )
                      : ListView.builder(
                          itemCount: livres.length,
                          itemBuilder: (context, index) {
                            final livre = livres[index];

                            void ouvrirDetail() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailLivreScreen(livre: livre),
                                ),
                              );
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: InkWell(
                                onTap: ouvrirDetail,
                                borderRadius: BorderRadius.circular(8),
                                child: Row(
                                  children: [
                                    Image.network(
                                      livre.image,
                                      width: 65,
                                      height: 85,
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const SizedBox(
                                          width: 65,
                                          height: 85,
                                          child: Icon(Icons.menu_book),
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            livre.titre,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            '${livre.categorie} · '
                                            '${livre.disponible ? "Disponible" : "Indisponible"}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors.gris,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            '${livre.prix.toStringAsFixed(2).replaceAll(".", ",")} \$',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 48,
                                      height: 32,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.jaune,
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.zero,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed: livre.disponible
                                            ? ouvrirDetail
                                            : null,
                                        child: const Icon(Icons.add),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.bleu,
        unselectedItemColor: AppColors.gris,
        backgroundColor: Colors.white,
        onTap: (index) {
          if (index == 0 && Navigator.canPop(context)) {
            Navigator.pop(context);
          } else if (index == 2) {
            ouvrirFavoris();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Livres',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}