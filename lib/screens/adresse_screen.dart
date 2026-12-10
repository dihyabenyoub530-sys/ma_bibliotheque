import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';

class AdresseScreen extends StatefulWidget {
  const AdresseScreen({super.key});

  @override
  State<AdresseScreen> createState() => _AdresseScreenState();
}

class _AdresseScreenState extends State<AdresseScreen> {
  final _formKey = GlobalKey<FormState>();

  final adresseController = TextEditingController();
  final villeController = TextEditingController();
  final provinceController = TextEditingController();
  final codePostalController = TextEditingController();

  bool chargement = true;
  bool enregistrement = false;

  @override
  void initState() {
    super.initState();
    chargerAdresse();
  }

  Future<void> chargerAdresse() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      adresseController.text =
          prefs.getString('profil_adresse') ?? '';

      villeController.text =
          prefs.getString('profil_ville') ?? '';

      provinceController.text =
          prefs.getString('profil_province') ?? '';

      codePostalController.text =
          prefs.getString('profil_code_postal') ?? '';
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Impossible de charger votre adresse.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          chargement = false;
        });
      }
    }
  }

  @override
  void dispose() {
    adresseController.dispose();
    villeController.dispose();
    provinceController.dispose();
    codePostalController.dispose();
    super.dispose();
  }

  Future<void> enregistrer() async {
    if (enregistrement || chargement) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final adresse = adresseController.text.trim();
    final ville = villeController.text.trim();
    final province = provinceController.text.trim();
    final codePostal =
        codePostalController.text.trim().toUpperCase();

    setState(() {
      enregistrement = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();

      final resultats = await Future.wait([
        prefs.setString('profil_adresse', adresse),
        prefs.setString('profil_ville', ville),
        prefs.setString('profil_province', province),
        prefs.setString('profil_code_postal', codePostal),
      ]);

      if (resultats.contains(false)) {
        throw Exception('Erreur de sauvegarde');
      }

      if (!mounted) return;

      codePostalController.text = codePostal;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Adresse enregistrée avec succès !'),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Impossible de sauvegarder votre adresse.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          enregistrement = false;
        });
      }
    }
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
      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Center(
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
                          onPressed:
                              enregistrement ? null : enregistrer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.jaune,
                            foregroundColor: AppColors.noir,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            enregistrement
                                ? 'Enregistrement...'
                                : 'Enregistrer',
                            style: const TextStyle(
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
      enabled: !enregistrement,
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