# Logement Étudiant

Application mobile Flutter pour trouver et publier des annonces de logement étudiant à Bizerte (chambres, studios, colocations), avec un backend Spring Boot.

Projet du binôme **Ahmed Lahouel** et **Bassem Ben Romdhane**, ISET Bizerte, Atelier Cross-Platform DSI3.

## Aperçu

Captures d'écran de la version finale :

- Accueil : `docs/captures/accueil.png`
- Détail : `docs/captures/detail.png`
- Favoris : `docs/captures/favoris.png`
- Publier une annonce : `docs/captures/publier.png`
- Mes annonces : `docs/captures/mes-annonces.png`

## Fonctionnalités

- **EF1 et EF2 : squelette de l'application.** 5 écrans (Accueil, Détail, Favoris, Publier, Mes annonces), navigation entre eux et passage de l'annonce choisie au Détail.
- **EF3 : formulaire de publication.** Titre, prix, type (chambre, studio, colocation), quartier, date de disponibilité, meublé et contact, avec validation et messages d'erreur clairs.
- **EF4 : retour de l'annonce publiée.** Après une publication réussie, l'annonce est renvoyée à l'Accueil avec `Navigator.pop`, qui affiche une confirmation et recharge la liste.
- **EF5 : favoris partagés.** L'état des favoris est géré avec Provider. Le cœur d'une annonce est synchronisé entre l'Accueil, le Détail et l'écran Favoris.
- **EF6 : connexion au backend.** Les annonces sont lues (GET), publiées (POST) et supprimées (DELETE) via l'API REST, avec indicateur de chargement et écran d'erreur si le serveur est injoignable.
- **EF7 : persistance locale.** Les favoris et les annonces publiées sont sauvegardés avec `shared_preferences` et retrouvés au redémarrage. Un favori dont l'annonce n'existe plus côté serveur est retiré automatiquement.
- **EF8 : recherche et filtres.** Recherche par titre et quartier, filtres par type, prix maximum et quartier, message « Aucune annonce ne correspond » avec bouton de réinitialisation.
- **Écran Mes annonces.** Liste des annonces publiées depuis cet appareil, avec suppression après confirmation.
- **Thème clair et sombre** (Material 3), qui suit le réglage du téléphone.

## Technologies

- Front : Flutter, Provider, shared_preferences, http, Material 3
- Back : Spring Boot, Spring Data JPA, Bean Validation, base H2 en mode fichier

## API utilisée

Le backend écoute sur le port 8081. Base de l'API : `/api/annonces`.

- `GET /api/annonces` : liste des annonces
- `POST /api/annonces` : crée une annonce (201 si succès, 400 avec la liste des erreurs de validation si les données sont invalides)
- `PUT /api/annonces/{id}` : modifie une annonce
- `DELETE /api/annonces/{id}` : supprime une annonce

Champs d'une annonce :

- `titre` : texte de 3 à 150 caractères
- `prix` : entier strictement positif (en DT par mois)
- `type` : `chambre`, `studio` ou `colocation`
- `quartier` : texte obligatoire
- `dateDisponibilite` : date au format `yyyy-MM-dd`
- `contact` : 8 chiffres
- `meuble` : booléen

Les données sont stockées dans une base H2 fichier (`backend/data/`, ignoré par Git). Au premier démarrage, 15 annonces de départ sont créées. Elles ne sont pas recréées aux démarrages suivants.

## Lancement

Prérequis : JDK, Flutter, un émulateur Android ou un téléphone.

1. Lancer le backend :
   - `cd backend`
   - `./mvnw spring-boot:run` (sous PowerShell : `.\mvnw spring-boot:run`)
   - Vérifier que `http://localhost:8081/api/annonces` renvoie les annonces.
2. Lancer l'application :
   - `cd front`
   - `flutter pub get`
   - `flutter run`

L'adresse du serveur est définie dans `front/lib/services/annonce_service.dart`. Elle vaut `10.0.2.2` pour l'émulateur Android (c'est l'adresse du PC vu depuis l'émulateur). Avec un téléphone réel, il faut mettre l'adresse IP du PC (commande `ipconfig`), être sur le même Wi-Fi et autoriser le port 8081 dans le pare-feu.

## Organisation du projet

- `front/` : application Flutter (`models/`, `screens/`, `widgets/`, `providers/`, `services/`, `theme/`)
- `backend/` : API Spring Boot
- `docs/` : documentation et captures d'écran

## Répartition du travail

Ahmed :
- backend et base de données persistante, gestion des erreurs de validation
- modèle `Annonce` et service API (lecture, création, suppression)
- écran Détail
- favoris avec Provider et leur persistance
- README et APK

Bassem :
- écran Accueil, recherche et filtres
- formulaire de publication (champs, validation, envoi)
- écran Mes annonces et persistance des annonces publiées
- nouveau design (thème clair et sombre, widgets)

Nous avons travaillé avec une branche Git par fonctionnalité, une Pull Request par branche, relue par l'autre membre.

## Sécurité

L'application n'a pas d'authentification. Le contrôleur d'utilisateurs a été retiré du backend pour ne pas stocker de mots de passe en clair.

## Journal IA

Le journal d'utilisation de l'IA (prompts, réponses retenues, modifications et raisons) est ici : **À COMPLÉTER : lien du journal**.

## Version installable

L'APK est disponible dans la section Releases du dépôt (tag `v1.0.0`). Il faut que le backend soit lancé et joignable depuis le téléphone, sinon l'application affiche l'écran d'erreur.
