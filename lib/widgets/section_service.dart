// WIDGET RÉUTILISABLE – SectionService
// Affiche les images des rubriques du magazine (Presse, Mode, Sport).

import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  /// Une image de rubrique avec son nom en dessous.
  Widget _rubrique(String image, String nom) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(image, height: 90, fit: BoxFit.cover, width: double.infinity),
            ),
            const SizedBox(height: 4),
            Text(nom, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _rubrique('assets/images/presse.jpg', 'Presse'),
          _rubrique('assets/images/mode.jpg', 'Mode'),
          _rubrique('assets/images/sport.jpg', 'Sport'),
        ],
      ),
    );
  }
}
