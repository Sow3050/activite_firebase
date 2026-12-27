// =============================================================================
// VUE – AjoutRedacteurPage (CREATE)
// Formulaire avec validation : nom et spécialité, puis enregistrement
// dans Firestore via le contrôleur.
// =============================================================================

import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key, required this.controller});

  /// Contrôleur injecté depuis la page d'accueil.
  final RedacteurController controller;

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  /// Clé du formulaire : permet de lancer la validation de tous les champs.
  final _formKey = GlobalKey<FormState>();

  /// Contrôleurs des deux champs de texte.
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();

  /// Vrai pendant l'envoi vers Firestore (évite les doubles clics).
  bool _enCours = false;

  /// Style du bouton d'ajout.
  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    backgroundColor: Colors.pink,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  );

  /// Règle de validation commune aux deux champs.
  String? _champObligatoire(String? valeur, String libelle) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Veuillez saisir $libelle';
    }
    return null;
  }

  /// Valide le formulaire, puis ajoute le rédacteur via le contrôleur.
  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      _nomController.clear();
      _specialiteController.clear();
      await _afficherSuccesDialog();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  /// Boîte de dialogue de succès ; OK ferme la boîte et revient en arrière.
  Future<void> _afficherSuccesDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Succès'),
        content: const Text('Rédacteur ajouté avec succès !'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (mounted) Navigator.pop(context); // retour à la page précédente
  }

  @override
  void dispose() {
    // Libère la mémoire des contrôleurs de texte.
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un Rédacteur'),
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
                textCapitalization: TextCapitalization.words,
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
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  prefixIcon: Icon(Icons.work),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => _champObligatoire(v, 'la spécialité'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: stylebouton,
                onPressed: _enCours ? null : _ajouterRedacteur,
                child: _enCours
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Ajouter le rédacteur'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
