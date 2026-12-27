// =============================================================================
// VUE – SupprimerRedacteurPage (DELETE)
// Page de confirmation ; si l'utilisateur confirme, le contrôleur supprime
// le document puis une boîte de dialogue confirme la suppression.
// =============================================================================

import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  final Redacteur redacteur;
  final RedacteurController controller;

  /// Style personnalisé du bouton "Supprimer le rédacteur".
  static final ButtonStyle _styleSupprimer = ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  );

  /// Supprime via le contrôleur, affiche la confirmation, puis revient à la liste.
  Future<void> _supprimer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Suppression réussie'),
          content: Text('Le rédacteur "${redacteur.nom}" a été supprimé.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (context.mounted) Navigator.pop(context); // retour à la liste
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber_rounded, size: 72, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Voulez-vous vraiment supprimer le rédacteur "${redacteur.nom}" ?',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 6),
              Text(
                'Spécialité : ${redacteur.specialite}',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: _styleSupprimer,
                onPressed: () => _supprimer(context),
                icon: const Icon(Icons.delete),
                label: const Text('Supprimer le rédacteur'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Annuler'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
