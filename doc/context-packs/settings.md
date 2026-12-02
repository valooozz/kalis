# Context Pack — Kalis: Settings Page

## Overview

Single-purpose screen for managing authentication and preferences. The app starts with an **anonymous Firebase account** (created in `main.dart` if no current user). Settings lets the user upgrade that account to Google and choose the application language.

---

## Component Tree

```
SettingsScreen
└── ListView
    ├── _SectionHeader  ("Compte")
    └── _SettingsTile   (conditional on isLinkedToGoogleProvider)
        ├── not linked  → "Lier avec Google"  (tappable → _linkGoogle())
        └── linked      → "Connecté avec Google" + email  (non-tappable)
```

The screen also includes a `Figures archived` tile that pushes `/archived-figures`, plus an onboarding replay action (`/onboarding`), a French/English locale selector, and a persisted switch for contextual help bubbles (`help_bubbles_enabled`). The locale is stored under `app_locale` and controlled by `appLocaleProvider`.

The screen also includes a JSON data-export tile, a privacy-policy tile that opens the external Kalis policy URL, and an account-deletion tile that prepares a `mailto:` request containing the current Firebase UID and, when available, the account email. The export reads the current user's Firestore root document and collections, encodes the result as JSON, and shares it via `share_plus`; it does not modify or delete account data. The account-deletion request is sent through the user's mail app and does not directly delete account data.

No sub-dialogs except the inline confirmation dialog for the `credential-already-in-use` case.

---

## Authentication Flows

**Archived figures**:
- `ArchivedFiguresScreen` reads `archivedFiguresProvider` and shows only `FigureModel.archived == true`.
- Tapping a card opens `FigureDetailDialog`.
- `FigureFormDialog` in edit mode can restore the figure without an archive confirmation.
- `FigureDetailDialog` also exposes a direct `Restore` action for an archived figure; it does not show `Edit` in this state.

**Normal link** (`linkWithCredential`):
1. `googleSignIn.signIn()` → get `accessToken` + `idToken`.
2. Build `GoogleAuthProvider.credential(accessToken, idToken)`.
3. `FirebaseAuth.instance.currentUser.linkWithCredential(credential)`.
4. `currentUser.reload()` then `ref.invalidate(isLinkedToGoogleProvider)`.
5. Show success SnackBar. UI updates: tile switches to "Connecté" state.

`reload()` + `invalidate()` are both required: linking adds Google to `providerData` without emitting a new `authStateChanges()` event, so the provider won't update on its own.

**`credential-already-in-use`** (Google account already tied to another Firebase user):
- Show confirmation dialog warning that current data will **not** be migrated.
- Cancel → no change.
- Confirm → `FirebaseAuth.instance.signInWithCredential(credential)` — this **switches userId**. All Firestore data (scoped to the old userId) becomes inaccessible.
- While sign-in is in progress, both dialog actions are disabled and the Confirm button shows a loading indicator. On failure, the dialog remains open, loading stops, and a localized error SnackBar is shown.

**User cancels Google sign-in** (`googleUser == null`) → early return, no error shown.

**Other `FirebaseAuthException`** → SnackBar with generic error message.

---

## Critical Behaviour: userId & Data

| Action | userId after | Data |
|---|---|---|
| `linkWithCredential` succeeds | Same as before | ✅ Preserved |
| `signInWithCredential` (account switch) | New (Google account's UID) | ⚠️ Previous data orphaned |

All Firestore collections are scoped to userId, so an account switch silently severs access to all existing data.

---

## Providers Used

| Provider | Role |
|---|---|
| `isLinkedToGoogleProvider` | `Provider<bool>` — checks `currentUser.providerData` for `'google.com'`; must be invalidated after `linkWithCredential` |
| `authStateProvider` | `StreamProvider<User?>` — used to read `user.email` for the subtitle |
| `googleSignInProvider` | `Provider<GoogleSignIn>` — read-only, single instance |
| `appLocaleProvider` | `AsyncNotifierProvider<AppLocaleNotifier, Locale?>` — loads/persists `app_locale` and exposes the selected locale |

---

## Context Safety

All SnackBars and dialogs shown after async calls are guarded with `if (context.mounted)` to prevent crashes if the user navigates away during the flow.