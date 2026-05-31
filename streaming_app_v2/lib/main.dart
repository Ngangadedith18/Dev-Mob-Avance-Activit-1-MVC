import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  runApp(const MonApplication());
}

/// Racine de l'application.
/// Instancie le [EmissionController] et le passe à [HomePage].
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    // Création du contrôleur (injection de dépendance manuelle)
    final controller = EmissionController();

    return MaterialApp(
      title: 'Émissions en Streaming (MVC)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      // Injection du contrôleur dans la Vue principale
      home: HomePage(controller: controller),
    );
  }
}