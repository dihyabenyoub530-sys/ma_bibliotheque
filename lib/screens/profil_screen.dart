import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'favoris_screen.dart';
import 'informations_screen.dart';
import 'adresse_screen.dart';
import 'commandes_screen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        title: const Text(
          'Mon profil',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(24),
            shrinkWrap: true,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.jaune,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: AppColors.bleu,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Bienvenue !',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.noir,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Gérez votre espace personnel',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.gris,
                ),
              ),
              const SizedBox(height: 35),
              ListTile(
                leading: const Icon(
                  Icons.person_outline,
                  color: AppColors.bleu,
                ),
                title: const Text('Mes informations'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const InformationsScreen(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppColors.bleu,
                ),
                title: const Text('Mes commandes'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const CommandesScreen(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.favorite_border,
                  color: AppColors.bleu,
                ),
                title: const Text('Mes favoris'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const FavorisScreen(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.location_on_outlined,
                  color: AppColors.bleu,
                ),
                title: const Text('Mon adresse'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const AdresseScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}