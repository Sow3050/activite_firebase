// =============================================================================
// CONTRÔLEUR – RedacteurController
// Centralise TOUS les accès à Firestore et expose les opérations CRUD.
// Les vues n'utilisent jamais FirebaseFirestore directement : elles appellent
// uniquement les méthodes de cette classe (injection de dépendance).
// =============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  /// Instance Firestore. Elle peut être remplacée par une fausse base
  /// (FakeFirebaseFirestore) dans les tests ; sinon c'est la vraie base.
  final FirebaseFirestore _firestore;

  RedacteurController({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Nom de la collection dans Firestore.
  static const String collection = 'redacteurs';

  /// READ – Flux temps réel de la collection "redacteurs".
  /// Chaque ajout, modification ou suppression envoie automatiquement
  /// une nouvelle liste aux vues qui l'écoutent (StreamBuilder).
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection(collection).orderBy('nom').snapshots();

  /// CREATE – Ajoute un nouveau document (Firestore génère l'id).
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    try {
      await _firestore.collection(collection).add({
        'nom': nom,
        'specialite': specialite,
      });
    } on FirebaseException catch (e) {
      throw Exception('Ajout impossible : ${e.message}');
    }
  }

  /// UPDATE – Met à jour le nom et la spécialité du document [id].
  Future<void> modifierRedacteur(String id, String nom, String specialite) async {
    try {
      await _firestore.collection(collection).doc(id).update({
        'nom': nom,
        'specialite': specialite,
      });
    } on FirebaseException catch (e) {
      throw Exception('Modification impossible : ${e.message}');
    }
  }

  /// DELETE – Supprime le document [id].
  Future<void> supprimerRedacteur(String id) async {
    try {
      await _firestore.collection(collection).doc(id).delete();
    } on FirebaseException catch (e) {
      throw Exception('Suppression impossible : ${e.message}');
    }
  }
}
