# Kalis

Ce dépôt est une application Flutter/Dart avec Firebase et Riverpod.

- Avant une modification, lis `doc/context-packs/general.md` puis le pack spécifique à la fonctionnalité concernée.
- Respecte l'architecture MVVM/repository et les conventions déjà présentes dans `lib/`.
- Localise les textes visibles via les fichiers ARB configurés par `l10n.yaml`; ne modifie pas directement les fichiers de localisation générés.
- Pour les changements de code Dart/Flutter, utilise le formateur Dart, puis lance l'analyse et les tests ciblés pertinents.
- Garde les changements ciblés et vérifie les chemins, noms publics et comportements existants avant de les modifier.
