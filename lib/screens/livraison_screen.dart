import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../services/panier_service.dart';
import '../services/commande_service.dart';

class LivraisonScreen extends StatefulWidget {
  const LivraisonScreen({super.key});

  @override
  State<LivraisonScreen> createState() => _LivraisonScreenState();
}

class _LivraisonScreenState extends State<LivraisonScreen> {
  String methode = 'domicile';
  bool commandeConfirmee = false;

  final formulaire = GlobalKey<FormState>();

  Future<void> confirmerCommande() async {
    if (commandeConfirmee) return;

    if (!formulaire.currentState!.validate()) {
      return;
    }

    if (PanierService.articles.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Votre panier est vide')));
      return;
    }

    final livres = PanierService.articles.entries.map((article) {
      return '${article.key.titre} x${article.value}';
    }).toList();

    final total = PanierService.total;

    setState(() {
      commandeConfirmee = true;
    });
    try {
      await CommandeService.ajouterCommande(
        livres: livres,
        total: total,
        modeLivraison: methode == 'domicile'
            ? 'Livraison à domicile'
            : 'Ramassage en magasin',
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        commandeConfirmee = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Erreur de sauvegarde")));
      return;
    }
    if (!mounted) return;

    PanierService.vider();

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            backgroundColor: AppColors.blanc,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Column(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  color: AppColors.bleu,
                  size: 65,
                ),
                SizedBox(height: 15),
                Text('Commande confirmée !', textAlign: TextAlign.center),
              ],
            ),
            content: Text(
              methode == 'domicile'
                  ? 'Votre commande a été validée dans la simulation. Livraison prévue sous 3 à 5 jours.\n\nTotal : ${total.toStringAsFixed(2)} \$'
                  : 'Votre commande a été validée dans la simulation. Ramassage en magasin.\n\nTotal : ${total.toStringAsFixed(2)} \$',
              textAlign: TextAlign.center,
            ),
            actions: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.jaune,
                    foregroundColor: AppColors.noir,
                  ),
                  onPressed: () {
                    Navigator.pop(dialogContext);

                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text('Terminer'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        title: const Text(
          'Votre commande',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Form(
            key: formulaire,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'Méthode de livraison',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                choixLivraison(
                  'domicile',
                  'Livraison à domicile',
                  'Recevez vos livres sous 3 à 5 jours',
                ),

                const SizedBox(height: 12),

                choixLivraison(
                  'magasin',
                  'Ramassage en magasin',
                  'Disponible aujourd’hui',
                ),

                const SizedBox(height: 30),

                if (methode == 'domicile') ...[
                  const Text(
                    'Adresse de livraison',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  champ('Adresse', 'Adresse complète'),

                  champ(
                    'Appartement (facultatif)',
                    'Appartement',
                    obligatoire: false,
                  ),

                  champ('Ville et province', 'Ville, province et code postal'),
                ],

                champ(
                  'Numéro de téléphone',
                  'Numéro de téléphone',
                  telephone: true,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.jaune,
                      foregroundColor: AppColors.noir,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: commandeConfirmee ? null : confirmerCommande,
                    child: const Text('Confirmer la commande'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget choixLivraison(String valeur, String titre, String description) {
    final selectionne = methode == valeur;

    return InkWell(
      onTap: () {
        setState(() {
          methode = valeur;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.jaune,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selectionne ? AppColors.bleu : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selectionne
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: AppColors.bleu,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titre,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 11, color: AppColors.gris),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget champ(
    String titre,
    String indication, {
    bool obligatoire = true,
    bool telephone = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: const TextStyle(fontSize: 12, color: AppColors.gris),
          ),
          const SizedBox(height: 5),
          TextFormField(
            key: ValueKey(titre),
            keyboardType: telephone ? TextInputType.phone : TextInputType.text,
            decoration: InputDecoration(
              hintText: indication,
              filled: true,
              fillColor: telephone ? Colors.white : AppColors.jaune,
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: telephone ? Colors.grey.shade300 : Colors.transparent,
                ),
              ),
            ),
            validator: (value) {
              if (obligatoire && (value == null || value.trim().isEmpty)) {
                return 'Ce champ est obligatoire';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
