import 'package:flutter/material.dart';
import '../services/livre_service.dart';
import '../theme/app_colors.dart';

class LivresScreen extends StatelessWidget {
  const LivresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.jaune,
        title: const Text('Liste des livres'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: LivreService.livres.length,
        itemBuilder: (context, index) {
          final livre = LivreService.livres[index];

          return Card(
            color: AppColors.blanc,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Image.network(
                livre.image,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.menu_book);
                },
              ),
              title: Text(
                livre.titre,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${livre.categorie} · '
                    '${livre.disponible ? "Disponible" : "Indisponible"}',
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${livre.prix.toStringAsFixed(2).replaceAll(".", ",")} \$',
                    style: const TextStyle(
                      color: AppColors.bleu,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              trailing: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}