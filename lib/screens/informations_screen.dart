import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';

class InformationsScreen extends StatefulWidget {
  const InformationsScreen({super.key});

  @override
  State<InformationsScreen> createState() =>
      _InformationsScreenState();
}

class _InformationsScreenState
    extends State<InformationsScreen> {
  final _formKey = GlobalKey<FormState>();

  final nomController = TextEditingController();
  final emailController = TextEditingController();
  final telephoneController = TextEditingController();

  bool chargement = true;
  bool sauvegarde = false;

  @override
  void initState() {
    super.initState();
    chargerInformations();
  }

  Future<void> chargerInformations() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      setState(() {
        nomController.text = prefs.getString('profil_nom') ?? '';
        emailController.text = prefs.getString('profil_email') ?? '';
        telephoneController.text =
            prefs.getString('profil_telephone') ?? '';
        chargement = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        chargement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur de chargement'),
        ),
      );
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    super.dispose();
  }

  Future<void> enregistrer() async {
    if (sauvegarde || chargement) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      sauvegarde = true;
    });

    final nom = nomController.text.trim();
    final email = emailController.text.trim();
    final telephone = telephoneController.text.trim();

    try {
      final prefs = await SharedPreferences.getInstance();

      final resultats = await Future.wait([
        prefs.setString('profil_nom', nom),
        prefs.setString('profil_email', email),
        prefs.setString('profil_telephone', telephone),
      ]);

      if (resultats.contains(false)) {
        throw Exception('Erreur de sauvegarde');
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Informations enregistrées avec succès !',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur de sauvegarde'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          sauvegarde = false;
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
          'Mes informations',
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
                constraints:
                    const BoxConstraints(maxWidth: 420),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(24),
                    shrinkWrap: true,
                    children: [
                      const CircleAvatar(
                        radius: 45,
                        backgroundColor: AppColors.jaune,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: AppColors.bleu,
                        ),
                      ),
                      const SizedBox(height: 25),
                      const Text(
                        'Informations personnelles',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),
                      TextFormField(
                        controller: nomController,
                        enabled: !sauvegarde,
                        decoration: decoration(
                          'Nom et prénom',
                          Icons.person_outline,
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Veuillez saisir votre nom';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: emailController,
                        enabled: !sauvegarde,
                        keyboardType:
                            TextInputType.emailAddress,
                        decoration: decoration(
                          'Adresse courriel',
                          Icons.email_outlined,
                        ),
                        validator: (value) {
                          if (value == null ||
                              !RegExp(
                                r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                              ).hasMatch(value.trim())) {
                            return 'Adresse courriel invalide';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: telephoneController,
                        enabled: !sauvegarde,
                        keyboardType: TextInputType.phone,
                        decoration: decoration(
                          'Téléphone',
                          Icons.phone_outlined,
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Veuillez saisir votre téléphone';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed:
                              sauvegarde ? null : enregistrer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.jaune,
                            foregroundColor: AppColors.noir,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            sauvegarde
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

  InputDecoration decoration(
    String titre,
    IconData icone,
  ) {
    return InputDecoration(
      labelText: titre,
      prefixIcon: Icon(
        icone,
        color: AppColors.bleu,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}