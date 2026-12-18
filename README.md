# Delivery Manager

##  Description
Delivery Manager est une application web de gestion des livraisons. Elle permet à une entreprise d'organiser ses commandes, de gérer les livreurs et de suivre les livraisons facilement.

##  Objectif du projet
L'objectif est de faciliter la gestion des livraisons, organiser les informations et assurer un meilleur suivi des commandes.

##  Technologies utilisées
- HTML5 : structure des pages.
- CSS3 : mise en forme et design.
- PHP : gestion des données et traitement des formulaires.
- MySQL : stockage et gestion des informations.
- SQL : création et manipulation de la base de données.

## Fonctionnalités principales

### Gestion des livraisons
- Ajouter une nouvelle livraison.
- Afficher la liste des livraisons.
- Modifier les informations d'une livraison.
- Supprimer une livraison.
- Consulter les détails de chaque livraison.

### Gestion des livreurs
- Enregistrer les informations des livreurs.
- Associer chaque livraison à un livreur.
- Afficher le livreur responsable de chaque livraison.

### Suivi des livraisons
- Gérer le statut des livraisons.
- Distinguer les livraisons en attente (Pending) et les livraisons terminées (Delivered).
- Consulter les montants et les dates de livraison.

##  Base de données
La base de données utilisée est `delivery_service`.

Elle contient deux tables principales :

- **Couriers :** stocke les informations des livreurs comme le nom, le téléphone et le type de véhicule.
- **Deliveries :** stocke les informations des livraisons comme la référence, la description, le montant, la date et le statut.

Une relation One-to-Many relie les deux tables : un livreur peut effectuer plusieurs livraisons.

## Partie technique
Le projet utilise PHP pour communiquer avec la base de données MySQL. Les requêtes SQL permettent d'ajouter, afficher, modifier et supprimer les informations.

Les requêtes JOIN permettent également d'afficher les livraisons avec les informations des livreurs associés.
