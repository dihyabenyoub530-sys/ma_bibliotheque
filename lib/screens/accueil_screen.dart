import 'package:flutter/material.dart';
import '../services/livre_service.dart';
import '../theme/app_colors.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final livres = LivreService.livres;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Bibliothèque'),
        backgroundColor: AppColors.jaune,
      ),
      body: ListView.builder(
        itemCount: livres.length,
        itemBuilder: (context, index) {
          final livre = livres[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                livre.image,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.book);
                },
              ),
              title: Text(livre.titre),
              subtitle: Text(livre.auteur),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}