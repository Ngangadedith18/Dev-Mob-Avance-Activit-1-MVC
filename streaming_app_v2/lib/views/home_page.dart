import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'grille_emissions.dart';

/// Page principale de l'application.
/// Utilise le [EmissionController] pour obtenir la liste des émissions.
class HomePage extends StatefulWidget {
  /// Le contrôleur injecté depuis main.dart.
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Index de l'onglet actif
  int _indexOnglet = 0;

  @override
  void initState() {
    super.initState();
    // Chargement des émissions au démarrage de la page
    widget.controller.chargerEmissions();
  }

  /// Callback déclenché lorsqu'un utilisateur tape sur une émission.
  /// La Vue délègue la sélection au contrôleur, puis navigue.
  void _onEmissionTapped(Emission emission) {
    // 1. On informe le contrôleur de la sélection
    final emissionChoisie =
    widget.controller.onEmissionSelectionnee(emission);

    // 2. La Vue effectue la navigation avec l'émission retournée
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          emission: emissionChoisie,
          controller: widget.controller,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ─────────────────────────────
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Icon(Icons.search),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        titleSpacing: 4,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.menu),
          ),
        ],
      ),

      // ── Body : écoute le contrôleur via AnimatedBuilder ──
      // AnimatedBuilder se reconstruit automatiquement lorsque
      // le contrôleur appelle notifyListeners().
      body: AnimatedBuilder(
        animation: widget.controller,
        builder: (context, _) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Center(
              child: GrilleEmissions(
                emissions: widget.controller.emissions,
                onEmissionTapped: _onEmissionTapped,
              ),
            ),
          );
        },
      ),

      // ── BottomNavigationBar ─────────────────
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _indexOnglet,
        onTap: (index) => setState(() => _indexOnglet = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}