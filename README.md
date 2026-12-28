# 🏅 Kalis

Kalis est une application mobile de suivi et d'organisation de séances de callisthénie. Elle permet de gérer les figures à maîtriser, de planifier ses entraînements et de suivre sa progression grâce à un journal.

## ✨ Fonctionnalités

- **Figures** — Organisez vos figures en trois catégories : à apprendre, en apprentissage, et maîtrisées. Assignez une couleur à chaque figure, ajoutez une note persistante, suivez les dates de début et de maîtrise, et archivez les figures que vous souhaitez conserver hors des vues actives.
- **Lieux** — Gérez des lieux d'entraînement (salle, parc, tapis, etc.) et associez-les à des figures pour garder un contexte de pratique.
- **Séance du jour** — Visualisez les figures prévues pour aujourd'hui, validez-les et ajoutez des notes de séance.
- **Planification** — Planifiez vos entraînements sur les 14 prochains jours en ajoutant les figures à travailler jour par jour. Vous pouvez vider une journée depuis son en-tête. Configurez aussi une activité récurrente à afficher dans l’en-tête de chaque jour de la semaine.
- **Renfos** — Créez des blocs d'entraînement personnalisés composés de plusieurs figures, suivez leur exécution quotidienne, ouvrez leur historique de validation dans un calendrier et recevez une alerte si une routine n'a pas été pratiquée depuis plusieurs jours.
- **Journal** — Gardez une trace de vos progrès grâce à des entrées de journal associées à chaque figure.
- **Note générale** — Rédigez une note libre pour votre progression globale, objectifs et remarques générales.
- **Introduction et aide contextuelle** — Une introduction présente les bases de Kalis au premier lancement ou depuis les paramètres. Des aides décrivent les gestes disponibles dans les écrans Today, Planning, Lieux et Renfos, avec une option pour les masquer.
- **Français et anglais** — Choisissez la langue au premier lancement ou depuis les paramètres. Le choix est mémorisé localement.
- **Synchronisation cloud** — Vos données sont synchronisées en temps réel via Firebase Firestore et accessibles sur tous vos appareils, avec possibilité de lier un compte Google.
- **Compte et confidentialité** — Consultez la politique de confidentialité depuis les paramètres, exportez une copie JSON de vos données ou préparez une demande de suppression de compte par e-mail.

<table>
  <tr>
    <td><img src="./screenshots/FiguresLearnedLight.jpg" width="200"/></td>
    <td><img src="./screenshots/FiguresLearningDark.jpg" width="200"/></td>
    <td><img src="./screenshots/FiguresToLearnDark.jpg" width="200"/></td>
    <td><img src="./screenshots/PlanningLight.jpg" width="200"/></td>
    <td><img src="./screenshots/AddFigureLight.jpg" width="200"/></td>
  </tr>
  <tr>
    <td align="center">Figures maîtrisées</td>
    <td align="center">Figures en apprentissage</td>
    <td align="center">Figures à apprendre</td>
    <td align="center">Planification des séances</td>
    <td align="center">Ajout de figures à une séance</td>
  </tr>
  <tr>
    <td><img src="./screenshots/TodayLight.jpg" width="200"/></td>
    <td><img src="./screenshots/LastEntryLight.jpg" width="200"/></td>
    <td><img src="./screenshots/ValidateTrainingLight.jpg" width="200"/></td>
    <td><img src="./screenshots/TodayDark.jpg" width="200"/></td>
  </tr>
  <tr>
    <td align="center">Séance du jour</td>
    <td align="center">Dernière entrée de journal</td>
    <td align="center">Validation de l'entraînement</td>
    <td align="center">Séance terminée</td>
  </tr>
  <tr>
    <td><img src="./screenshots/FigureDetailLight.jpg" width="200"/></td>
    <td><img src="./screenshots/FigureCalendarDark.jpg" width="200"/></td>
    <td><img src="./screenshots/GlobalCalendarLight.jpg" width="200"/></td>
    <td><img src="./screenshots/RecordsLight.jpg" width="200"/></td>
  </tr>
  <tr>
    <td align="center">Détails sur la figure</td>
    <td align="center">Calendrier d'une figure</td>
    <td align="center">Calendrier des entraînements</td>
    <td align="center">Records</td>
  </tr>
</table>

## 🏗️ Stack technique

- [Flutter](https://flutter.dev/) — Framework mobile multiplateforme
- [Riverpod](https://riverpod.dev/) — Gestion d'état
- [Firebase Firestore](https://firebase.google.com/docs/firestore) — Base de données cloud en temps réel
- [Firebase Auth](https://firebase.google.com/docs/auth) — Authentification anonyme et liaison Google
- [Google Sign-In](https://pub.dev/packages/google_sign_in) — Liaison du compte Firebase à un compte Google
- [go_router](https://pub.dev/packages/go_router) — Navigation
- [shared_preferences](https://pub.dev/packages/shared_preferences) — Persistance locale
- [url_launcher](https://pub.dev/packages/url_launcher) — Ouverture de la politique de confidentialité et préparation de l'e-mail de suppression de compte
- [share_plus](https://pub.dev/packages/share_plus) — Partage de l'export JSON des données utilisateur

## 🗃️ Architecture

Le projet suit un **Repository pattern** avec une séparation claire des responsabilités :

```
lib/
├── core/          # Thème, router, utilitaires globaux
├── l10n/          # Fichiers de traduction FR/EN (.arb)
├── models/        # Entités métier (figures, activités hebdomadaires, journal, entraînements, lieux)
├── providers/     # Providers Riverpod (figures, planning, activités, lieux, renfos, langue, note générale)
├── repositories/  # Accès aux données Firestore et collections utilisateur
├── screens/       # Écrans, dialogs et écrans plein écran (settings, archived figures, records, places, renfos)
├── widgets/       # Widgets réutilisables, cartes, sélecteurs, composants UI (dont les barres d'en-tête adaptatives)
├── services/      # Export des données utilisateur et services applicatifs transverses
├── main.dart      # Initialisation Firebase, auth anonyme et démarrage de l'application
├── firebase_options.dart  # Configuration Firebase générée
└── ...
```

## 🌐 Localisation

L'application est disponible en français et en anglais. Une première sélection est proposée au premier lancement sur la route `/language`, puis la langue peut être modifiée depuis **Paramètres > Langue**. Le choix est conservé localement avec `SharedPreferences` sous la clé `app_locale`. Les traductions sont gérées via le système officiel Flutter avec les fichiers `.arb`.

## 🚀 Installation

### Prérequis

- [Flutter](https://flutter.dev/docs/get-started/install) 3.x ou supérieur
- Un projet Firebase avec Firestore et Authentication activés

### Configuration Firebase

1. Créer un projet sur [console.firebase.google.com](https://console.firebase.google.com)
2. Activer **Firestore** et **Authentication** (mode anonyme)
3. Installer la FlutterFire CLI et lance :

```bash
flutterfire configure
```

### Lancer le projet

```bash
flutter pub get
flutter run
```

### Générer un APK

Pour une compilation Android release, placez le fichier `android/key.properties` à côté des fichiers de configuration Gradle avec les propriétés suivantes :

```properties
keyAlias=<alias de la clé>
keyPassword=<mot de passe de la clé>
storeFile=<chemin vers le fichier keystore>
storePassword=<mot de passe du keystore>
```

La signature de release utilise cette configuration lorsqu'elle est disponible. Sans `android/key.properties`, les builds release Android peuvent être configurés autrement dans l'environnement local.

```bash
flutter build apk --release --split-per-abi
```

## 🔒️ Règles de sécurité Firestore

Les données de chaque utilisateur sont isolées grâce aux règles suivantes :

```
rules_version = '2';
service cloud.firestore {
    match /databases/{database}/documents {
        match /users/{userId}/{document=**} {
            allow read, write: if request.auth != null && request.auth.uid == userId;
        }
    }
}
```

## 📜 Licence

Ce projet est sous licence **MIT**.
Voir le fichier [LICENSE](LICENSE) pour plus de détails.