import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/diffusion.dart';
import '../models/emission.dart';

/// Page de détail : affiche l'image Hero, le nom, la chaîne
/// et la liste des diffusions (générées par le contrôleur).
class DetailPage extends StatelessWidget {
  final Emission emission;
  final EmissionController controller;

  const DetailPage({
    super.key,
    required this.emission,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Les diffusions sont demandées au CONTRÔLEUR (pas calculées ici)
    final List<Diffusion> diffusions =
    controller.genererDiffusions(emission);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── SliverAppBar avec Hero ───────────
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            // Fond semi-transparent pour garder les icônes lisibles
            backgroundColor: Colors.black54,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            actionsIconTheme: const IconThemeData(color: Colors.white),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(Icons.favorite, color: Colors.white),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: emission.id,
                child: Image.asset(
                  emission.cheminImage,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[400],
                    child: const Icon(Icons.broken_image,
                        size: 60, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),

          // ── Bloc titre ────────────────────────
          SliverToBoxAdapter(
            child: Container(
              color: Colors.purple[700],
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    emission.chaineRadio,
                    style: TextStyle(
                      color: Colors.purple[200],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Liste des diffusions ──────────────
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final Diffusion diffusion = diffusions[index];
                return ListTile(
                  leading: const Icon(Icons.volume_up),
                  title: Text(
                    '${diffusion.nom}  -  Date: ${diffusion.dateFormatee}',
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              },
              childCount: diffusions.length,
            ),
          ),
        ],
      ),
    );
  }
}