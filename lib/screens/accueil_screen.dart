import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'livres_screen.dart';
import 'panier_screen.dart';
import 'favoris_screen.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        foregroundColor: AppColors.noir,
        elevation: 0,
        leading: const Icon(Icons.menu),
        title: const Text(
          'Ma Bibliothèque',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => ouvrirPanier(context),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 375),
          child: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 20,
            ),
            children: [
              const SizedBox(height: 35),
              const Text(
                'Lisez. Explorez.',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.noir,
                ),
              ),
              const Text(
                'Apprenez !',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.bleu,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Découvrez votre prochaine histoire.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.gris,
                ),
              ),
              const SizedBox(height: 35),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => ouvrirLivres(context),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          'assets/images/accueil.png',
                          width: 109,
                          height: 86,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: carte(
                      context,
                      'Recherche',
                      Icons.search,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: carte(
                      context,
                      'Favoris',
                      Icons.favorite_border,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: carte(
                      context,
                      'Profil',
                      Icons.person_outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Une bibliothèque pensée pour vous.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.noir,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Trouvez, sauvegardez et commandez '
                'vos livres préférés.',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.gris,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.blanc,
        selectedItemColor: AppColors.bleu,
        unselectedItemColor: AppColors.gris,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        iconSize: 22,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            ouvrirLivres(context);
          } else if (index == 2) {
            ouvrirFavoris(context);
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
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

  void ouvrirLivres(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LivresScreen(),
      ),
    );
  }

  void ouvrirPanier(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PanierScreen(),
      ),
    );
  }

  void ouvrirFavoris(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FavorisScreen(),
      ),
    );
  }

  Widget carte(
    BuildContext context,
    String titre,
    IconData icone,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        if (titre == 'Recherche') {
          ouvrirLivres(context);
        } else if (titre == 'Favoris') {
          ouvrirFavoris(context);
        }
      },
      child: Container(
        height: 86,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.jaune,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icone,
              size: 25,
              color: AppColors.noir,
            ),
            Text(
              titre,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.noir,
              ),
            ),
          ],
        ),
      ),
    );
  }
}