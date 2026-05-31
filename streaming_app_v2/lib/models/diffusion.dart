/// Représente une diffusion (épisode) d'une émission.
class Diffusion {
  /// Nom de la diffusion, ex. "Diffusion 3".
  final String nom;

  /// Date de diffusion au format ISO 8601 : YYYY-MM-DD.
  final DateTime date;

  const Diffusion({
    required this.nom,
    required this.date,
  });

  /// Formate la date en chaîne lisible : "YYYY-M-D".
  String get dateFormatee =>
      '${date.year}-${date.month}-${date.day.toString().padLeft(2, '0')}';

  // ── Règle métier : une diffusion est récente si < 6 mois ──
  bool get estRecente {
    final maintenant = DateTime.now();
    return maintenant.difference(date).inDays < 180;
  }

  @override
  String toString() => 'Diffusion($nom, date: $dateFormatee)';
}