# Version 1

## v1.28.0

- Note persistante éditable sur chaque figure depuis ses détails et la séance du jour.
- Vidage d'une journée de planification par appui long sur son en-tête, avec confirmation.
- Aide contextuelle sur la vue des séances passées.
- Ouverture d'une figure depuis session du jour.

## v1.27.3

- Nouveau google-service.json pour signature du Play Store

## v1.27.2

- Ajustement des barres d'en-tête des écrans plein écran pour éviter la superposition avec la flèche retour.

## v1.27.1

- Correction de l'erreur au démarrage: la sélection de la langue et l'introduction sont désormais résolues par l'écran initial après chargement de l'état d'authentification et des préférences.
- Correction de l'état vide sur l'écran Figures lorsque aucune figure n'est enregistrée.
- Ajout d'un indicateur de chargement pendant la confirmation d'une connexion à un compte Google déjà utilisé.

## v1.27.0

- Ajout d'un export JSON des données de l'utilisateur depuis les paramètres, avec partage via les applications disponibles sur l'appareil.
- Configuration de la signature Android release à partir de `android/key.properties`.

## v1.26.0

- Ajout d'une politique de confidentialité accessible depuis les paramètres.
- Ajout d'une demande de suppression de compte par e-mail, préparée avec l'UID Firebase et l'adresse e-mail si disponible.
- Modification du style de l'activation de l'affichage des figures maîtrisées dans le Dialog d'ajout de figures à un jour.
- Correction du formatage des dates selon la langue active.

## v1.25.1

- Correction de l'onglet Figures qui revenait en haut quand on changeait l'ordre des figures.

## v1.25.0

- Ajout d'une sélection de langue au premier lancement.
- Ajout d'un choix Français/Anglais depuis les paramètres, avec mémorisation locale de la langue.

## v1.24.0

- Ajout d'une introduction en trois écrans au premier lancement, avec possibilité de la revoir depuis les paramètres.
- Ajout d'aides contextuelles sur les écrans Séance du jour, Planification, Lieux et Renfos, activables ou masquables depuis les paramètres.
- Ajout de conseils uniques lors de l'utilisation des favoris et de l'activation des figures maîtrisées.
- Correction du déplacement du curseur qui sélectionnait du texte dans les Dialog de journal

## v1.23.0

- Mise à jour des interactions de validation afin de fermer les dialogues immédiatement pendant la synchronisation Firestore.
- Calcul de la dernière activité d'un renfo tenant compte des derniers entraînements effectués sur chacune de ses figures associées.
- Suppression des liaisons avec renfos et lieux lors de l'archivage d'une figure.
- Restauration directe des figures archivées depuis leur boîte de dialogue de détail, avec retrait de leurs associations aux lieux et renfos.
- Corrections mineures de style.

## v1.22.0

- Archivage des figures depuis leur formulaire d'édition, avec consultation et restauration depuis les paramètres.
- Activités hebdomadaires configurables par jour dans le Planning, affichées dans les en-têtes des journées.

## v1.21.1

- Correction du calcul des jours calendaires autour des changements d'heure pour éviter les écarts de planification et de détection de dates.
- Un appui long sur l'écran Today ouvre désormais le dialogue des renfos quand la routine est disponible.
- Le dialogue de validation affiche la dernière entrée de journal pour contextualiser la séance en cours.

## v1.21.0

- Ajout d'un calendrier pour voir les sessions de renfo effectuées
- Double tap sur l'écran du jour ouvre le Dialog des renfos

## v1.20.1

- Correction du libellé d’affichage du nombre de figures associées à un lieu ou à un renfo pour gérer correctement le singulier et le pluriel.
- Correction de la logique de suivi des renfos : une validation effectuée aujourd’hui n’est plus traitée comme une date de dernière exécution pour le calcul d’alerte, et le statut “fait aujourd’hui” est calculé depuis les validations réelles de la journée.

### v1.20.0

- Ajout du système de renfos personnalisés : création de routines d'entraînement associées à plusieurs figures, suivi de leur exécution et signalement si elles ne sont pas pratiquées pendant plusieurs jours
- Ajout d'un bouton dédié dans l'onglet Today pour valider rapidement les renfos du jour et une route dédiée dans les écrans annexes pour gérer les renfos
- Déplacement de la note générale vers l'écran de séance du jour

### v1.19.2

- Étoile sur les FigureCard des figures favorites

### v1.19.1

- Figures dont la date de début est dans le futur n'apparaissent pas dans le Dialog de planification
- Amélioration style Dialog de swap

### v1.19.0

- Possibilité d'échanger les figures de deux jours
- Système de note générale
- Fix : Sélection du texte du journal quand on le modifie

### v1.18.0

- Possibilité de placer un figure en favori pour la faire remonter dans la planification
- Système de scoring général pour l'ordre d'apparition des figures dans la planification

### v1.17.2

- Tri alphabétique des lieux
- Impossible d'ajouter deux lieux avec le même nom

### v1.17.1

- Amélioration du design du système de lieux
- Filtre et tri des figures affichées pour être liées à un lieu
- Modification style des titres de pages annexes

### v1.17.0

- Système de lieux auxquels on peut associer des figures
- Choix de lieu pour filtrer les figures lors de la plannification

### v1.16.0

- Possibilité d'indiquer si une figure maîtrisée doit rester active ou non

### v1.15.0

- Reprise des figures en pause depuis l'onglet Plannification
- Retrait des Dividers du Dialog des figures passées
- Changement de la couleur du Divider des figures en pause pour qu'il soit visible

### v1.14.0

- Appui long sur + de l'onglet Plannification pour démarrer l'apprentissage d'une figure

### v1.13.0

- Possibilité de visualiser et de modifier les séances des quatorze derniers jours

### v1.12.0

- Message d'erreur quand on tente de retirer une figure planifiée aujourd'hui qui a été travaillée
- Headers de l'onglet Figures ne se chevauchent plus
- Pastille de couleur transparente sur les figures en pause
- Bords arrondis sur l'effet splash de la case à cocher
- Uniformisation tutoiement

### v1.11.1

- Pastille de couleur sur tous les Dialog concernant une figure
- Changement design de FigureCard pour les figures en pause
- Modification du style du bandeau de fin de séance

### v1.11.0

- Possibilité de placer l'apprentissage de figures en pause
- Filtre sur la couleur dans l'onglet Figures
- Icônes sur FigureSquareCard pour indiquer le statut de la figure
- Possibilité de swiper entre les onglets
- Fix : Insertion de l'entrée de journal dans le champ de texte pour les entrées dans le passé

### v1.10.3

- Fix : Retrait de l'espace vide dans RecordsScreen quand il y a une figure sans record
- Quand on passe une figure à l'état suivant ou précédent, elle apparaît respectivement en bas ou en haut de la liste
- Élargissement de certains Dialog, et légère modification du style du journal

### v1.10.2

- Retrait de l'icône de calendrier pour les figures à apprendre
- Modification de l'icône de validation de l'entraînement du jour
- Fermeture de FigureDetailDialog lors de l'ouverture du calendrier d'une figure
- Forçage du mode portrait, rotation désactivée
- Retrait de l'effet Splash sur les FigureCard de AddFigureToDayDialog

### v1.10.1

- Fix : Retrait des figures sans record dans RecordsScreen
- Retrait des doubleTap pour plus de fluidité, accès à ce qu'ils ouvraient par d'autres moyens

### v1.10.0

- Page de records
- Affichage du nombre d'entraînement pour chaque mois du calendrier d'une figure
- Calendrier global montrant les séances de chaque jour
- Retrait grisage sur les labels des jours du weekend dans FigureCalendarDialog

### v1.9.0

- Un tap sur une figure dans Planification montre les dates des entraînements précédent et suivant
- Un double tap sur une figure dans Figures ou Planification montre le calendrier complet de ses entraînements passés et futurs

### v1.8.1

- Fix du flicker lors du reorder

### v1.8.0

- Possibilité de changer l'ordre des figures au sein d'une catégorie

### v1.7.0

- Bouton pour passer une figure à Maîtrisée dans la séance du jour
- Suppression du record quand on quitte l'état Maîtrisée
- Bandeau de séance du jour terminée
- Gestion du singulier/pluriel sur les unités de record
- Changement de style du choix de l'unité de record

### v1.6.0

- Système de record pour les figures maîtrisées

### v1.5.0

- Différenciation des FigureSquareCard entre figures maîtrisées et en apprentissage
- Retrait du tri par état sur la liste des figures pour un jour

### v1.4.0

- Connexion au compte Google

### v1.3.0

- Label du dernier entraînement d'une figure en rouge s'il remonte trop
- Changement du nom de l'appli avec une majuscule : Kalis
- Double-tape sur les cartes de la séance du jour montre la dernière entrée de journal
- Retrait autofocus sur le nom d'une figure quand on la modifie

### v1.2.0

- Ajout logo et splashscreen
- Changement titre page Figure "Maîtrisée" en "Maîtrisées"

### v1.1.0

- Changement état "Apprise" en "Maîtrisée"
- Ajout bouton "Je vais apprendre cette figure"
- Amélioration de l'ordre d'apparition des figures dans AddFigureToDayDialog
- Affichage des dates relatives aux jours sélectionnés dans AddFigureToDayDialog

### v1.0.0

- Architecture Riverpod + Repository pattern propre et maintenable
- Synchronisation Firebase Firestore en temps réel avec authentification anonyme
- Trois onglets fonctionnels — Figures, Séance du jour, Planification
- Système de journal par figure
- Système de localisation FR avec fichiers .arb
- Thème clair/sombre suivant le système