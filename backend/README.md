# Backend Logement Étudiant

API REST Spring Boot (port 8081), base de données H2 enregistrée dans `backend/data/`.

## Lancement

- `cd backend`
- `./mvnw spring-boot:run`

Au premier démarrage, 15 annonces de départ sont ajoutées automatiquement.

## Endpoints annonces

- `GET /api/annonces` : liste des annonces
- `GET /api/annonces/{id}` : une annonce (404 si elle n'existe pas)
- `POST /api/annonces` : crée une annonce (201, ou 400 avec la liste des erreurs)
- `PUT /api/annonces/{id}` : modifie une annonce
- `DELETE /api/annonces/{id}` : supprime une annonce

## Endpoints utilisateurs

- `GET /api/users` : liste des utilisateurs
- `GET /api/users/{id}` : un utilisateur
- `POST /api/users` : crée un utilisateur (201, 409 si l'email existe déjà)

## Exemple d'annonce (JSON)

    {
      "titre": "Chambre meublée près de l'ISET",
      "prix": 180,
      "type": "chambre",
      "quartier": "Zarzouna",
      "dateDisponibilite": "2026-12-01",
      "contact": "22123456",
      "meuble": true
    }