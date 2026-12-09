import 'package:flutter/material.dart';
import '../models/livre.dart';
import '../theme/app_colors.dart';

class DetailLivreScreen extends StatefulWidget {
  final Livre livre;

  const DetailLivreScreen({
    super.key,
    required this.livre,
  });

  @override
  State<DetailLivreScreen> createState() =>
      _DetailLivreScreenState();
}

class _DetailLivreScreenState
    extends State<DetailLivreScreen> {
  int quantite = 1;

  @override
  Widget build(BuildContext context) {
    final livre = widget.livre;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    livre.image,
                    width: 260,
                    height: 220,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.menu_book,
                        size: 120,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  livre.titre,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.noir,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '${livre.prix.toStringAsFixed(2).replaceAll(".", ",")} \$',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.bleu,
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  livre.description,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.gris,
                  ),
                ),

                const SizedBox(height: 45),

                const Text(
                  'Quantité',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.remove,
                          color: AppColors.bleu,
                        ),
                        onPressed: quantite > 1
                            ? () {
                                setState(() {
                                  quantite--;
                                });
                              }
                            : null,
                      ),

                      Text(
                        '$quantite',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.add,
                          color: AppColors.bleu,
                        ),
                        onPressed: () {
                          setState(() {
                            quantite++;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 45),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.jaune,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: livre.disponible
                        ? () {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Panier bientôt disponible',
                                ),
                              ),
                            );
                          }
                        : null,
                    child: const Text('Ajouter au panier'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}