# 📚 Documentation - Page Settings

## Vue d'ensemble

La page **Settings** (Paramètres) est l'interface de gestion des paramètres utilisateur et de l'authentification. C'est ici que l'utilisateur peut **lier son compte anonyme à un compte Google** pour synchroniser ses données sur tous ses appareils et sécuriser son compte.

### Objectifs principaux

- 🔐 **Afficher** le statut de connexion au compte Google
- 🔗 **Lier** un compte anonyme à un compte Google
- 📧 **Afficher** l'email du compte Google connecté
- ⚠️ **Gérer** le cas où le compte Google est déjà utilisé par un autre compte
- 🔄 **Synchroniser** l'état d'authentification après la liaison
- 🔒 **Consulter** la politique de confidentialité
- 📥 **Exporter** une copie JSON des données personnelles
- 🗑️ **Préparer** une demande de suppression du compte

---

## Table des matières

1. [Architecture générale](#architecture-générale)
2. [Composants de l'interface](#composants-de-linterface)
3. [Écrans et dialogues](#écrans-et-dialogues)
4. [Flux d'authentification](#flux-dauthentification)
5. [Gestion des erreurs](#gestion-des-erreurs)
6. [Providers et gestion d'état](#providers-et-gestion-détat)
7. [Intégration Firebase et Google Sign-In](#intégration-firebase-et-google-sign-in)

---

## Architecture générale

### Vue hiérarchique des composants

```
SettingsScreen (écran principal)
├── AppBar
│   └── Titre: "Paramètres"
│
└── ListView
    ├── _SectionHeader
    │   └── Titre section: "Compte"
    │
    ├── Tuiles Paramètres
    │   └── "Figures archivées" → route /archived-figures
    └── _SettingsTile (conditionnel)
        ├── Version 1: Pas lié à Google
        │   ├── Icon: account_circle
        │   ├── Title: "Lier avec Google"
        │   ├── Subtitle: "Synchronisez vos données sur tous vos appareils"
        │   └── onTap: _linkGoogle()
        │
        └── Version 2: Lié à Google
            ├── Icon: check_circle (vert)
            ├── Title: "Connecté avec Google"
            ├── Subtitle: Email du compte
            └── onTap: null (pas d'action)
```

---

## Composants de l'interface

### SettingsScreen (Widget principal)

**Type** : `ConsumerWidget`

**Responsabilités** :
- Afficher l'interface des paramètres
- Permettre de choisir la langue entre français et anglais
- Proposer l'accès à la liste des figures archivées
- Permettre de rejouer l'introduction via `/onboarding`
- Permettre d'activer ou masquer les bulles d'aide contextuelle
- Exporter les données personnelles dans un fichier JSON partageable
- Surveiller le statut de liaison avec Google via `isLinkedToGoogleProvider`
- Afficher le compte Google lié via `authStateProvider`
- Gérer les actions de liaison et les dialogues

**Propriétés** :
- Aucune propriété (widget stateless)

**Structure du build** :
```dart
Scaffold(
  appBar: AppBar avec titre localisé
  body: ListView avec sections
)
```

---

### _SectionHeader (composant interne)

**Type** : `StatelessWidget`

**Responsabilités** :
- Afficher un en-tête de section avec styling distinctif

**Propriétés** :
- `label` (String) : Texte de l'en-tête

**Styling** :
- Padding : 16 gauche/droite, 24 haut, 8 bas
- Couleur : Couleur primaire du thème
- Police : `labelLarge` avec `fontWeight.bold`

---

### _SettingsTile (composant interne)

**Type** : `StatelessWidget`

**Responsabilités** :
- Afficher une tuile de paramètre avec icône, titre et sous-titre
- Gérer les interactions via `onTap`
- Afficher une flèche de navigation si interactive

**Propriétés** :
- `icon` (IconData) : Icône affichée
- `title` (String) : Titre principal
- `subtitle` (String) : Sous-titre
- `onTap` (VoidCallback?) : Callback au tap (null = non-interactif)
- `iconColor` (Color?) : Couleur de l'icône (défaut: couleur primaire)

**Rendering** :
- `ListTile` de Flutter avec leading icon et trailing chevron
- Le chevron de droite n'apparaît que si `onTap != null`

---
### Introduction, langue et aide contextuelle

La section « Aide » propose « Revoir l'introduction », qui ouvre la route `/onboarding`, une tuile « Langue » permettant de choisir Français ou Anglais, et une option « Afficher les bulles d'aide ». La langue est persistée sous `app_locale` dans SharedPreferences par `AppLocaleNotifier`; le choix réactualise `locale` dans `KalisApp`.

Au démarrage, `_StartupScreen` attend les préférences puis redirige vers `/language` tant qu'aucune langue n'est enregistrée. `LanguageSelectionScreen` propose les deux langues, puis l'écran initial dirige l'utilisateur vers `/onboarding` si l'introduction reste à voir ou vers `/today` sinon.

L'option d'aide stocke sa valeur sous `help_bubbles_enabled` dans SharedPreferences et masque les boutons `?` de Today, Planning, Lieux et Renfos lorsqu'elle est désactivée.

Le premier lancement redirige automatiquement vers `/onboarding` tant que `onboarding_seen` n'est pas à `true`. Cette introduction comporte trois pages : figures, planification et progression. Les actions « Passer », « Commencer » et la fin des pages marquent l'introduction comme vue.
## Écrans et dialogues

### Figures archivées

La section Compte contient une tuile ouvrant `/archived-figures`. L'écran associé affiche toutes les figures dont le champ `archived` vaut `true`, quel que soit leur statut ou leur couleur. Chaque carte ouvre `FigureDetailDialog`. Dans ce dialogue, une figure archivée peut être restaurée directement via le bouton `Restaurer`; elle ne propose pas le bouton `Modifier` tant qu'elle reste archivée.

Une liste vide affiche le message dédié lorsqu'aucune figure n'est archivée.

### Export des données

La section Compte contient une tuile « Exporter mes données ». Elle récupère l'UID Firebase courant, puis `UserDataExportService` lit le document racine `users/{uid}` et les collections `figures`, `places`, `renfos`, `trainingDone`, `trainingPlanned`, `journalEntries`, `renfoDone`, `generalNote` et `weeklyActivities`.

L'export est encodé en JSON indenté, partagé via `share_plus` sous un nom `kalis-data-{timestamp}.json`, avec le type MIME `application/json`. Les valeurs Firestore comme `Timestamp`, `GeoPoint`, `DocumentReference` et `Blob` sont converties dans une représentation JSON adaptée. Cette action ne supprime ni ne modifie les données Firestore.

Si l'UID est indisponible ou si la lecture/partage échoue, l'écran affiche un message localisé. Une indication de chargement reste visible pendant l'opération.

### Confidentialité et suppression du compte

La section Aide contient une tuile « Politique de confidentialité ». Elle ouvre `https://valooozz.github.io/privacy-policies/kalis/` dans une application externe.

La section Compte contient une tuile « Demander la suppression du compte ». Lors du tap, l'application récupère l'UID Firebase courant et prépare un lien `mailto:` vers `valentin.yvre@gmail.com`. Le sujet et le corps localisés incluent l'UID; l'adresse e-mail Firebase est ajoutée au message lorsqu'elle existe. L'application indique si les informations du compte ou le client de messagerie sont indisponibles. Cette action prépare uniquement une demande par e-mail: elle ne supprime pas immédiatement les données Firebase.

### État : Non lié à Google

**Condition** : `isLinkedToGoogle == false`

**Affichage** :
- Tuile avec icône `account_circle` (couleur primaire)
- Titre : "Lier avec Google"
- Sous-titre : "Synchronisez vos données sur tous vos appareils"
- Chevron de navigation visible
- Interactive (appui possible)

**Action au tap** : Appel de `_linkGoogle()`

---

### État : Lié à Google

**Condition** : `isLinkedToGoogle == true`

**Affichage** :
- Tuile avec icône `check_circle` (couleur verte)
- Titre : "Connecté avec Google"
- Sous-titre : Email du compte Google (extrait de `authStateProvider`)
- Pas de chevron de navigation
- Non-interactive (pas d'action au tap)

---

### Dialogue : Compte Google déjà utilisé

**Titre** : "Compte déjà utilisé"

**Contenu** : 
> "Ce compte Google est déjà lié à un autre compte Kalis. Veux-tu te connecter à ce compte ? Tes données actuelles ne seront pas migrées."

**Actions** :
1. Bouton "Annuler" (TextButton) → Ferme le dialogue sans changer de compte
2. Bouton "Confirmer" (FilledButton) → Tente `FirebaseAuth.instance.signInWithCredential(credential)` avec un indicateur de chargement dans le bouton

Pendant la tentative de connexion, les deux boutons sont désactivés. En cas d'échec, le dialogue reste ouvert, le chargement est retiré et un SnackBar affiche `settingsLinkGoogleError`; en cas de succès, le dialogue se ferme.

**Déclenchement** : Levée d'exception `FirebaseAuthException` avec code `'credential-already-in-use'`

---

## Flux d'authentification

### Flux 1 : Liaison à un compte Google neuf

```
Utilisateur tape sur la tuile
         ↓
    _linkGoogle() appelée
         ↓
   GoogleSignIn.signIn()
         ↓
   Utilisateur se connecte via le navigateur Google
         ↓
Récupération des tokens d'authentification
  (accessToken + idToken)
         ↓
Création de GoogleAuthProvider.credential()
         ↓
 linkWithCredential() sur le compte Firebase actuel
    (liaison du compte anonyme)
         ↓
Rechargement du user courant
  FirebaseAuth.instance.currentUser.reload()
         ↓
Invalidation du provider isLinkedToGoogleProvider
  (force la rewatch)
         ↓
SnackBar de succès affiché
         ↓
L'interface se met à jour : la tuile passe en mode "Connecté"
```

**Points clés** :
- Le compte Firebase de base est **anonyme** (créé dans `main.dart`)
- La liaison le relie à un compte Google **sans changer d'utilisateur**
- L'userId reste le même avant et après
- L'email devient disponible après la liaison

---

### Flux 2 : Compte Google déjà utilisé par un autre compte

```
Utilisateur tape sur la tuile
         ↓
    _linkGoogle() appelée
         ↓
   GoogleSignIn.signIn()
         ↓
   Authentification Google réussie
         ↓
Création du credential Google
         ↓
 linkWithCredential() lève une exception
 FirebaseAuthException(code='credential-already-in-use')
         ↓
Interception de l'exception
         ↓
 _showAlreadyLinkedDialog() appelée
         ↓
   Utilisateur voit le dialogue
         ↓
   Utilisateur tape "Annuler" → Dialogue ferme, pas de changement
         OU
   Utilisateur tape "Confirmer" → Connexion avec le compte existant
         ↓
FirebaseAuth.instance.signInWithCredential(credential)
         ↓
L'utilisateur change : userId et données basculent vers le compte Google
(⚠️ Les données du compte anonyme ne sont PAS migrées)
```

**⚠️ Comportement critique** :
- Si l'utilisateur confirme, il **change de compte** et ses données actuelles **ne suivront pas**
- C'est un risque de perte de données qu'on communique à l'utilisateur

---

### Flux 3 : Annulation de la connexion Google

```
Utilisateur initie la liaison Google
         ↓
GoogleSignIn.signIn() → Utilisateur ferme le navigateur
         ↓
googleUser == null
         ↓
Retour anticipé (early return)
         ↓
Rien n'est fait, pas d'erreur affichée
```

---

## Gestion des erreurs

### Erreur : credential-already-in-use

**Cause** : Le compte Google sélectionné est déjà lié à un autre compte Firebase

**Handling** :
1. Interception via `catch (FirebaseAuthException e)`
2. Vérification du code d'erreur : `e.code == 'credential-already-in-use'`
3. Appel de `_showAlreadyLinkedDialog()` avec le credential récupéré
4. L'utilisateur choisit s'il veut changer de compte

---

### Erreur : Autres FirebaseAuthException

**Cause** : Erreur générique (problème de connexion, permissions manquantes, etc.)

**Handling** :
1. Interception via `catch (FirebaseAuthException e)`
2. Affichage d'un SnackBar d'erreur : "Erreur lors de la liaison au compte Google"
3. Pas de dialogue secondaire

---

### Vérification du contexte (context.mounted)

**Objectif** : Éviter les crashes si le widget est désmonté pendant une opération asynchrone

**Implémentation** :
```dart
if (context.mounted) {
  // Afficher un SnackBar ou un dialogue
}
```

---

## Providers et gestion d'état

### isLinkedToGoogleProvider

**Type** : `Provider<bool>`

**Description** : Fournit un booléen indiquant si l'utilisateur est lié à un compte Google

**Implémentation** :
```dart
final isLinkedToGoogleProvider = Provider<bool>((ref) {
  // Force la relecture à chaque changement d'auth
  ref.watch(authStateProvider);
  
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  
  // Vérifie si Google est dans la liste des providers du user
  return user.providerData.any((p) => p.providerId == 'google.com');
});
```

**Logique** :
1. Observe les changements d'authentification via `authStateProvider`
2. Récupère l'utilisateur Firebase courant
3. Vérifie si `providerData` contient un provider avec `providerId == 'google.com'`
4. Retourne `true` si lié, `false` sinon

**Utilisation dans l'écran** :
```dart
final isLinkedToGoogle = ref.watch(isLinkedToGoogleProvider);
// Condition d'affichage :
if (!isLinkedToGoogle) {
  // Afficher: "Lier avec Google"
} else {
  // Afficher: "Connecté avec Google"
}
```

---

### authStateProvider

**Type** : `StreamProvider<User?>`

**Description** : Stream de l'état d'authentification Firebase courant

**Source** : `FirebaseAuth.instance.authStateChanges()`

**Utilisation dans l'écran** :
```dart
ref.watch(authStateProvider).valueOrNull?.email ?? ''
// Récupère l'email du user courant (null si pas d'email)
```

---

### appLocaleProvider

**Type** : `AsyncNotifierProvider<AppLocaleNotifier, Locale?>`

**Description** : Charge depuis SharedPreferences la langue sélectionnée sous `app_locale`. Une valeur `null` signifie qu'aucune sélection n'a encore été enregistrée.

**Méthode** : `setLocale(Locale locale)` mémorise `locale.languageCode` (`fr` ou `en`) et met à jour l'état Riverpod. `KalisApp` utilise cet état comme `locale` de `MaterialApp.router`.

### googleSignInProvider

**Type** : `Provider<GoogleSignIn>`

**Description** : Instance unique de GoogleSignIn pour gérer la connexion Google

**Utilisation** :
```dart
final googleSignIn = ref.read(googleSignInProvider);
final googleUser = await googleSignIn.signIn();
```

**Scope** : Lecture simple (pas de watch), une seule instance persistante

---

## Intégration Firebase et Google Sign-In

### Architecture d'authentification

```
┌─────────────────────────────────┐
│   Application Kalis             │
│  (SettingsScreen)               │
└────────────┬────────────────────┘
             │
             ├──→ FirebaseAuth (via firebaseAuthProvider)
             │       ├── currentUser (User actuel)
             │       ├── authStateChanges() (stream d'état)
             │       └── linkWithCredential() (liaison)
             │
             ├──→ GoogleSignIn (via googleSignInProvider)
             │       └── signIn() (ouvre navigateur)
             │
             └──→ FirebaseAuth (liaison au account Google)
                     └── signInWithCredential() (basculer vers Google)
```

---

### Étapes de la liaison

#### Étape 1 : Obtenir les tokens Google

```dart
final googleUser = await googleSignIn.signIn();
final googleAuth = await googleUser.authentication;
// googleAuth.accessToken : token d'accès
// googleAuth.idToken : token d'identité (JWT)
```

**Responsables** : GoogleSignIn SDK

---

#### Étape 2 : Créer un credential Firebase

```dart
final credential = GoogleAuthProvider.credential(
  accessToken: googleAuth.accessToken,
  idToken: googleAuth.idToken,
);
```

**Responsable** : Firebase Auth SDK

---

#### Étape 3 : Lier au compte anonyme

```dart
final user = FirebaseAuth.instance.currentUser;
await user?.linkWithCredential(credential);
```

**Résultat** :
- L'utilisateur Firebase reste le même (userId inchangé)
- Google est ajouté à sa liste de `providerData`
- Email du compte Google devient disponible

---

#### Étape 4 : Rafraîchir et invalider

```dart
await FirebaseAuth.instance.currentUser?.reload();
ref.invalidate(isLinkedToGoogleProvider);
```

**Raisons** :
- `reload()` : Synchronise les données du user depuis le serveur Firebase
- `invalidate()` : Force Riverpod à recalculer le provider la prochaine fois

---

### Cas spécial : Compte déjà utilisé

**Situation** :
- L'utilisateur A a un compte anonyme
- Le compte Google qu'il essaie de lier existe déjà et est lié à l'utilisateur B

**Erreur levée** :
```
FirebaseAuthException(code: 'credential-already-in-use')
```

**Options disponibles** :
1. **Annuler** → Rester sur le compte A, pas de changement
2. **Confirmer** → Basculer vers le compte B via `signInWithCredential()`
   - Déconnecte du compte A
   - Connecte au compte B
   - Les données du compte A restent orphelines (non accessibles par la suite)

---

## Intégrations et dépendances

### Imports directs

| Import | Provenance | Usage |
|--------|-----------|-------|
| `firebase_auth` | Package Firebase | Authentification, liaison de credentials |
| `flutter/material.dart` | Flutter | UI (Scaffold, AppBar, ListView, etc.) |
| `flutter_riverpod` | Package Riverpod | Gestion d'état (ref.watch, ref.read, etc.) |
| `app_localizations` | Localisations du projet | Clés i18n (settingsTitle, etc.) |
| `core_providers` | Fournisseur du projet | Accès à googleSignInProvider, authStateProvider, etc. |

---

### Fichiers du projet utilisés

| Fichier | Usage |
|---------|-------|
| [lib/providers/core_providers.dart](../../lib/providers/core_providers.dart) | Fournit googleSignInProvider, authStateProvider, isLinkedToGoogleProvider |
| [lib/l10n/app_localizations.dart](../../lib/l10n/app_localizations.dart) | Clés i18n pour tous les textes |
| [lib/main.dart](../../lib/main.dart) | Initialisation anonyme au démarrage et application de la locale |
| [lib/screens/language_selection_screen.dart](../../lib/screens/language_selection_screen.dart) | Sélection initiale Français/Anglais |
| [lib/core/router/app_router.dart](../../lib/core/router/app_router.dart) | Routes déclaratives et résolution asynchrone du démarrage vers `/language`, `/onboarding` ou `/today` |

---

## Points techniques importants

### Connexion anonyme initiale

L'application démarre avec un utilisateur **anonyme** (cf. `main.dart`) :
```dart
if (FirebaseAuth.instance.currentUser == null) {
  await FirebaseAuth.instance.signInAnonymously();
}
```

**Conséquence** : La page Settings permet de passer d'un compte anonyme à un compte Google.

---

### userId et persistance des données

- **Avant liaison** : userId = ID anonyme généré par Firebase
- **Après liaison via linkWithCredential()** : userId = même (pas de changement)
- **Après changement de compte via signInWithCredential()** : userId = nouveau (basculement)

Les données Firestore sont **toutes filtrées par userId**, donc :
- Liaison réussie → Données conservées (même userId)
- Changement de compte → Données orphelines (userId différent)

---

### Invalidation et rewatch des providers

```dart
ref.invalidate(isLinkedToGoogleProvider);
```

Cela force le provider à être recalculé à la prochaine utilisation. C'est nécessaire car la liaison modifie l'état interne de FirebaseAuth (ajout de provider à `providerData`) sans émettre un nouvel événement `authStateChanges()`.

---

### Gestion du contexte monté

```dart
if (context.mounted) {
  ScaffoldMessenger.of(context).showSnackBar(...);
}
```

Protocole pour éviter les crashes si :
- Une opération asynchrone dure longtemps
- L'utilisateur quitte l'écran avant la fin
- On essaie d'afficher une UI sur un widget désmonté

---

## Flux d'interaction complets

### Scénario 1 : Utilisateur lie son compte Google pour la première fois

1. Utilisateur voit la tuile "Lier avec Google"
2. Tape sur la tuile → `_linkGoogle()` déclenchée
3. Navigateur Google s'ouvre, utilisateur se connecte
4. Tokens échangés
5. `linkWithCredential()` réussit
6. Provider invalidé → Écran se met à jour
7. Tuile passe en "Connecté avec Google" avec l'email visible
8. SnackBar de succès affichée
9. Données synchronisées entre les appareils (même userId)

---

### Scénario 2 : Compte Google déjà utilisé

1. Utilisateur voit la tuile "Lier avec Google"
2. Tape sur la tuile → `_linkGoogle()` déclenchée
3. Navigateur Google s'ouvre, utilisateur se connecte avec un compte existant
4. Tokens échangés
5. `linkWithCredential()` lève `credential-already-in-use`
6. Dialogue s'affiche
7. **Option A** : Utilisateur tape "Annuler" → Dialogue ferme, pas de changement
8. **Option B** : Utilisateur tape "Confirmer"
   - `signInWithCredential()` déconnecte du compte A et connecte au B
   - Écran reste sur Settings (l'app garde la même UI)
   - Données de l'utilisateur basculent vers le compte B
   - Les données du compte A ne sont plus accessibles

---

### Scénario 3 : Annulation lors de la connexion Google

1. Utilisateur voit la tuile "Lier avec Google"
2. Tape sur la tuile → `_linkGoogle()` déclenchée
3. Navigateur Google s'ouvre
4. Utilisateur ferme le navigateur sans se connecter
5. `googleUser == null` → Retour anticipé
6. Rien ne se passe, pas d'erreur affichée
7. Écran reste dans le même état

---

## Conclusion

La page **Settings** est un point d'entrée critique pour la **gestion de l'authentification**. Elle transforme un compte **anonyme** (créé au démarrage) en compte **Google** pour permettre la **synchronisation multiplateforme** et la **sécurisation des données**.

L'implémentation est robuste avec :
- ✅ Gestion d'erreurs complète (credentials déjà utilisés, annulations)
- ✅ Validation du contexte monté pour éviter les crashes
- ✅ Invalidation intelligente des providers pour forcer la réactualisation
- ✅ Messages clairs et multilingues pour guider l'utilisateur
- ✅ Feedback immédiat via SnackBars et dialogues

---

*Dernière mise à jour : Juin 2026*
