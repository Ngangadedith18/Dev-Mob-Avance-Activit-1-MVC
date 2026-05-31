import 'package:flutter/material.dart';

import '../models/emission.dart';

/// Carte visuelle d'une émission.
/// Affiche l'image (avec Hero), le nom et la chaîne radio.
class CarteEmission extends StatelessWidget {
  /// L'émission à afficher (donnée par le contrôleur via la grille).
  final Emission emission;

  /// Callback déclenché au tap — remonté au contrôleur via HomePage.
  final VoidCallback onTap;

  const CarteEmission({
    super.key,
    required this.emission,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GestureDetector(
          onTap: onTap, // la logique de navigation reste dans HomePage
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image avec Hero ─────────────
              Hero(
                tag: emission.id,
                child: Image.asset(
                  emission.cheminImage,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 40),
                  ),
                ),
              ),

              // ── Nom et chaîne ───────────────
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      emission.nom,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      emission.chaineRadio,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}