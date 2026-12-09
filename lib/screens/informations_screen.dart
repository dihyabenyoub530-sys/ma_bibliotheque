import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class InformationsScreen extends StatefulWidget {
  const InformationsScreen({super.key});

  @override
  State<InformationsScreen> createState() =>
      _InformationsScreenState();
}

class _InformationsScreenState
    extends State<InformationsScreen> {
  static String nom = '';
  static String email = '';
  static String telephone = '';

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nomController;
  late final TextEditingController emailController;
  late final TextEditingController telephoneController;

  @override
  void initState() {
    super.initState();

    nomController = TextEditingController(text: nom);
    emailController = TextEditingController(text: email);
    telephoneController =
        TextEditingController(text: telephone);
  }

  @override
  void dispose() {
    nomController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    super.dispose();
  }

  void enregistrer() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    nom = nomController.text.trim();
    email = emailController.text.trim();
    telephone = telephoneController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Informations enregistrées avec succès !',
        ),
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
          'Mes informations',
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
                  keyboardType: TextInputType.emailAddress,
                  decoration: decoration(
                    'Adresse courriel',
                    Icons.email_outlined,
                  ),
                  validator: (value) {
                    if (value == null ||
                        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                            .hasMatch(value.trim())) {
                      return 'Adresse courriel invalide';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: telephoneController,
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
                    onPressed: enregistrer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.jaune,
                      foregroundColor: AppColors.noir,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(12),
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