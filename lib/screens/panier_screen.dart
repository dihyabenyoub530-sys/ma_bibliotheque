import 'package:flutter/material.dart';
import '../services/panier_service.dart';
import '../theme/app_colors.dart';
import 'livraison_screen.dart';

class PanierScreen extends StatefulWidget {
  const PanierScreen({super.key});

  @override
  State<PanierScreen> createState() => _PanierScreenState();
}

class _PanierScreenState extends State<PanierScreen> {
  String prix(double montant) {
    return '${montant.toStringAsFixed(2).replaceAll(".", ",")} \$';
  }

  @override
  Widget build(BuildContext context) {
    final articles = PanierService.articles.entries.toList();

    final sousTotal = PanierService.total;
    final taxes = sousTotal * 0.13;
    final total = sousTotal + taxes;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Mon panier',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: articles.isEmpty
                ? null
                : () {
                    setState(() {
                      PanierService.vider();
                    });
                  },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${PanierService.nombreArticles} ARTICLES',
                  style: const TextStyle(
                    color: AppColors.gris,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 20),

                if (articles.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Text('Votre panier est vide'),
                    ),
                  ),

                ...articles.map((article) {
                  final livre = article.key;
                  final quantite = article.value;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 25),
                    child: Row(
                      children: [
                        Image.network(
                          livre.image,
                          width: 60,
                          height: 80,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox(
                              width: 60,
                              height: 80,
                              child: Icon(Icons.menu_book),
                            );
                          },
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                livre.titre,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                livre.auteur,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: AppColors.gris,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                prix(livre.prix * quantite),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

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
                                constraints: const BoxConstraints(
                                  minWidth: 30,
                                  minHeight: 35,
                                ),
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.remove,
                                  size: 16,
                                  color: AppColors.bleu,
                                ),
                                onPressed: () {
                                  setState(() {
                                    PanierService.diminuer(livre);
                                  });
                                },
                              ),

                              Text('$quantite'),

                              IconButton(
                                constraints: const BoxConstraints(
                                  minWidth: 30,
                                  minHeight: 35,
                                ),
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.add,
                                  size: 16,
                                  color: AppColors.bleu,
                                ),
                                onPressed: () {
                                  setState(() {
                                    PanierService.augmenter(livre);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 30),

                ligneMontant('Sous-total', sousTotal),

                const SizedBox(height: 15),

                ligneMontant('Taxes', taxes),

                const SizedBox(height: 10),

                const Divider(),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      prix(total),
                      style: const TextStyle(
                        fontSize: 20,
                        color: AppColors.bleu,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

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
                    onPressed: articles.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const LivraisonScreen(),
                              ),
                            );
                          },
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Commander →'),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Livraison calculée à l’étape suivante.',
                  style: TextStyle(
                    color: AppColors.gris,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget ligneMontant(String titre, double montant) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titre,
          style: const TextStyle(
            color: AppColors.gris,
          ),
        ),
        Text(
          prix(montant),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}