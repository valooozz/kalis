import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'Kalis'**
  String get appName;

  /// No description provided for @tabFigures.
  ///
  /// In fr, this message translates to:
  /// **'Figures'**
  String get tabFigures;

  /// No description provided for @tabToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get tabToday;

  /// No description provided for @tabPlanning.
  ///
  /// In fr, this message translates to:
  /// **'Planification'**
  String get tabPlanning;

  /// No description provided for @figuresScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Figures'**
  String get figuresScreenTitle;

  /// No description provided for @todayScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Séance du jour'**
  String get todayScreenTitle;

  /// No description provided for @todayHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gestes disponibles'**
  String get todayHelpTitle;

  /// No description provided for @todayHelpContent.
  ///
  /// In fr, this message translates to:
  /// **'Appuie sur une figure pour valider ton entraînement ou modifier sa note. \n\nMaintiens une figure validée pour annuler sa validation, ou une figure non validée pour revoir sa dernière note. \n\nMaintiens le fond de l\'écran pour ouvrir les renfos du jour.'**
  String get todayHelpContent;

  /// No description provided for @planningScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Planification'**
  String get planningScreenTitle;

  /// No description provided for @planningHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gestes disponibles'**
  String get planningHelpTitle;

  /// No description provided for @planningHelpContent.
  ///
  /// In fr, this message translates to:
  /// **'Appuie sur une figure pour voir ses derniers et prochains entraînements. \n\nMaintiens une figure pour la retirer de cette journée. \n\nMaintiens la date d\'un jour pour vider ses figures prévues après confirmation. \n\nAppuie sur + pour ajouter une figure. \n\nMaintiens + pour commencer ou reprendre une figure.'**
  String get planningHelpContent;

  /// No description provided for @clearPlanningDayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vider cette journée ?'**
  String get clearPlanningDayTitle;

  /// No description provided for @clearPlanningDayConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les figures prévues pour cette journée seront retirées.'**
  String get clearPlanningDayConfirm;

  /// No description provided for @stateLearned.
  ///
  /// In fr, this message translates to:
  /// **'Maîtrisées'**
  String get stateLearned;

  /// No description provided for @stateLearning.
  ///
  /// In fr, this message translates to:
  /// **'En apprentissage'**
  String get stateLearning;

  /// No description provided for @stateToLearn.
  ///
  /// In fr, this message translates to:
  /// **'À apprendre'**
  String get stateToLearn;

  /// No description provided for @noFiguresToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui on recharge les batteries'**
  String get noFiguresToday;

  /// No description provided for @noFiguresTodaySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton corps a besoin de se reposer !'**
  String get noFiguresTodaySubtitle;

  /// No description provided for @noFigures.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure pour le moment'**
  String get noFigures;

  /// No description provided for @noFiguresAction.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une figure'**
  String get noFiguresAction;

  /// No description provided for @noJournalEntry.
  ///
  /// In fr, this message translates to:
  /// **'Aucune entrée de journal'**
  String get noJournalEntry;

  /// No description provided for @noFigureAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure disponible'**
  String get noFigureAvailable;

  /// No description provided for @addFigure.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une figure'**
  String get addFigure;

  /// No description provided for @editFigure.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la figure'**
  String get editFigure;

  /// No description provided for @newFigure.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle figure'**
  String get newFigure;

  /// No description provided for @deleteFigure.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteFigure;

  /// No description provided for @deleteFigureConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer \"{name}\" ? Cette action est irréversible.'**
  String deleteFigureConfirm(String name);

  /// No description provided for @fieldName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get fieldName;

  /// No description provided for @fieldNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: Muscle-up'**
  String get fieldNameHint;

  /// No description provided for @fieldColor.
  ///
  /// In fr, this message translates to:
  /// **'Couleur'**
  String get fieldColor;

  /// No description provided for @fieldStartDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de début'**
  String get fieldStartDate;

  /// No description provided for @fieldMasteryDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de maîtrise'**
  String get fieldMasteryDate;

  /// No description provided for @fieldStartedOn.
  ///
  /// In fr, this message translates to:
  /// **'Débutée le'**
  String get fieldStartedOn;

  /// No description provided for @fieldMasteredOn.
  ///
  /// In fr, this message translates to:
  /// **'Maîtrisée le'**
  String get fieldMasteredOn;

  /// No description provided for @changeStatus.
  ///
  /// In fr, this message translates to:
  /// **'Changer le statut'**
  String get changeStatus;

  /// No description provided for @journal.
  ///
  /// In fr, this message translates to:
  /// **'Journal'**
  String get journal;

  /// No description provided for @newJournalEntry.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle entrée'**
  String get newJournalEntry;

  /// No description provided for @editJournalEntry.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'entrée'**
  String get editJournalEntry;

  /// No description provided for @addJournalEntry.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une entrée'**
  String get addJournalEntry;

  /// No description provided for @journalHint.
  ///
  /// In fr, this message translates to:
  /// **'Écris ta note ici...'**
  String get journalHint;

  /// No description provided for @trainingHint.
  ///
  /// In fr, this message translates to:
  /// **'Comment s\'est passé l\'entraînement ?'**
  String get trainingHint;

  /// No description provided for @trainingNote.
  ///
  /// In fr, this message translates to:
  /// **'Note de séance'**
  String get trainingNote;

  /// No description provided for @addFigureToDay.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une figure'**
  String get addFigureToDay;

  /// No description provided for @showLearnedFigures.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les figures maîtrisées'**
  String get showLearnedFigures;

  /// No description provided for @lastTraining.
  ///
  /// In fr, this message translates to:
  /// **'Dernier'**
  String get lastTraining;

  /// No description provided for @nextTraining.
  ///
  /// In fr, this message translates to:
  /// **'Prochain'**
  String get nextTraining;

  /// No description provided for @buttonCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get buttonCancel;

  /// No description provided for @buttonClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get buttonClose;

  /// No description provided for @buttonSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get buttonSave;

  /// No description provided for @editFigureNote.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la note'**
  String get editFigureNote;

  /// No description provided for @figureNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une note pour cette figure...'**
  String get figureNoteHint;

  /// No description provided for @buttonAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get buttonAdd;

  /// No description provided for @buttonEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get buttonEdit;

  /// No description provided for @buttonDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get buttonDelete;

  /// No description provided for @buttonValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get buttonValidate;

  /// No description provided for @daysAgo.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {days} jours'**
  String daysAgo(int days);

  /// No description provided for @daysBefore.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours plus tôt'**
  String daysBefore(int days);

  /// No description provided for @inDays.
  ///
  /// In fr, this message translates to:
  /// **'Dans {days} jours'**
  String inDays(int days);

  /// No description provided for @daysAfter.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours plus tard'**
  String daysAfter(int days);

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In fr, this message translates to:
  /// **'Demain'**
  String get tomorrow;

  /// No description provided for @dayAfter.
  ///
  /// In fr, this message translates to:
  /// **'Le lendemain'**
  String get dayAfter;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @dayBefore.
  ///
  /// In fr, this message translates to:
  /// **'La veille'**
  String get dayBefore;

  /// No description provided for @placesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lieux'**
  String get placesTitle;

  /// No description provided for @placesHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'À quoi servent les lieux ?'**
  String get placesHelpTitle;

  /// No description provided for @placesHelpContent.
  ///
  /// In fr, this message translates to:
  /// **'Les lieux permettent d\'organiser tes figures selon l\'endroit où tu t\'entraînes. Crée des lieux et indique quelles figures peuvent y être travaillées. Quand tu planifies une journée, tu peux filtrer les figures disponibles par lieu.'**
  String get placesHelpContent;

  /// No description provided for @addPlace.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un lieu'**
  String get addPlace;

  /// No description provided for @newPlace.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau lieu'**
  String get newPlace;

  /// No description provided for @editPlace.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le lieu'**
  String get editPlace;

  /// No description provided for @deletePlace.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le lieu'**
  String get deletePlace;

  /// No description provided for @deletePlaceConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer \"{name}\" ? Cette action est irréversible.'**
  String deletePlaceConfirm(String name);

  /// No description provided for @placeAlreadyExistError.
  ///
  /// In fr, this message translates to:
  /// **'Ce lieu existe déjà.'**
  String get placeAlreadyExistError;

  /// No description provided for @fieldPlaceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get fieldPlaceName;

  /// No description provided for @noPlaces.
  ///
  /// In fr, this message translates to:
  /// **'Aucun lieu pour le moment'**
  String get noPlaces;

  /// No description provided for @linkedFigures.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{{count} figure} other{{count} figures}}'**
  String linkedFigures(int count);

  /// No description provided for @beginLearning.
  ///
  /// In fr, this message translates to:
  /// **'Je vais apprendre cette figure'**
  String get beginLearning;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @archivedFiguresTitle.
  ///
  /// In fr, this message translates to:
  /// **'Figures archivées'**
  String get archivedFiguresTitle;

  /// No description provided for @archivedFiguresSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Consulter et restaurer les figures archivées'**
  String get archivedFiguresSubtitle;

  /// No description provided for @noArchivedFigures.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure archivée'**
  String get noArchivedFigures;

  /// No description provided for @archiveFigure.
  ///
  /// In fr, this message translates to:
  /// **'Archiver'**
  String get archiveFigure;

  /// No description provided for @restoreFigure.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get restoreFigure;

  /// No description provided for @archiveFigureConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Archiver la figure \"{name}\" ?'**
  String archiveFigureConfirm(String name);

  /// No description provided for @resumeFigure.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get resumeFigure;

  /// No description provided for @settingsAccountSection.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get settingsAccountSection;

  /// No description provided for @settingsExportData.
  ///
  /// In fr, this message translates to:
  /// **'Exporter mes données'**
  String get settingsExportData;

  /// No description provided for @settingsExportDataSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Partager une copie JSON de vos données'**
  String get settingsExportDataSubtitle;

  /// No description provided for @settingsExportDataUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer les informations du compte.'**
  String get settingsExportDataUnavailable;

  /// No description provided for @settingsExportDataError.
  ///
  /// In fr, this message translates to:
  /// **'L\'export des données a échoué.'**
  String get settingsExportDataError;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Demander la suppression du compte'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsDeleteAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un e-mail sera préparé avec l\'UID du compte. Traitement sous sept jours calendaires.'**
  String get settingsDeleteAccountSubtitle;

  /// No description provided for @settingsDeleteAccountUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer les informations du compte.'**
  String get settingsDeleteAccountUnavailable;

  /// No description provided for @settingsDeleteAccountMailUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'application de messagerie.'**
  String get settingsDeleteAccountMailUnavailable;

  /// No description provided for @settingsDeleteAccountEmailSubject.
  ///
  /// In fr, this message translates to:
  /// **'Demande de suppression de mon compte Kalis'**
  String get settingsDeleteAccountEmailSubject;

  /// No description provided for @settingsDeleteAccountEmailBodyWithEmail.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour,\n\nJe souhaite demander la suppression de mon compte Kalis.\n\nUID du compte : {uid}\nAdresse e-mail associée : {email}\n\nMerci de traiter ma demande dans un délai maximal de sept jours calendaires.'**
  String settingsDeleteAccountEmailBodyWithEmail(String uid, String email);

  /// No description provided for @settingsDeleteAccountEmailBodyWithoutEmail.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour,\n\nJe souhaite demander la suppression de mon compte Kalis.\n\nUID du compte : {uid}\n\nMerci de traiter ma demande dans un délai maximal de sept jours calendaires.'**
  String settingsDeleteAccountEmailBodyWithoutEmail(String uid);

  /// No description provided for @settingsHelpSection.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get settingsHelpSection;

  /// No description provided for @settingsReplayOnboarding.
  ///
  /// In fr, this message translates to:
  /// **'Revoir l\'introduction'**
  String get settingsReplayOnboarding;

  /// No description provided for @settingsReplayOnboardingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Découvre à nouveau les bases de Kalis'**
  String get settingsReplayOnboardingSubtitle;

  /// No description provided for @settingsHelpBubbles.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les bulles d\'aide'**
  String get settingsHelpBubbles;

  /// No description provided for @settingsHelpBubblesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Afficher les boutons ? sur les écrans'**
  String get settingsHelpBubblesSubtitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get settingsLanguage;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsPrivacyPolicySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Consulter notre politique de confidentialité'**
  String get settingsPrivacyPolicySubtitle;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'Anglais'**
  String get languageEnglish;

  /// No description provided for @onboardingSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get onboardingSkip;

  /// No description provided for @onboardingPrevious.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get onboardingPrevious;

  /// No description provided for @onboardingNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get onboardingStart;

  /// No description provided for @onboardingFiguresTitle.
  ///
  /// In fr, this message translates to:
  /// **'Organise tes figures'**
  String get onboardingFiguresTitle;

  /// No description provided for @onboardingFiguresDescription.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute tes figures et suis celles à apprendre, en cours d\'apprentissage ou déjà maîtrisées.'**
  String get onboardingFiguresDescription;

  /// No description provided for @onboardingPlanningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Planifie tes entraînements'**
  String get onboardingPlanningTitle;

  /// No description provided for @onboardingPlanningDescription.
  ///
  /// In fr, this message translates to:
  /// **'Place tes figures sur les prochains jours pour construire une séance adaptée à ton rythme.'**
  String get onboardingPlanningDescription;

  /// No description provided for @onboardingProgressTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suis ta progression'**
  String get onboardingProgressTitle;

  /// No description provided for @onboardingProgressDescription.
  ///
  /// In fr, this message translates to:
  /// **'Valide tes entraînements du jour, ajoute tes notes et consulte tes records.'**
  String get onboardingProgressDescription;

  /// No description provided for @settingsLinkGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Lier à un compte Google'**
  String get settingsLinkGoogle;

  /// No description provided for @settingsLinkGoogleSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisez vos données sur tous vos appareils'**
  String get settingsLinkGoogleSubtitle;

  /// No description provided for @settingsLinkedGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Connecté avec Google'**
  String get settingsLinkedGoogle;

  /// No description provided for @settingsLinkGoogleSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Compte Google lié avec succès'**
  String get settingsLinkGoogleSuccess;

  /// No description provided for @settingsLinkGoogleError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la liaison au compte Google'**
  String get settingsLinkGoogleError;

  /// No description provided for @settingsAlreadyLinkedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte déjà utilisé'**
  String get settingsAlreadyLinkedTitle;

  /// No description provided for @settingsAlreadyLinkedContent.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte Google est déjà lié à un autre compte Kalis. Veux-tu te connecter à ce compte ? Tes données actuelles ne seront pas migrées.'**
  String get settingsAlreadyLinkedContent;

  /// No description provided for @buttonConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get buttonConfirm;

  /// No description provided for @record.
  ///
  /// In fr, this message translates to:
  /// **'Record'**
  String get record;

  /// No description provided for @recordDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le record'**
  String get recordDialogTitle;

  /// No description provided for @recordValue.
  ///
  /// In fr, this message translates to:
  /// **'Valeur'**
  String get recordValue;

  /// No description provided for @recordUnit.
  ///
  /// In fr, this message translates to:
  /// **'Unité'**
  String get recordUnit;

  /// No description provided for @recordUnitReps.
  ///
  /// In fr, this message translates to:
  /// **'Répétitions'**
  String get recordUnitReps;

  /// No description provided for @recordUnitSeconds.
  ///
  /// In fr, this message translates to:
  /// **'Secondes'**
  String get recordUnitSeconds;

  /// No description provided for @noRecord.
  ///
  /// In fr, this message translates to:
  /// **'Aucun record'**
  String get noRecord;

  /// No description provided for @markAsLearned.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme maîtrisée'**
  String get markAsLearned;

  /// No description provided for @markAsLearnedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme maîtrisée'**
  String get markAsLearnedTitle;

  /// No description provided for @markAsLearnedConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Passer \"{name}\" au statut Maîtrisée ?'**
  String markAsLearnedConfirm(String name);

  /// No description provided for @allFiguresDone.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les figures ont été travaillées !'**
  String get allFiguresDone;

  /// No description provided for @previousTraining.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get previousTraining;

  /// No description provided for @followingTraining.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get followingTraining;

  /// No description provided for @calendarLegendDone.
  ///
  /// In fr, this message translates to:
  /// **'Effectué'**
  String get calendarLegendDone;

  /// No description provided for @calendarLegendPlanned.
  ///
  /// In fr, this message translates to:
  /// **'Planifié'**
  String get calendarLegendPlanned;

  /// No description provided for @recordsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Records'**
  String get recordsTitle;

  /// No description provided for @calendarMonthCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun entraînement ce mois-ci} =1{1 entraînement ce mois-ci} other{{count} entraînements ce mois-ci}}'**
  String calendarMonthCount(int count);

  /// No description provided for @generalNoteTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Note générale'**
  String get generalNoteTooltip;

  /// No description provided for @generalNoteDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Note générale'**
  String get generalNoteDialogTitle;

  /// No description provided for @generalNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Écris ta note ici...'**
  String get generalNoteHint;

  /// No description provided for @weeklyActivitiesTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Activités hebdomadaires'**
  String get weeklyActivitiesTooltip;

  /// No description provided for @weeklyActivitiesDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activités hebdomadaires'**
  String get weeklyActivitiesDialogTitle;

  /// No description provided for @weeklyActivityHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : cours de danse'**
  String get weeklyActivityHint;

  /// No description provided for @globalCalendarTitle.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier global'**
  String get globalCalendarTitle;

  /// No description provided for @filterByColor.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer par couleur'**
  String get filterByColor;

  /// No description provided for @pausedFigure.
  ///
  /// In fr, this message translates to:
  /// **'Figure en pause'**
  String get pausedFigure;

  /// No description provided for @pauseFigureTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get pauseFigureTitle;

  /// No description provided for @pauseFigureConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause la figure \"{name}\" ? Elle n\'apparaîtra plus dans la planification.'**
  String pauseFigureConfirm(String name);

  /// No description provided for @buttonPause.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get buttonPause;

  /// No description provided for @cannotRemoveDoneFigure.
  ///
  /// In fr, this message translates to:
  /// **'Cette figure a déjà été travaillée aujourd\'hui et ne peut pas être retirée'**
  String get cannotRemoveDoneFigure;

  /// No description provided for @pastPlanningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Séances passées'**
  String get pastPlanningTitle;

  /// No description provided for @pastPlanningHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Séances passées'**
  String get pastPlanningHelpTitle;

  /// No description provided for @pastPlanningHelpContent.
  ///
  /// In fr, this message translates to:
  /// **'Les séances des quatorze derniers jours sont affichées.\n\nAppuie sur une figure pour la marquer comme travaillée ou non travaillée.\n\nMaintiens une figure pour la retirer de cette journée.'**
  String get pastPlanningHelpContent;

  /// No description provided for @pastPlanningMarkDoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme travaillée'**
  String get pastPlanningMarkDoneTitle;

  /// No description provided for @pastPlanningMarkDoneConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Marquer \"{name}\" comme travaillée ce jour ?'**
  String pastPlanningMarkDoneConfirm(String name);

  /// No description provided for @pastPlanningMarkNotDoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme non travaillée'**
  String get pastPlanningMarkNotDoneTitle;

  /// No description provided for @pastPlanningMarkNotDoneConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Retirer \"{name}\" des figures travaillées ce jour ?'**
  String pastPlanningMarkNotDoneConfirm(String name);

  /// No description provided for @pastPlanningRemoveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la figure'**
  String get pastPlanningRemoveTitle;

  /// No description provided for @pastPlanningRemoveConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Retirer \"{name}\" de ce jour ?'**
  String pastPlanningRemoveConfirm(String name);

  /// No description provided for @noFiguresPast.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure'**
  String get noFiguresPast;

  /// No description provided for @errorRemovalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrait impossible'**
  String get errorRemovalTitle;

  /// No description provided for @errorRemoval.
  ///
  /// In fr, this message translates to:
  /// **'Cette figure a été travaillée et ne peut donc pas être retirée.'**
  String get errorRemoval;

  /// No description provided for @beginLearningDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commencer une figure'**
  String get beginLearningDialogTitle;

  /// No description provided for @beginLearningConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commencer l\'apprentissage'**
  String get beginLearningConfirmTitle;

  /// No description provided for @beginLearningConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Passer \"{name}\" en apprentissage et l\'ajouter à ce jour ?'**
  String beginLearningConfirm(String name);

  /// No description provided for @noFiguresToLearn.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure à apprendre'**
  String get noFiguresToLearn;

  /// No description provided for @resumeFigureConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la figure'**
  String get resumeFigureConfirmTitle;

  /// No description provided for @resumeFigureConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre \"{name}\" et l\'ajouter à ce jour ?'**
  String resumeFigureConfirm(String name);

  /// No description provided for @pausedFiguresSection.
  ///
  /// In fr, this message translates to:
  /// **'Figures en pause'**
  String get pausedFiguresSection;

  /// No description provided for @toLearnFiguresSection.
  ///
  /// In fr, this message translates to:
  /// **'Figures à apprendre'**
  String get toLearnFiguresSection;

  /// No description provided for @deactivateFigure.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver la figure'**
  String get deactivateFigure;

  /// No description provided for @activateFigure.
  ///
  /// In fr, this message translates to:
  /// **'Garder la figure active'**
  String get activateFigure;

  /// No description provided for @favoriteFigure.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter la figure aux favoris'**
  String get favoriteFigure;

  /// No description provided for @favoriteFigureHint.
  ///
  /// In fr, this message translates to:
  /// **'Les figures favorites apparaîtront dans les premières figures à planifier.'**
  String get favoriteFigureHint;

  /// No description provided for @activeFigureHint.
  ///
  /// In fr, this message translates to:
  /// **'Une figure maîtrisée qui reste active apparaîtra dans la planification, au même titre que les figures à apprendre.'**
  String get activeFigureHint;

  /// No description provided for @unfavoriteFigure.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la figure des favoris'**
  String get unfavoriteFigure;

  /// No description provided for @swapDaysTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Échanger deux jours'**
  String get swapDaysTooltip;

  /// No description provided for @swapDaysDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Échanger deux jours'**
  String get swapDaysDialogTitle;

  /// No description provided for @swapDaysConfirmButton.
  ///
  /// In fr, this message translates to:
  /// **'Échanger'**
  String get swapDaysConfirmButton;

  /// No description provided for @cannotSwapDoneFigureTitle.
  ///
  /// In fr, this message translates to:
  /// **'Échange impossible'**
  String get cannotSwapDoneFigureTitle;

  /// No description provided for @cannotSwapDoneFigure.
  ///
  /// In fr, this message translates to:
  /// **'Une figure déjà réalisée aujourd\'hui serait déplacée.'**
  String get cannotSwapDoneFigure;

  /// No description provided for @noFigurePlannedThisDay.
  ///
  /// In fr, this message translates to:
  /// **'Aucune figure prévue'**
  String get noFigurePlannedThisDay;

  /// No description provided for @swapDaysSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Les jours ont été échangés'**
  String get swapDaysSuccess;

  /// No description provided for @renfosTitle.
  ///
  /// In fr, this message translates to:
  /// **'Renfos'**
  String get renfosTitle;

  /// No description provided for @renfosHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'À quoi servent les renfos ?'**
  String get renfosHelpTitle;

  /// No description provided for @renfosHelpContent.
  ///
  /// In fr, this message translates to:
  /// **'Un renfo te permet de renforcer tes muscles en lien avec une ou plusieurs figures. Crée un renfo, associe-lui des figures, puis valide sa pratique depuis la séance du jour.\n\nUn renfo ne peut pas être travaillé si au moins une des ses figures l\'est ce jour-là.'**
  String get renfosHelpContent;

  /// No description provided for @addRenfo.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un renfo'**
  String get addRenfo;

  /// No description provided for @newRenfo.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau renfo'**
  String get newRenfo;

  /// No description provided for @editRenfo.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le renfo'**
  String get editRenfo;

  /// No description provided for @deleteRenfo.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le renfo'**
  String get deleteRenfo;

  /// No description provided for @deleteRenfoConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer \"{name}\" ? Cette action est irréversible.'**
  String deleteRenfoConfirm(String name);

  /// No description provided for @renfoAlreadyExistError.
  ///
  /// In fr, this message translates to:
  /// **'Ce renfo existe déjà.'**
  String get renfoAlreadyExistError;

  /// No description provided for @fieldRenfoName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get fieldRenfoName;

  /// No description provided for @noRenfos.
  ///
  /// In fr, this message translates to:
  /// **'Aucun renfo pour le moment'**
  String get noRenfos;

  /// No description provided for @renfoSessionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Renfo du jour'**
  String get renfoSessionTitle;

  /// No description provided for @noRenfoToday.
  ///
  /// In fr, this message translates to:
  /// **'Aucun renfo disponible aujourd\'hui'**
  String get noRenfoToday;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
