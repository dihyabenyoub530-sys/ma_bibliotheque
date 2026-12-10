import 'package:flutter/material.dart';
import 'screens/accueil_screen.dart';
import 'theme/app_theme.dart';
import 'services/commande_service.dart';
import 'services/favoris_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CommandeService.chargerCommandes();
  await FavorisService.chargerFavoris();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Bibliothèque',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const AccueilScreen(),
    );
  }
}