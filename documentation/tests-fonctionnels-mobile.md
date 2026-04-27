# Fiche de tests fonctionnels - Application mobile Flutter Health NORTH

## Introduction
Cette fiche présente des tests manuels simples pour valider les fonctionnalités principales de l'application mobile Health NORTH.  
L'application est destinée aux patients et communique avec l'API Symfony de l'application web (base de données commune via API).

## Statut proposé
- `À tester`
- `OK`
- `KO`

## Tableau des tests fonctionnels
| Numéro du test | Fonctionnalité testée | Prérequis | Étapes | Résultat attendu | Statut |
|---|---|---|---|---|---|
| 1 | Lancement de l’application mobile | Émulateur Android lancé ; projet Flutter ouvert | Lancer `flutter run` | L’application s’ouvre correctement sur l’écran de connexion | À tester |
| 2 | Connexion patient avec identifiants valides | Serveur Symfony lancé ; API accessible | Saisir `patient1@healthnorth.fr` ; saisir `Password123!` ; cliquer sur **Se connecter** | Connexion réussie ; redirection vers le dashboard mobile | À tester |
| 3 | Connexion patient avec mauvais mot de passe | Application lancée | Saisir un email valide ; saisir un mauvais mot de passe ; cliquer sur **Se connecter** | Un message d’erreur est affiché ; l’utilisateur reste sur l’écran de connexion | À tester |
| 4 | Affichage du dashboard mobile | Patient connecté | Observer le dashboard après connexion | Affichage du message de bienvenue ; affichage des cartes : Mon dossier patient, Mes réservations, Mes options, Mes alarmes médicaments | À tester |
| 5 | Consultation du dossier patient | Patient connecté | Cliquer sur **Mon dossier patient** | Les informations du patient connecté s’affichent : nom, prénom, email, téléphone, adresse, numéro de sécurité sociale, personne à contacter, médecin traitant | À tester |
| 6 | Consultation des réservations | Patient connecté | Cliquer sur **Mes réservations** | La liste des réservations du patient connecté s’affiche | À tester |
| 7 | Consultation des options | Patient connecté | Cliquer sur **Mes options** | La liste des options du patient s’affiche | À tester |
| 8 | Consultation des alarmes médicaments | Patient connecté | Cliquer sur **Mes alarmes médicaments** | La liste des alarmes ou prises de médicaments du patient s’affiche | À tester |
| 9 | Déconnexion | Patient connecté sur le dashboard | Cliquer sur **Se déconnecter** | L’utilisateur revient à l’écran de connexion | À tester |
| 10 | Communication avec l’API Symfony | Serveur Symfony lancé ; application mobile lancée | Se connecter ; ouvrir une page qui récupère des données API | Les données affichées proviennent bien de l’API Symfony | À tester |
| 11 | Erreur lorsque le serveur Symfony est arrêté | Application mobile lancée ; serveur Symfony arrêté | Essayer de se connecter ou d’ouvrir une page API | Un message d’erreur simple est affiché ; l’application ne se ferme pas brutalement | À tester |
| 12 | Vérification de l’accès aux données du bon patient | Patient connecté | Consulter le dossier, les réservations et les alarmes | Seules les données du patient connecté sont affichées | À tester |
