// WIDGET RÉUTILISABLE – SectionIcone
// Affiche trois icônes avec étiquette : Tel, Mail, Partage.

import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  /// Construit une icône avec son étiquette en dessous.
  Widget _icone(IconData icone, String libelle) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icone, color: Colors.pink),
        const SizedBox(height: 4),
        Text(libelle, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _icone(Icons.phone, 'TEL'),
          _icone(Icons.mail, 'MAIL'),
          _icone(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }
}
