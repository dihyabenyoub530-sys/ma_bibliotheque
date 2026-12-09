import 'package:flutter/material.dart';
import '../services/livre_service.dart';
import '../theme/app_colors.dart';
import 'detail_livre_screen.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  @override
  Widget build(BuildContext context) {
    final favoris = LivreService.livres
        .where((livre) => livre.estFavori)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        title: const Text(
          'Mes favoris',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: favoris.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 70,
                          color: AppColors.bleu,
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Aucun favori pour le moment',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Retrouvez ici vos livres préférés.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.gris,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: favoris.length,
                    itemBuilder: (context, index) {
                      final livre = favoris[index];

                      return Card(
                        color: AppColors.blanc,
                        elevation: 1,
                        margin: const EdgeInsets.only(bottom: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailLivreScreen(livre: livre),
                              ),
                            );

                            if (mounted) {
                              setState(() {});
                            }
                          },
                          contentPadding: const EdgeInsets.all(12),
                          leading: Image.network(
                            livre.image,
                            width: 55,
                            height: 75,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.menu_book,
                                size: 40,
                                color: AppColors.bleu,
                              );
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
                              Text(livre.auteur),
                              const SizedBox(height: 8),
                              Text(
                                '${livre.prix.toStringAsFixed(2).replaceAll(".", ",")} \$',
                                style: const TextStyle(
                                  color: AppColors.bleu,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            tooltip: 'Retirer des favoris',
                            icon: const Icon(
                              Icons.favorite,
                              color: AppColors.bleu,
                            ),
                            onPressed: () {
                              setState(() {
                                livre.estFavori = false;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}