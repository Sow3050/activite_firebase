// =============================================================================
// MODÈLE – Redacteur
// Représente les données d'un rédacteur : id, nom, spécialité.
// Aucune interface graphique, aucune navigation, aucun accès direct à Firestore :
// la classe sait seulement convertir un document Firestore en objet Dart
// (fromFirestore) et un objet Dart en Map pour Firestore (toMap).
// =============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  /// Identifiant du document Firestore (généré automatiquement par Firestore).
  final String id;

  /// Nom complet du rédacteur.
  final String nom;

  /// Spécialité du rédacteur (ex : Sport, Mode, News).
  final String specialite;

  Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  /// Crée un Redacteur à partir d'un document Firestore.
  /// L'id vient du document lui-même (doc.id), pas d'un champ.
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    return Redacteur(
      id: doc.id,
      nom: data['nom'] ?? '',
      specialite: data['specialite'] ?? '',
    );
  }

  /// Convertit l'objet en Map pour l'envoyer à Firestore.
  /// L'id n'est pas inclus : c'est l'identifiant du document.
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }
}
