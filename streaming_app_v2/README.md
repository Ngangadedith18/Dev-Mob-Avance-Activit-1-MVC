# streaming_app_v2

# Application d'Émissions de Streaming — Version MVC

## Description

Application Flutter affichant une liste d'émissions de streaming,
développée selon l'architecture **MVC (Modèle – Vue – Contrôleur)**.

---

## Structure du projet

```
lib/
├── main.dart                        ← Point d'entrée, assemblage des couches
├── models/
│   ├── emission.dart                ← Modèle : données d'une émission
│   └── diffusion.dart               ← Modèle : données d'une diffusion
├── controllers/
│   └── emission_controller.dart     ← Contrôleur : logique métier
└── views/
    ├── home_page.dart               ← Vue : écran principal
    ├── grille_emissions.dart        ← Vue : grille responsive
    ├── carte_emission.dart          ← Vue : carte individuelle
    └── detail_page.dart             ← Vue : page de détail
test/
└── emission_controller_test.dart    ← Tests unitaires
```

---

## Répartition des responsabilités MVC

### Modèle (`models/`)
- Contient uniquement des **classes Dart pures**.
- **Aucun** import `package:flutter/material.dart`.
- `Emission` : id, nom, chaîne radio, chemin image + règle `estValide`.
- `Diffusion` : nom, date + méthodes `dateFormatee` et `estRecente`.

### Contrôleur (`controllers/`)
- `EmissionController` hérite de `ChangeNotifier`.
- Gère la **liste privée** d'émissions.
- Expose `chargerEmissions()`, `genererDiffusions()`, `rechercherEmissions()`.
- **Pas de widgets**, **pas de BuildContext**.
- Notifie les Vues via `notifyListeners()`.

### Vue (`views/`)
- Widgets **StatelessWidget / StatefulWidget**.
- **Aucune logique métier** : uniquement affichage + capture d'événements.
- Reçoit les données via **constructeur** (injection).
- Remonte les interactions au contrôleur via **callbacks**.

---

## Échanges entre les couches

```
┌────────────────────────────────────────────────────┐
│                     main.dart                      │
│   Crée EmissionController → injecte dans HomePage │
└────────────────────────────────────────────────────┘
         │ controller
         ▼
┌─────────────────────┐      chargerEmissions()     ┌──────────────────────┐
│      VUE            │ ──────────────────────────▶ │    CONTRÔLEUR        │
│  (HomePage,         │                             │ (EmissionController) │
│   GrilleEmissions,  │ ◀────────────────────────── │                      │
│   CarteEmission,    │   notifyListeners()         │  ──────────────────  │
│   DetailPage)       │   Liste<Emission>            │  genererDiffusions() │
└─────────────────────┘                             └──────────────────────┘
         │ onEmissionTapped()                                  │
         │ (callback remonté)                                  │ lit/écrit
         ▼                                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                         MODÈLE                                          │
│               Emission       Diffusion                                  │
│          (données pures Dart, sans Flutter)                             │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## Installation et exécution

```bash
# 1. Installer les dépendances
flutter pub get

# 2. Lancer sur un émulateur ou un appareil connecté
flutter run

# 3. Exécuter les tests unitaires (SANS émulateur)
flutter test
```

---

## Tests unitaires

Les tests couvrent :
- **Modèle Emission** : validité, toString
- **Modèle Diffusion** : format de date, ancienneté
- **Contrôleur** : chargement, notification, sélection, génération, recherche

```bash
flutter test test/emission_controller_test.dart
```

---

## Dépendances

| Package | Version | Rôle |
|---|---|---|
| `responsive_grid` | ^2.4.4 | Grille réactive d'images |
| `flutter_lints` | ^3.0.0 | Analyse statique du code |
