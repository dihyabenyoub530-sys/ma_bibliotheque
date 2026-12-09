import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'livres_screen.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.jaune,
        leading: const Icon(Icons.menu),
        title: const Text(
          'Ma Bibliothèque',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(16),
            child: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(28),
            children: [
              const SizedBox(height: 30),
              const Text(
                'Lisez. Explorez.\nApprenez !',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.bleu,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Découvrez votre prochaine histoire.',
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 35),
              Row(
                children: [
                  Expanded(
                    child: carte(
                      context,
                      'Livres',
                      Icons.menu_book,
                      AppColors.jaune,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: carte(
                      context,
                      'Recherche',
                      Icons.search,
                      AppColors.jaune,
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
                      AppColors.jaune,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: carte(
                      context,
                      'Profil',
                      Icons.person_outline,
                      AppColors.jaune,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Une bibliothèque pensée pour vous.',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Trouvez, sauvegardez et commandez '
                'vos livres préférés.',
                style: TextStyle(
                  fontSize: 14,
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
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            ouvrirLivres(context);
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

  void ouvrirLivres(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LivresScreen(),
      ),
    );
  }

  Widget carte(
    BuildContext context,
    String titre,
    IconData icone,
    Color couleur,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        if (titre == 'Livres' || titre == 'Recherche') {
          ouvrirLivres(context);
        }
      },
      child: Container(
        height: 86,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: couleur,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icone, size: 25),
            Text(
              titre,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}