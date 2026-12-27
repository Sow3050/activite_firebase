// =============================================================================
// Activité n°3 – Gestion des rédacteurs pour Magazine Infos
// Flutter + Firebase Firestore + Architecture MVC
//
//   Model      -> lib/models/redacteur.dart
//   Controller -> lib/controllers/redacteur_controller.dart
//   Views      -> lib/views/*.dart   (+ widgets réutilisables lib/widgets/)
// =============================================================================

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'views/page_accueil.dart';

Future<void> main() async {
  // S'assure que le moteur Flutter est prêt avant d'initialiser Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  // Initialise Firebase (lit android/app/google-services.json).
  await Firebase.initializeApp();
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.pink),
      home: PageAccueil(),
    );
  }
}
