# Restaurant Manager

Application de bureau permettant de gérer l'activité quotidienne d'un
restaurant : menus, clients, commandes, cuisine et tableau de bord.

## Fonctionnalités

- Gestion des menus : ajout, modification, suppression et consultation.
- Gestion des commandes et association à un client.
- Suivi de l'état des commandes depuis l'espace cuisine.
- Consultation des commandes d'un client.
- Tableau de bord avec indicateurs et commandes récentes.

## Technologies utilisées

- Java 17
- JavaFX 21 et FXML
- Maven
- MySQL
- JDBC
- Eclipse

## Structure du projet

```text
src/main/java/
├── controllers/   Contrôleurs JavaFX
├── database/      Connexion et accès aux données (DAO)
└── models/        Entités de l'application

src/main/resources/views/  Interfaces FXML
database/                  Script de création de la base MySQL
```

## Installation

### Prérequis

- JDK 17 ou une version compatible
- Maven
- MySQL

### Base de données

1. Démarrer MySQL.
2. Exécuter le fichier `database/restaurant_db.sql`.
3. Par défaut, l'application utilise :
   - URL : `jdbc:mysql://localhost:3306/restaurant_db`
   - utilisateur : `root`
   - mot de passe vide

Les paramètres peuvent être personnalisés avec les variables d'environnement
`RESTAURANT_DB_URL`, `RESTAURANT_DB_USER` et `RESTAURANT_DB_PASSWORD`.

### Lancement

Depuis le dossier du projet :

```bash
mvn clean javafx:run
```

Dans Eclipse, le projet peut aussi être importé avec
`File > Import > Existing Maven Projects`.

## Auteur

Projet académique réalisé par Abdessamad EL GHAZOUANI et Hamad Ghizlane.
