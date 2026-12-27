// =============================================================================
// VUE – PageAccueil
// Page d'accueil de Magazine Infos : titre, image de couverture, description,
// icônes et rubriques, plus le menu Drawer vers les pages rédacteurs.
// Le contrôleur est créé UNE fois ici et transmis aux pages (injection).
// =============================================================================

import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key, RedacteurController? controller})
      : controller = controller ?? RedacteurController();

  /// Contrôleur partagé par toutes les pages rédacteurs.
  final RedacteurController controller;

  /// Ferme le Drawer puis ouvre la page demandée.
  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context); // ferme le menu
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),

      // ---- Menu de navigation ------------------------------------------------
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pink),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Magazine Infos',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () => _ouvrir(context, AjoutRedacteurPage(controller: controller)),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des Rédacteurs'),
              onTap: () => _ouvrir(context, RedacteurInfoPage(controller: controller)),
            ),
          ],
        ),
      ),

      // ---- Contenu de la page -------------------------------------------------
      body: ListView(
        children: const [
          Image(
            image: AssetImage('assets/images/couverture.jpg'),
            height: 220,
            fit: BoxFit.cover,
          ),
          SectionTitre(
            titre: 'Bienvenue au Magazine Infos',
            sousTitre: 'Votre magazine numérique, votre source d\'inspiration',
          ),
          SectionIcone(),
          SectionTexte(
            texte: 'Magazine Infos est bien plus qu\'un simple magazine d\'informations. '
                'C\'est votre passerelle vers le monde, une source inestimable de '
                'connaissances et d\'opinions éclairées. Chaque semaine, nos rédacteurs '
                'vous proposent des articles sur l\'actualité, la mode et le sport.',
          ),
          SectionService(),
        ],
      ),
    );
  }
}
