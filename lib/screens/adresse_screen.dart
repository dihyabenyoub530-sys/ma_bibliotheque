import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AdresseScreen extends StatefulWidget {
  const AdresseScreen({super.key});

  @override
  State<AdresseScreen> createState() => _AdresseScreenState();
}

class _AdresseScreenState extends State<AdresseScreen> {
  static String adresse = '';
  static String ville = '';
  static String province = '';
  static String codePostal = '';

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController adresseController;
  late final TextEditingController villeController;
  late final TextEditingController provinceController;
  late final TextEditingController codePostalController;

  @override
  void initState() {
    super.initState();

    adresseController = TextEditingController(text: adresse);
    villeController = TextEditingController(text: ville);
    provinceController = TextEditingController(text: province);
    codePostalController = TextEditingController(text: codePostal);
  }

  @override
  void dispose() {
    adresseController.dispose();
    villeController.dispose();
    provinceController.dispose();
    codePostalController.dispose();
    super.dispose();
  }

  void enregistrer() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    adresse = adresseController.text.trim();
    ville = villeController.text.trim();
    province = provinceController.text.trim();
    codePostal = codePostalController.text.trim().toUpperCase();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Adresse enregistrée avec succès !'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanc,
      appBar: AppBar(
        backgroundColor: AppColors.blanc,
        title: const Text(
          'Mon adresse',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(24),
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.jaune,
                  child: Icon(
                    Icons.location_on_outlined,
                    size: 50,
                    color: AppColors.bleu,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'Adresse de livraison',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                champ(
                  'Adresse',
                  Icons.home_outlined,
                  adresseController,
                ),
                const SizedBox(height: 20),
                champ(
                  'Ville',
                  Icons.location_city,
                  villeController,
                ),
                const SizedBox(height: 20),
                champ(
                  'Province',
                  Icons.map_outlined,
                  provinceController,
                ),
                const SizedBox(height: 20),
                champ(
                  'Code postal',
                  Icons.markunread_mailbox_outlined,
                  codePostalController,
                  estCodePostal: true,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: enregistrer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.jaune,
                      foregroundColor: AppColors.noir,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Enregistrer',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget champ(
    String titre,
    IconData icone,
    TextEditingController controller, {
    bool estCodePostal = false,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: titre,
        prefixIcon: Icon(
          icone,
          color: AppColors.bleu,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Ce champ est obligatoire';
        }

        if (estCodePostal &&
            !RegExp(r'^[A-Z]\d[A-Z] ?\d[A-Z]\d$')
                .hasMatch(value.trim().toUpperCase())) {
          return 'Code postal invalide';
        }

        return null;
      },
    );
  }
}