# Context Pack — Kalis Providers

## Overview

All state management uses `flutter_riverpod`. Providers live in `lib/providers/` and are split across several feature files. `core_providers.dart` is the root of the dependency graph — all other providers ultimately depend on it.

Repositories are **nullable** (`FigureRepository?`, etc.) because `userIdProvider` returns `null` when unauthenticated. Feature providers must guard against null repos.

---

## Dependency Graph

```
core_providers          firestore, auth, userId, all repositories
    │
    ├── filter_providers        colorFilterProvider (StateProvider)
    │       │
    ├── today_providers         todayProvider (DateTime, no time component)
    │       │                   todayPlanned/Done/Figures, isFigureDoneToday
    │       │
    ├── figure_providers  ◄─────┤ (consumes filter + today + core)
    │       │               figures list, byState, byId, order, training dates
    │       │
    ├── place_providers   ◄─────┤ (consumes core; exposes places)
    │
    ├── general_note_providers  │ (consumes core; exposes user general note)
    │
    ├── planning_providers ◄────┤ (consumes figure + today + core)
    │       │               14-day window, availableFiguresForDay, showLearned pref
    │       │
    └── journal_providers ◄─────┤ (consumes today + core)
                            journal entries per figure
```

---

## core_providers.dart

| Provider | Type | Description |
|---|---|---|
| `firestoreProvider` | Provider | FirebaseFirestore instance |
| `firebaseAuthProvider` | Provider | FirebaseAuth instance |
| `authStateProvider` | StreamProvider\<User?\> | Auth state stream |
| `userIdProvider` | Provider\<String?\> | Current UID or null |
| `figureRepositoryProvider` | Provider\<FigureRepository?\> | Null if not authenticated |
| `placeRepositoryProvider` | Provider\<PlaceRepository?\> | Null if not authenticated |
| `trainingDoneRepositoryProvider` | Provider\<TrainingDoneRepository?\> | Null if not authenticated |
| `trainingPlannedRepositoryProvider` | Provider\<TrainingPlannedRepository?\> | Null if not authenticated |
| `journalEntryRepositoryProvider` | Provider\<JournalEntryRepository?\> | Null if not authenticated |
| `generalNoteRepositoryProvider` | Provider\<GeneralNoteRepository?\> | Null if not authenticated |
| `weeklyActivitiesRepositoryProvider` | Provider\<WeeklyActivitiesRepository?\> | Weekly activities document, null if not authenticated |
| `googleSignInProvider` | Provider | GoogleSignIn instance |
| `isLinkedToGoogleProvider` | Provider\<bool\> | Watches authStateProvider |
| `helpBubblesEnabledProvider` | NotifierProvider\<bool\> | Contextual help visibility, persisted as `help_bubbles_enabled` |
| `appLocaleProvider` | AsyncNotifierProvider\<Locale?\> | Selected locale, persisted as `app_locale` |

---

## filter_providers.dart

| Provider | Type | Description |
|---|---|---|
| `colorFilterProvider` | StateProvider\<FigureColor?\> | null = no filter |

Consumed only by `figuresProvider` to filter the figure list.

---

## today_providers.dart

| Provider | Type | Description |
|---|---|---|
| `todayProvider` | Provider\<DateTime\> | Today's date, time stripped |
| `todayPlannedProvider` | StreamProvider | TrainingPlannedModels for today |
| `todayDoneProvider` | StreamProvider | TrainingDoneModels for today |
| `todayFiguresProvider` | StreamProvider | FigureModels planned for today |
| `todayDoneIdsProvider` | StreamProvider\<List\<String\>\> | IDs of figures done today |
| `isFigureDoneTodayProvider` | Provider.family\<bool, String\> | Is a given figure done today |

`todayProvider` is the single source of truth for "today". Always read from it — never use `DateTime.now()` directly in other providers or UI.

---

## figure_providers.dart

| Provider | Type | Description |
|---|---|---|
| `figuresProvider` | StreamProvider\<List\<FigureModel\>\> | Active (non-archived) figures, filtered by `colorFilterProvider`, sorted by `order` |
| `archivedFiguresProvider` | StreamProvider\<List\<FigureModel\>\> | Archived figures, sorted by `order` |
| `figuresByStateProvider` | StreamProvider.family\<…, FigureState\> | Subset of `figuresProvider` by state |
| `figureByIdProvider` | Provider.family\<FigureModel?, String\> | Derived from `figuresProvider` |
| `allFiguresProvider` | StreamProvider\<List\<FigureModel\>\> | Toutes les figures sans filtre, source des calculs d'ordre locaux |
| `nextFigureOrderProvider` | Provider.family | Prochain ordre d’une catégorie calculé depuis le cache |
| `previousFigureOrderProvider` | Provider.family | Ordre précédent d’une catégorie calculé depuis le cache |
| `lastTrainingDateProvider` | FutureProvider.family | Last done date for a figure (via trainingDoneRepo) |
| `nextTrainingDateProvider` | FutureProvider.family | Next planned date ≥ today |
| `nextTrainingDateAfterTodayProvider` | FutureProvider.family | Next planned date strictly after today |
| `nextTrainingDateAfterDayProvider` | FutureProvider.family | Next planned date after a given date |
| `figureOrderProvider` | NotifierProvider | FigureOrderNotifier — writes order changes to FigureRepository |
| `trainingDoneDatesProvider` | StreamProvider.family | Done dates for one figure |
| `trainingPlannedDatesProvider` | StreamProvider.family | Planned dates for one figure |
| `allTrainingDoneDatesProvider` | StreamProvider | Aggregated done dates for all figures |
| `allTrainingPlannedDatesProvider` | StreamProvider | Aggregated planned dates for all figures |

---

## planning_providers.dart

Contains the heaviest business logic in the provider layer.

| Provider | Type | Description |
|---|---|---|
| `showLearnedProvider` | NotifierProvider\<bool\> | Persisted via SharedPreferences (`showLearnedFigures` key) |
| `planningProvider` | StreamProvider | All TrainingPlannedModels for the next 14 days from today |
| `plannedForDayProvider` | Provider.family\<…, DateTime\> | Subset of `planningProvider` for one day |
| `figuresForDayProvider` | Provider.family\<…, DateTime\> | FigureModels for planned entries on a day |
| `trainingPlannedForFigureProvider` | StreamProvider.family | TrainingPlannedModels stream for one figure |
| `effectiveLastTrainingDateProvider` | FutureProvider.family | Last done date, falling back to last planned date if no done record exists |
| `availableFiguresForDayProvider` | FutureProvider.family\<…, record `(DateTime date, String? placeId)`\> | Figures available to add to a given day — filters out already-planned, optionally filters by place, applies showLearned, sorts by effectiveLastTrainingDate |
| `trainingDoneForDateProvider` | StreamProvider.family | Done trainings for a past date |
| `plannedForPastDateProvider` | StreamProvider.family | Planned trainings for a past date |
| `figuresForPastDateProvider` | Provider.family | FigureModels for a past date |

Key logic in `availableFiguresForDayProvider`: excludes figures already planned on the target day, optionally hides `learned` figures (per `showLearnedProvider`), and sorts by `effectiveLastTrainingDate` ascending (least recently trained first).

---

## renfo_providers.dart

| Provider | Type | Description |
|---|---|---|
| `renfosProvider` | StreamProvider\<List\<RenfoModel\>\> | Renfos triés par nom |
| `renfoDoneAllProvider` | StreamProvider\<List\<RenfoDoneModel\>\> | Toutes les validations de renfo |
| `renfoDoneDatesProvider(renfoId)` | Provider.family | Dates de validation pour un renfo |
| `renfoLastDoneDatesProvider` | Provider\<Map<String, DateTime>\> | Dernière activité du renfo ou de ses figures associées, hors aujourd'hui |
| `todayRenfoItemsProvider` | Provider\<List\<RenfoTodayItem\>\> | Renfos disponibles aujourd'hui avec alerte et validation |
| `renfoButtonStateProvider` | Provider\<RenfoButtonState\> | État visuel du bouton Today |

## journal_providers.dart

| Provider | Type | Description |
|---|---|---|
| `journalEntriesForFigureProvider` | StreamProvider.family\<List\<JournalEntryModel\>, String\> | All entries for a figure, ordered by date desc |
| `todayJournalEntryForFigureProvider` | FutureProvider.family | Entry for a figure on today's date (may be null) |

## weekly_activities_providers.dart

| Provider | Type | Description |
|---|---|---|
| `weeklyActivitiesProvider` | StreamProvider\<WeeklyActivitiesModel\> | Watches `users/{uid}/weeklyActivities/main`; returns an empty model when no repository is available |

## place_providers.dart

| Provider | Type | Description |
|---|---|---|
| `placesProvider` | StreamProvider\<List\<PlaceModel\>\> | All places for the current user, sorted by name |
| `placeByIdProvider` | Provider.family\<AsyncValue\<PlaceModel\?>, String\> | Resolve a place by id |

## general_note_providers.dart

| Provider | Type | Description |
|---|---|---|
| `generalNoteProvider` | StreamProvider\<String\> | Reads the current user's general note text |

---

## Conventions

- New feature providers should consume repositories from `core_providers` and date from `todayProvider`.
- Never call `DateTime.now()` inside a provider — always use `todayProvider`.
- Providers that aggregate across multiple figures (e.g. `allTrainingDoneDatesProvider`) depend on `figuresProvider` first to get the list of IDs, then fan out to per-figure streams.
- Firestore mutations launched by the UI use `detachFirestoreWrite()` so dialogs close without awaiting the network operation. Errors are reported to `FlutterError` with the operation name.
- `.family` providers take a single typed parameter; pass a composite object or record if multiple parameters are needed.