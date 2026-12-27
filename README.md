# Activité n°3 – Gestion des rédacteurs pour Magazine Infos

Application Flutter Android qui gère les rédacteurs du magazine numérique
« Magazine Infos » : **ajout, liste en temps réel, modification et suppression**,
avec stockage dans **Firebase Cloud Firestore** et une architecture **MVC**.

## Fonctionnalités

| Écran | Rôle | Opération |
|---|---|---|
| Accueil | Titre, couverture, description, icônes, rubriques, menu Drawer | – |
| Ajouter un Rédacteur | Formulaire validé (nom, spécialité) | Create |
| Informations des Rédacteurs | Liste en temps réel (StreamBuilder), icônes Modifier / Supprimer | Read |
| Modifier le Rédacteur | Formulaire prérempli | Update |
| Supprimer le Rédacteur | Page de confirmation + boîte de dialogue | Delete |

## Architecture MVC

```
lib/
├── main.dart                         # Initialise Firebase, lance MonApplication
├── models/
│   └── redacteur.dart                # Model : id, nom, specialite, fromFirestore(), toMap()
├── controllers/
│   └── redacteur_controller.dart     # Controller : TOUS les accès Firestore (CRUD)
├── views/
│   ├── page_accueil.dart             # Accueil + Drawer ; crée le contrôleur et l'injecte
│   ├── ajout_redacteur_page.dart     # Create
│   ├── redacteur_info_page.dart      # Read (temps réel)
│   ├── modifier_redacteur_page.dart  # Update
│   └── supprimer_redacteur_page.dart # Delete
└── widgets/
    ├── section_titre.dart            # Titre + description
    ├── section_texte.dart            # Texte de présentation
    ├── section_icone.dart            # Icônes Tel / Mail / Partage
    └── section_service.dart          # Images des rubriques
```

- **Model** : aucune interface ni navigation ; convertit les documents Firestore.
- **Controller** : seule classe qui utilise `FirebaseFirestore` ; méthodes
  `redacteursStream`, `ajouterRedacteur`, `modifierRedacteur`, `supprimerRedacteur`,
  avec gestion des erreurs (`try/catch`).
- **Views** : affichent et récupèrent les actions ; elles reçoivent le contrôleur
  par leur constructeur (injection de dépendance) et ne touchent jamais Firestore.

## Firestore

| Collection | Document | Champs |
|---|---|---|
| `redacteurs` | ID généré automatiquement | `nom` : string ; `specialite` : string |

## Installation

```bash
flutter create activite_firebase
cd activite_firebase
flutter pub add firebase_core cloud_firestore
flutter pub add --dev fake_cloud_firestore
```

1. Remplacer `lib/`, `test/` et ajouter `assets/` (images de l'accueil).
2. Dans `pubspec.yaml`, sous `flutter:`, déclarer les images :
   ```yaml
   flutter:
     uses-material-design: true
     assets:
       - assets/images/
   ```
3. Console Firebase : créer le projet `activitefirebase`, une base **Cloud Firestore**
   et la collection `redacteurs`.
4. Ajouter une application **Android** avec l'identifiant `com.example.activite_firebase`
   (voir `android/app/build.gradle.kts`), télécharger `google-services.json` et le placer
   dans `android/app/`.
5. Modifier les fichiers Gradle : voir `android_config/GRADLE_FIREBASE.md`.
6. Lancer :
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

> Règles Firestore en **mode test** : acceptables seulement pendant le développement,
> jamais pour une application publiée.

## Tests

```bash
flutter test
```

Les tests utilisent une fausse base Firestore en mémoire (`fake_cloud_firestore`) et
vérifient : la conversion du Model, les 4 opérations CRUD du Controller, la validation
du formulaire et l'enregistrement d'un rédacteur valide (avec `trim()`).

## Test manuel

1. Menu ☰ → **Ajouter un Rédacteur** → saisir nom et spécialité → message de succès.
2. Vérifier le nouveau document dans la console Firebase (collection `redacteurs`).
3. Menu ☰ → **Informations des Rédacteurs** → le rédacteur apparaît.
4. Ajouter ou modifier un document directement dans la console : la liste se met à jour
   seule (temps réel).
5. ✏️ → modifier la spécialité → « Rédacteur modifié avec succès ! ».
6. 🗑️ → confirmer → « Suppression réussie » ; le rédacteur disparaît de la liste et de Firestore.
