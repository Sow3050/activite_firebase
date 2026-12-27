// WIDGET RÉUTILISABLE – SectionTexte
// Affiche un paragraphe descriptif sur le magazine.

import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key, required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        texte,
        textAlign: TextAlign.justify,
        style: const TextStyle(fontSize: 15, height: 1.4),
      ),
    );
  }
}
