// Tests du Model, du Controller et du formulaire d'ajout.
// Ils utilisent une FAUSSE base Firestore en mémoire (fake_cloud_firestore) :
// pas besoin d'Internet ni de vrai projet Firebase.
//
// Installer d'abord :  flutter pub add --dev fake_cloud_firestore
// Lancer avec      :  flutter test

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/views/ajout_redacteur_page.dart';

void main() {
  late FakeFirebaseFirestore fausseBase;
  late RedacteurController controller;

  setUp(() {
    fausseBase = FakeFirebaseFirestore();
    controller = RedacteurController(firestore: fausseBase);
  });

  group('Model Redacteur', () {
    test('toMap ne contient que nom et specialite', () {
      final r = Redacteur(id: 'abc', nom: 'Eric Lamotte', specialite: 'Mode');
      expect(r.toMap(), {'nom': 'Eric Lamotte', 'specialite': 'Mode'});
    });

    test('fromFirestore utilise l\'id du document', () async {
      final ref = await fausseBase
          .collection('redacteurs')
          .add({'nom': 'Christelle Fabien', 'specialite': 'News'});
      final doc = await ref.get();

      final r = Redacteur.fromFirestore(doc);

      expect(r.id, ref.id);
      expect(r.nom, 'Christelle Fabien');
      expect(r.specialite, 'News');
    });
  });

  group('RedacteurController (CRUD)', () {
    test('ajouterRedacteur crée un document', () async {
      await controller.ajouterRedacteur('Alfonse Christian', 'People');

      final docs = (await fausseBase.collection('redacteurs').get()).docs;
      expect(docs.length, 1);
      expect(docs.first['nom'], 'Alfonse Christian');
    });

    test('redacteursStream renvoie les rédacteurs en temps réel', () async {
      await controller.ajouterRedacteur('Francois Delehele', 'Sport');
      final snapshot = await controller.redacteursStream.first;
      expect(snapshot.docs.length, 1);
    });

    test('modifierRedacteur met à jour le document', () async {
      await controller.ajouterRedacteur('Christine Delaplanque', 'Mode');
      final id = (await fausseBase.collection('redacteurs').get()).docs.first.id;

      await controller.modifierRedacteur(id, 'Christine Delaplanque', 'People');

      final doc = await fausseBase.collection('redacteurs').doc(id).get();
      expect(doc['specialite'], 'People');
    });

    test('supprimerRedacteur supprime le document', () async {
      await controller.ajouterRedacteur('Eric Lamotte', 'Mode');
      final id = (await fausseBase.collection('redacteurs').get()).docs.first.id;

      await controller.supprimerRedacteur(id);

      final docs = (await fausseBase.collection('redacteurs').get()).docs;
      expect(docs, isEmpty);
    });
  });

  group('Formulaire d\'ajout', () {
    testWidgets('refuse les champs vides', (tester) async {
      await tester.pumpWidget(MaterialApp(home: AjoutRedacteurPage(controller: controller)));

      await tester.tap(find.text('Ajouter le rédacteur'));
      await tester.pump();

      expect(find.text('Veuillez saisir le nom'), findsOneWidget);
      expect(find.text('Veuillez saisir la spécialité'), findsOneWidget);
      expect((await fausseBase.collection('redacteurs').get()).docs, isEmpty);
    });

    testWidgets('enregistre un rédacteur valide', (tester) async {
      await tester.pumpWidget(MaterialApp(home: AjoutRedacteurPage(controller: controller)));

      await tester.enterText(find.byType(TextFormField).at(0), '  Eric Lamotte  ');
      await tester.enterText(find.byType(TextFormField).at(1), 'Mode');
      await tester.tap(find.text('Ajouter le rédacteur'));
      await tester.pumpAndSettle();

      expect(find.text('Rédacteur ajouté avec succès !'), findsOneWidget);
      final docs = (await fausseBase.collection('redacteurs').get()).docs;
      expect(docs.single['nom'], 'Eric Lamotte'); // espaces retirés par trim()
    });
  });
}
