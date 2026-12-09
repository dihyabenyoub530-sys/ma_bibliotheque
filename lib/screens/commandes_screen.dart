import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../services/commande_service.dart';
import 'livres_screen.dart';

class CommandesScreen extends StatefulWidget {
  const CommandesScreen({super.key});

  @override
  State<CommandesScreen> createState() => _CommandesScreenState();
}

class _CommandesScreenState extends State<CommandesScreen> {
  @override
  Widget build(BuildContext context) {
    final commandes = CommandeService.commandes;

    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        foregroundColor: AppColors.noir,
        elevation: 0,
        title: const Text(
          'Mes commandes',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: commandes.isEmpty
              ? ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(24),
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.jaune,
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        size: 50,
                        color: AppColors.bleu,
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Aucune commande pour le moment',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.noir,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Retrouvez ici vos prochaines commandes.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: AppColors.gris),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.jaune,
                          foregroundColor: AppColors.noir,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LivresScreen(),
                            ),
                          );

                          if (!mounted) return;
                          setState(() {});
                        },
                        child: const Text(
                          'Découvrir les livres',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: commandes.length,
                  itemBuilder: (context, index) {
                    final commande = commandes[index];
                    final date = commande.date;

                    final dateFormatee =
                        '${date.day.toString().padLeft(2, '0')}/'
                        '${date.month.toString().padLeft(2, '0')}/'
                        '${date.year}';

                    return Card(
                      color: AppColors.blanc,
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: AppColors.jaune,
                                  child: Icon(
                                    Icons.shopping_bag_outlined,
                                    color: AppColors.bleu,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Commande du $dateFormatee',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 28),
                            const Text(
                              'Livres commandés',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            ...commande.livres.map(
                              (livre) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text('• $livre'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.local_shipping_outlined,
                                  color: AppColors.bleu,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    commande.modeLivraison == 'domicile'
                                        ? 'Livraison à domicile'
                                        : commande.modeLivraison == 'magasin'
                                        ? 'Ramassage en magasin'
                                        : commande.modeLivraison,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 28),
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Total',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${commande.total.toStringAsFixed(2)} \$',
                                  style: const TextStyle(
                                    color: AppColors.bleu,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.jaune,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    color: AppColors.bleu,
                                    size: 18,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Commande confirmée',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
