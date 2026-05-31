import 'dart:math';
import 'package:flutter/foundation.dart'; // ChangeNotifier uniquement

import '../models/diffusion.dart';
import '../models/emission.dart';

/// Contrôleur principal de l'application.
/// Expose les données et les actions à la Vue sans jamais
/// contenir de code d'affichage.
class EmissionController extends ChangeNotifier {
  // ── État interne (liste privée d'émissions) ──────────────
  List<Emission> _emissions = [];
  Emission? _emissionSelectionnee;
  final Random _random = Random();

  // ── Accesseurs publics (lecture seule pour la Vue) ────────

  /// Liste complète des émissions disponibles.
  List<Emission> get emissions => List.unmodifiable(_emissions);

  /// Émission actuellement sélectionnée (pour la page de détail).
  Emission? get emissionSelectionnee => _emissionSelectionnee;

  // ─────────────────────────────────────────────────────────
  //  Chargement des données (données simulées / mockées)
  // ─────────────────────────────────────────────────────────

  /// Charge la liste des émissions disponibles.
  /// Dans une vraie application, cela ferait appel à une API ou
  /// une base de données locale.
  void chargerEmissions() {
    _emissions = [
      const Emission(
        id: 'documentaires',
        nom: 'Documentaires',
        chaineRadio: 'Radio 4',
        cheminImage: 'assets/images/documentaires.jpg',
      ),
      const Emission(
        id: 'mode',
        nom: 'Tendances Mode',
        chaineRadio: 'Radio 3',
        cheminImage: 'assets/images/mode.jpg',
      ),
      const Emission(
        id: 'crime',
        nom: 'Enquêtes Criminelles',
        chaineRadio: 'Radio 2',
        cheminImage: 'assets/images/crime.jpg',
      ),
      const Emission(
        id: 'foot',
        nom: 'Match de Foot',
        chaineRadio: 'Radio 5',
        cheminImage: 'assets/images/foot.jpg',
      ),
      const Emission(
        id: 'meteo',
        nom: 'Streaming Météo',
        chaineRadio: 'Radio 1',
        cheminImage: 'assets/images/meteo.jpg',
      ),
      const Emission(
        id: 'news',
        nom: 'Que des news',
        chaineRadio: 'Radio 4',
        cheminImage: 'assets/images/news.jpg',
      ),
    ];
    // Notifie la Vue que les données ont changé
    notifyListeners();
  }

  // ─────────────────────────────────────────────────────────
  //  Action : sélection d'une émission
  // ─────────────────────────────────────────────────────────

  /// Enregistre l'émission sélectionnée par l'utilisateur.
  /// La navigation effective reste à la charge de la Vue.
  Emission onEmissionSelectionnee(Emission emission) {
    _emissionSelectionnee = emission;
    notifyListeners();
    return emission; // retourne l'émission pour que la Vue puisse naviguer
  }

  // ─────────────────────────────────────────────────────────
  //  Logique métier : génération des diffusions aléatoires
  // ─────────────────────────────────────────────────────────

  /// Génère [nombre] diffusions aléatoires pour une émission.
  /// Cette logique appartient au contrôleur (ou au modèle),
  /// pas à la Vue.
  List<Diffusion> genererDiffusions(Emission emission, {int nombre = 5}) {
    final numeros = List.generate(nombre, (i) => i + 1)..shuffle(_random);
    return List.generate(nombre, (i) {
      final mois = _random.nextInt(12) + 1;
      final jour = _random.nextInt(28) + 1;
      return Diffusion(
        nom: 'Diffusion ${numeros[i]}',
        date: DateTime(2023, mois, jour),
      );
    });
  }

  /// Filtre les émissions dont le nom contient [recherche] (insensible à la casse).
  List<Emission> rechercherEmissions(String recherche) {
    if (recherche.isEmpty) return emissions;
    final query = recherche.toLowerCase();
    return _emissions
        .where((e) =>
    e.nom.toLowerCase().contains(query) ||
        e.chaineRadio.toLowerCase().contains(query))
        .toList();
  }
}