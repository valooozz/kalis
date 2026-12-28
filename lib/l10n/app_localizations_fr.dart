// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Kalis';

  @override
  String get tabFigures => 'Figures';

  @override
  String get tabToday => 'Aujourd\'hui';

  @override
  String get tabPlanning => 'Planification';

  @override
  String get figuresScreenTitle => 'Figures';

  @override
  String get todayScreenTitle => 'Séance du jour';

  @override
  String get todayHelpTitle => 'Gestes disponibles';

  @override
  String get todayHelpContent =>
      'Appuie sur une figure pour valider ton entraînement ou modifier sa note. \n\nMaintiens une figure validée pour annuler sa validation, ou une figure non validée pour revoir sa dernière note. \n\nMaintiens le fond de l\'écran pour ouvrir les renfos du jour.';

  @override
  String get planningScreenTitle => 'Planification';

  @override
  String get planningHelpTitle => 'Gestes disponibles';

  @override
  String get planningHelpContent =>
      'Appuie sur une figure pour voir ses derniers et prochains entraînements. \n\nMaintiens une figure pour la retirer de cette journée. \n\nMaintiens la date d\'un jour pour vider ses figures prévues après confirmation. \n\nAppuie sur + pour ajouter une figure. \n\nMaintiens + pour commencer ou reprendre une figure.';

  @override
  String get clearPlanningDayTitle => 'Vider cette journée ?';

  @override
  String get clearPlanningDayConfirm =>
      'Toutes les figures prévues pour cette journée seront retirées.';

  @override
  String get stateLearned => 'Maîtrisées';

  @override
  String get stateLearning => 'En apprentissage';

  @override
  String get stateToLearn => 'À apprendre';

  @override
  String get noFiguresToday => 'Aujourd\'hui on recharge les batteries';

  @override
  String get noFiguresTodaySubtitle => 'Ton corps a besoin de se reposer !';

  @override
  String get noFigures => 'Aucune figure pour le moment';

  @override
  String get noFiguresAction => 'Ajouter une figure';

  @override
  String get noJournalEntry => 'Aucune entrée de journal';

  @override
  String get noFigureAvailable => 'Aucune figure disponible';

  @override
  String get addFigure => 'Ajouter une figure';

  @override
  String get editFigure => 'Modifier la figure';

  @override
  String get newFigure => 'Nouvelle figure';

  @override
  String get deleteFigure => 'Supprimer';

  @override
  String deleteFigureConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String get fieldName => 'Nom';

  @override
  String get fieldNameHint => 'Ex: Muscle-up';

  @override
  String get fieldColor => 'Couleur';

  @override
  String get fieldStartDate => 'Date de début';

  @override
  String get fieldMasteryDate => 'Date de maîtrise';

  @override
  String get fieldStartedOn => 'Débutée le';

  @override
  String get fieldMasteredOn => 'Maîtrisée le';

  @override
  String get changeStatus => 'Changer le statut';

  @override
  String get journal => 'Journal';

  @override
  String get newJournalEntry => 'Nouvelle entrée';

  @override
  String get editJournalEntry => 'Modifier l\'entrée';

  @override
  String get addJournalEntry => 'Ajouter une entrée';

  @override
  String get journalHint => 'Écris ta note ici...';

  @override
  String get trainingHint => 'Comment s\'est passé l\'entraînement ?';

  @override
  String get trainingNote => 'Note de séance';

  @override
  String get addFigureToDay => 'Ajouter une figure';

  @override
  String get showLearnedFigures => 'Afficher les figures maîtrisées';

  @override
  String get lastTraining => 'Dernier';

  @override
  String get nextTraining => 'Prochain';

  @override
  String get buttonCancel => 'Annuler';

  @override
  String get buttonClose => 'Fermer';

  @override
  String get buttonSave => 'Enregistrer';

  @override
  String get editFigureNote => 'Modifier la note';

  @override
  String get figureNoteHint => 'Ajouter une note pour cette figure...';

  @override
  String get buttonAdd => 'Ajouter';

  @override
  String get buttonEdit => 'Modifier';

  @override
  String get buttonDelete => 'Supprimer';

  @override
  String get buttonValidate => 'Valider';

  @override
  String daysAgo(int days) {
    return 'Il y a $days jours';
  }

  @override
  String daysBefore(int days) {
    return '$days jours plus tôt';
  }

  @override
  String inDays(int days) {
    return 'Dans $days jours';
  }

  @override
  String daysAfter(int days) {
    return '$days jours plus tard';
  }

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get tomorrow => 'Demain';

  @override
  String get dayAfter => 'Le lendemain';

  @override
  String get yesterday => 'Hier';

  @override
  String get dayBefore => 'La veille';

  @override
  String get placesTitle => 'Lieux';

  @override
  String get placesHelpTitle => 'À quoi servent les lieux ?';

  @override
  String get placesHelpContent =>
      'Les lieux permettent d\'organiser tes figures selon l\'endroit où tu t\'entraînes. Crée des lieux et indique quelles figures peuvent y être travaillées. Quand tu planifies une journée, tu peux filtrer les figures disponibles par lieu.';

  @override
  String get addPlace => 'Ajouter un lieu';

  @override
  String get newPlace => 'Nouveau lieu';

  @override
  String get editPlace => 'Modifier le lieu';

  @override
  String get deletePlace => 'Supprimer le lieu';

  @override
  String deletePlaceConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String get placeAlreadyExistError => 'Ce lieu existe déjà.';

  @override
  String get fieldPlaceName => 'Nom';

  @override
  String get noPlaces => 'Aucun lieu pour le moment';

  @override
  String linkedFigures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count figures',
      one: '$count figure',
    );
    return '$_temp0';
  }

  @override
  String get beginLearning => 'Je vais apprendre cette figure';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get archivedFiguresTitle => 'Figures archivées';

  @override
  String get archivedFiguresSubtitle =>
      'Consulter et restaurer les figures archivées';

  @override
  String get noArchivedFigures => 'Aucune figure archivée';

  @override
  String get archiveFigure => 'Archiver';

  @override
  String get restoreFigure => 'Restaurer';

  @override
  String archiveFigureConfirm(String name) {
    return 'Archiver la figure \"$name\" ?';
  }

  @override
  String get resumeFigure => 'Reprendre';

  @override
  String get settingsAccountSection => 'Compte';

  @override
  String get settingsExportData => 'Exporter mes données';

  @override
  String get settingsExportDataSubtitle =>
      'Partager une copie JSON de vos données';

  @override
  String get settingsExportDataUnavailable =>
      'Impossible de récupérer les informations du compte.';

  @override
  String get settingsExportDataError => 'L\'export des données a échoué.';

  @override
  String get settingsDeleteAccount => 'Demander la suppression du compte';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Un e-mail sera préparé avec l\'UID du compte. Traitement sous sept jours calendaires.';

  @override
  String get settingsDeleteAccountUnavailable =>
      'Impossible de récupérer les informations du compte.';

  @override
  String get settingsDeleteAccountMailUnavailable =>
      'Impossible d\'ouvrir l\'application de messagerie.';

  @override
  String get settingsDeleteAccountEmailSubject =>
      'Demande de suppression de mon compte Kalis';

  @override
  String settingsDeleteAccountEmailBodyWithEmail(String uid, String email) {
    return 'Bonjour,\n\nJe souhaite demander la suppression de mon compte Kalis.\n\nUID du compte : $uid\nAdresse e-mail associée : $email\n\nMerci de traiter ma demande dans un délai maximal de sept jours calendaires.';
  }

  @override
  String settingsDeleteAccountEmailBodyWithoutEmail(String uid) {
    return 'Bonjour,\n\nJe souhaite demander la suppression de mon compte Kalis.\n\nUID du compte : $uid\n\nMerci de traiter ma demande dans un délai maximal de sept jours calendaires.';
  }

  @override
  String get settingsHelpSection => 'Aide';

  @override
  String get settingsReplayOnboarding => 'Revoir l\'introduction';

  @override
  String get settingsReplayOnboardingSubtitle =>
      'Découvre à nouveau les bases de Kalis';

  @override
  String get settingsHelpBubbles => 'Afficher les bulles d\'aide';

  @override
  String get settingsHelpBubblesSubtitle =>
      'Afficher les boutons ? sur les écrans';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Consulter notre politique de confidentialité';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingPrevious => 'Précédent';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingFiguresTitle => 'Organise tes figures';

  @override
  String get onboardingFiguresDescription =>
      'Ajoute tes figures et suis celles à apprendre, en cours d\'apprentissage ou déjà maîtrisées.';

  @override
  String get onboardingPlanningTitle => 'Planifie tes entraînements';

  @override
  String get onboardingPlanningDescription =>
      'Place tes figures sur les prochains jours pour construire une séance adaptée à ton rythme.';

  @override
  String get onboardingProgressTitle => 'Suis ta progression';

  @override
  String get onboardingProgressDescription =>
      'Valide tes entraînements du jour, ajoute tes notes et consulte tes records.';

  @override
  String get settingsLinkGoogle => 'Lier à un compte Google';

  @override
  String get settingsLinkGoogleSubtitle =>
      'Synchronisez vos données sur tous vos appareils';

  @override
  String get settingsLinkedGoogle => 'Connecté avec Google';

  @override
  String get settingsLinkGoogleSuccess => 'Compte Google lié avec succès';

  @override
  String get settingsLinkGoogleError =>
      'Erreur lors de la liaison au compte Google';

  @override
  String get settingsAlreadyLinkedTitle => 'Compte déjà utilisé';

  @override
  String get settingsAlreadyLinkedContent =>
      'Ce compte Google est déjà lié à un autre compte Kalis. Veux-tu te connecter à ce compte ? Tes données actuelles ne seront pas migrées.';

  @override
  String get buttonConfirm => 'Confirmer';

  @override
  String get record => 'Record';

  @override
  String get recordDialogTitle => 'Modifier le record';

  @override
  String get recordValue => 'Valeur';

  @override
  String get recordUnit => 'Unité';

  @override
  String get recordUnitReps => 'Répétitions';

  @override
  String get recordUnitSeconds => 'Secondes';

  @override
  String get noRecord => 'Aucun record';

  @override
  String get markAsLearned => 'Marquer comme maîtrisée';

  @override
  String get markAsLearnedTitle => 'Marquer comme maîtrisée';

  @override
  String markAsLearnedConfirm(String name) {
    return 'Passer \"$name\" au statut Maîtrisée ?';
  }

  @override
  String get allFiguresDone => 'Toutes les figures ont été travaillées !';

  @override
  String get previousTraining => 'Précédent';

  @override
  String get followingTraining => 'Suivant';

  @override
  String get calendarLegendDone => 'Effectué';

  @override
  String get calendarLegendPlanned => 'Planifié';

  @override
  String get recordsTitle => 'Records';

  @override
  String calendarMonthCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entraînements ce mois-ci',
      one: '1 entraînement ce mois-ci',
      zero: 'Aucun entraînement ce mois-ci',
    );
    return '$_temp0';
  }

  @override
  String get generalNoteTooltip => 'Note générale';

  @override
  String get generalNoteDialogTitle => 'Note générale';

  @override
  String get generalNoteHint => 'Écris ta note ici...';

  @override
  String get weeklyActivitiesTooltip => 'Activités hebdomadaires';

  @override
  String get weeklyActivitiesDialogTitle => 'Activités hebdomadaires';

  @override
  String get weeklyActivityHint => 'Ex. : cours de danse';

  @override
  String get globalCalendarTitle => 'Calendrier global';

  @override
  String get filterByColor => 'Filtrer par couleur';

  @override
  String get pausedFigure => 'Figure en pause';

  @override
  String get pauseFigureTitle => 'Mettre en pause';

  @override
  String pauseFigureConfirm(String name) {
    return 'Mettre en pause la figure \"$name\" ? Elle n\'apparaîtra plus dans la planification.';
  }

  @override
  String get buttonPause => 'Mettre en pause';

  @override
  String get cannotRemoveDoneFigure =>
      'Cette figure a déjà été travaillée aujourd\'hui et ne peut pas être retirée';

  @override
  String get pastPlanningTitle => 'Séances passées';

  @override
  String get pastPlanningHelpTitle => 'Séances passées';

  @override
  String get pastPlanningHelpContent =>
      'Les séances des quatorze derniers jours sont affichées.\n\nAppuie sur une figure pour la marquer comme travaillée ou non travaillée.\n\nMaintiens une figure pour la retirer de cette journée.';

  @override
  String get pastPlanningMarkDoneTitle => 'Marquer comme travaillée';

  @override
  String pastPlanningMarkDoneConfirm(String name) {
    return 'Marquer \"$name\" comme travaillée ce jour ?';
  }

  @override
  String get pastPlanningMarkNotDoneTitle => 'Marquer comme non travaillée';

  @override
  String pastPlanningMarkNotDoneConfirm(String name) {
    return 'Retirer \"$name\" des figures travaillées ce jour ?';
  }

  @override
  String get pastPlanningRemoveTitle => 'Retirer la figure';

  @override
  String pastPlanningRemoveConfirm(String name) {
    return 'Retirer \"$name\" de ce jour ?';
  }

  @override
  String get noFiguresPast => 'Aucune figure';

  @override
  String get errorRemovalTitle => 'Retrait impossible';

  @override
  String get errorRemoval =>
      'Cette figure a été travaillée et ne peut donc pas être retirée.';

  @override
  String get beginLearningDialogTitle => 'Commencer une figure';

  @override
  String get beginLearningConfirmTitle => 'Commencer l\'apprentissage';

  @override
  String beginLearningConfirm(String name) {
    return 'Passer \"$name\" en apprentissage et l\'ajouter à ce jour ?';
  }

  @override
  String get noFiguresToLearn => 'Aucune figure à apprendre';

  @override
  String get resumeFigureConfirmTitle => 'Reprendre la figure';

  @override
  String resumeFigureConfirm(String name) {
    return 'Reprendre \"$name\" et l\'ajouter à ce jour ?';
  }

  @override
  String get pausedFiguresSection => 'Figures en pause';

  @override
  String get toLearnFiguresSection => 'Figures à apprendre';

  @override
  String get deactivateFigure => 'Désactiver la figure';

  @override
  String get activateFigure => 'Garder la figure active';

  @override
  String get favoriteFigure => 'Ajouter la figure aux favoris';

  @override
  String get favoriteFigureHint =>
      'Les figures favorites apparaîtront dans les premières figures à planifier.';

  @override
  String get activeFigureHint =>
      'Une figure maîtrisée qui reste active apparaîtra dans la planification, au même titre que les figures à apprendre.';

  @override
  String get unfavoriteFigure => 'Retirer la figure des favoris';

  @override
  String get swapDaysTooltip => 'Échanger deux jours';

  @override
  String get swapDaysDialogTitle => 'Échanger deux jours';

  @override
  String get swapDaysConfirmButton => 'Échanger';

  @override
  String get cannotSwapDoneFigureTitle => 'Échange impossible';

  @override
  String get cannotSwapDoneFigure =>
      'Une figure déjà réalisée aujourd\'hui serait déplacée.';

  @override
  String get noFigurePlannedThisDay => 'Aucune figure prévue';

  @override
  String get swapDaysSuccess => 'Les jours ont été échangés';

  @override
  String get renfosTitle => 'Renfos';

  @override
  String get renfosHelpTitle => 'À quoi servent les renfos ?';

  @override
  String get renfosHelpContent =>
      'Un renfo te permet de renforcer tes muscles en lien avec une ou plusieurs figures. Crée un renfo, associe-lui des figures, puis valide sa pratique depuis la séance du jour.\n\nUn renfo ne peut pas être travaillé si au moins une des ses figures l\'est ce jour-là.';

  @override
  String get addRenfo => 'Ajouter un renfo';

  @override
  String get newRenfo => 'Nouveau renfo';

  @override
  String get editRenfo => 'Modifier le renfo';

  @override
  String get deleteRenfo => 'Supprimer le renfo';

  @override
  String deleteRenfoConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String get renfoAlreadyExistError => 'Ce renfo existe déjà.';

  @override
  String get fieldRenfoName => 'Nom';

  @override
  String get noRenfos => 'Aucun renfo pour le moment';

  @override
  String get renfoSessionTitle => 'Renfo du jour';

  @override
  String get noRenfoToday => 'Aucun renfo disponible aujourd\'hui';
}
