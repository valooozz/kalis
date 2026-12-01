---
agent: agent
description: Compare les fichiers de traduction ARB du projet et ajoute uniquement les traductions manquantes
tools: [execute, read, edit, search]
---

# Mise à jour des traductions

Vérifie tous les fichiers de traduction du projet et complète uniquement les clés de traduction manquantes. Ne modifie rien si toutes les locales sont à jour.

## 1. Repérer les fichiers source

- Lis `l10n.yaml` pour identifier le dossier ARB et le fichier modèle configurés.
- Parcours tous les fichiers `.arb` de ce dossier. Ne suppose pas qu'il n'y a que deux locales.
- Les fichiers `app_localizations*.dart` sont générés : ne les édite pas directement.
- Lis les fichiers ARB en entier et conserve leur format et leur ordre autant que possible.

## 2. Comparer les clés

- Compare les clés de message de tous les fichiers ARB, en prenant l'union des clés présentes dans toutes les locales.
- Ignore `@@locale` et les clés de métadonnées commençant par `@` lors de la comparaison des messages.
- Pour chaque message, relève les locales où sa clé est absente. Une clé présente dans une locale mais absente du fichier modèle doit aussi être ajoutée au modèle.
- Les métadonnées associées (`@nomDeCle`) ne sont pas des traductions. Préserve-les et, si une clé de message manque, reporte les métadonnées utiles depuis une locale où elles existent, en gardant cohérents placeholders et types. N'invente pas de métadonnées.

## 3. Compléter uniquement les trous

- Si aucune clé de message ne manque dans aucune locale, ne modifie aucun fichier et indique que les traductions sont à jour.
- Pour une clé existant dans le fichier modèle, utilise sa valeur comme référence et traduis-la dans la langue de chaque locale où elle manque, identifiée par `@@locale`.
- Si une clé existe dans une autre locale mais pas dans le fichier modèle, ajoute aussi sa traduction dans le modèle, puis complète les autres locales manquantes à partir du texte disponible. Déduis la langue cible du code `@@locale`.
- Ne remplace, ne reformule et ne corrige aucune traduction déjà présente.
- Conserve exactement les noms et la casse des placeholders (`{name}`, `{count}`, etc.), les types et la structure ICU (pluriels, sélections). N'ajoute ni ne retire de placeholder.
- Respecte le ton et le vocabulaire des traductions existantes dans chaque langue. Ne traduis pas les clés ni les métadonnées.
- Modifie uniquement les fichiers `.arb` concernés. Préserve `@@locale` et assure-toi que chaque fichier reste un JSON/ARB valide.

## 4. Résumé

Indique brièvement si des traductions manquantes ont été ajoutées ou si aucune modification n'était nécessaire. En cas de changement, liste les fichiers ARB modifiés et les clés ajoutées par locale. Signale toute ambiguïté linguistique ou métadonnée manquante plutôt que de deviner.

Précision éventuelle : ${input:focus:Locale ou zone à vérifier (optionnel)}