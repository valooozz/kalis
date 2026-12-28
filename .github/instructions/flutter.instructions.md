---
applyTo: "**/*.dart"
---

# Instructions Flutter/Dart

- Respecte les conventions du projet, l'architecture MVVM/repository et la gestion d'état Riverpod.
- Préserve la null safety et utilise `const` lorsque cela est pertinent.
- Délimite clairement les responsabilités des widgets; ne déplace pas la logique métier dans la couche UI.
- Libère les contrôleurs et ressources dans les hooks de cycle de vie appropriés.
- Utilise les providers existants comme source de vérité pour les dates métier partagées.
- Consulte le thème de l'application avant toute modification graphique et utilise les composants, couleurs et espacements existants.
- Localise les textes visibles via le système ARB; adapte les tests concernés aux comportements modifiés.
