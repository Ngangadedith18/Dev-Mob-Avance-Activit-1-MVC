/// Représente une émission de streaming.
/// Contient uniquement les données et leur logique métier.
class Emission {
  /// Identifiant unique de l'émission (utilisé pour le Hero tag).
  final String id;

  /// Nom affiché de l'émission.
  final String nom;

  /// Chaîne radio qui diffuse l'émission.
  final String chaineRadio;

  /// Chemin vers l'image locale (asset).
  final String cheminImage;

  const Emission({
    required this.id,
    required this.nom,
    required this.chaineRadio,
    required this.cheminImage,
  });

  // ── Règle métier : un nom d'émission est valide s'il n'est pas vide ──
  bool get estValide => nom.isNotEmpty && chaineRadio.isNotEmpty;

  @override
  String toString() =>
      'Emission(id: $id, nom: $nom, chaine: $chaineRadio)';
}