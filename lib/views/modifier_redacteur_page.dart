// =============================================================================
// VUE – ModifierRedacteurPage (UPDATE)
// Formulaire prérempli avec les données du rédacteur, puis mise à jour
// dans Firestore via le contrôleur.
// =============================================================================

import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class ModifierRedacteurPage extends StatefulWidget {
  const ModifierRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  /// Rédacteur à modifier (objet du Model).
  final Redacteur redacteur;

  /// Contrôleur injecté depuis la page précédente.
  final RedacteurController controller;

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    // Préremplissage des champs avec les données actuelles.
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(text: widget.redacteur.specialite);
  }

  String? _champObligatoire(String? valeur, String libelle) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Veuillez saisir $libelle';
    }
    return null;
  }

  /// Valide puis enregistre les modifications via le contrôleur.
  Future<void> _enregistrerModifications() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.modifierRedacteur(
        widget.redacteur.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Succès'),
          content: const Text('Rédacteur modifié avec succès !'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context); // retour à la liste
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le Rédacteur'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _champObligatoire(v, 'le nom'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _specialiteController,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  prefixIcon: Icon(Icons.work),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _champObligatoire(v, 'la spécialité'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: _enCours ? null : _enregistrerModifications,
                child: const Text('Enregistrer les modifications'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
