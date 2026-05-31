import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../models/emission.dart';
import 'carte_emission.dart';

/// Grille réactive affichant toutes les émissions disponibles.
/// [emissions] : liste fournie par le contrôleur.
/// [onEmissionTapped] : callback remonté à la HomePage.
class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final void Function(Emission) onEmissionTapped;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onEmissionTapped,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 8,
      // Transformation de chaque émission en CarteEmission
      children: emissions
          .map(
            (emission) => CarteEmission(
          emission: emission,
          onTap: () => onEmissionTapped(emission),
        ),
      )
          .toList(),
    );
  }
}