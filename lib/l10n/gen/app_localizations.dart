import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('fil'),
    Locale('hi'),
    Locale('ml'),
    Locale('ur'),
  ];

  /// The app name. Usually left untranslated (proper noun).
  ///
  /// In en, this message translates to:
  /// **'Wird'**
  String get appTitle;

  /// Generic 'Continue' / 'Next' button used across onboarding and the session flow.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// Generic 'Start' call-to-action.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get commonStart;

  /// Generic 'Cancel' action button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Generic 'Save' action button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Generic 'Delete' action button.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// Generic 'Done' action button.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// Generic 'Close' action button.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Generic 'Search' placeholder or label.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// Settings navigation item or screen title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// Bottom navigation bar item for Today screen.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// Bottom navigation bar item for Quran tab.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// Bottom navigation bar item for Hadith hub.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get navHadith;

  /// Quran hub card title shown once the user has a saved reading position.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get readerContinueReading;

  /// Quran hub card title shown on first boot before any reading position exists.
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get readerStartReading;

  /// Memorization session step indicator, e.g. 'Step 3 of 7'.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String progressStepOf(int current, int total);

  /// Locked-achievement progress hint, e.g. '5 / 7'. Usually just digits+slash; translate only if the language needs different numerals/format.
  ///
  /// In en, this message translates to:
  /// **'{current} / {target}'**
  String achievementProgress(int current, int target);

  /// Settings line showing when the last automatic local backup ran.
  ///
  /// In en, this message translates to:
  /// **'Last automatic backup: {date}'**
  String backupLastAuto(String date);

  /// Settings screen title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Language selection option in Settings.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Theme mode selection option in Settings.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// Backup section title in Settings.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// Snackbar notice when monthly automatic backup succeeds.
  ///
  /// In en, this message translates to:
  /// **'Monthly backup saved to this device'**
  String get settingsMonthlyBackupNotice;

  /// Bottom navigation bar item for Home tab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation bar item for Explore tab.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// Bottom navigation bar item for Duas tab.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get navDuas;

  /// Bottom navigation bar item for More tab.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// Bottom navigation bar item for Al-Manhaj tab.
  ///
  /// In en, this message translates to:
  /// **'Al-Manhaj'**
  String get navAlManhaj;

  /// Tooltip for profile button in home header.
  ///
  /// In en, this message translates to:
  /// **'Profile & settings'**
  String get headerProfileTooltip;

  /// Tooltip for reminders bell button in home header.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get headerRemindersTooltip;

  /// Section header title for location selection.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationTitle;

  /// Loading state indicator for location.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get locationLoading;

  /// Button label to auto-detect device location.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get locationUseMyLocation;

  /// Button label to open city selection dialog.
  ///
  /// In en, this message translates to:
  /// **'Choose city'**
  String get locationChooseCity;

  /// Button label while detecting GPS location.
  ///
  /// In en, this message translates to:
  /// **'Detecting…'**
  String get locationDetecting;

  /// Page title on Today progress screen.
  ///
  /// In en, this message translates to:
  /// **'My Progress'**
  String get todayMyProgress;

  /// Default Islamic greeting.
  ///
  /// In en, this message translates to:
  /// **'Assalamu alaikum'**
  String get todayGreeting;

  /// Status when all daily items are finished.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get todayAllDone;

  /// Button to start daily session.
  ///
  /// In en, this message translates to:
  /// **'Start Session'**
  String get todayStartSession;

  /// Card action to continue reading Quran.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get todayContinueReading;

  /// Title for 7-day activity chart.
  ///
  /// In en, this message translates to:
  /// **'Key Insights'**
  String get todayKeyInsights;

  /// Title for Explore hub screen.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreTitle;

  /// Section title for Duas & Adhkar in Explore.
  ///
  /// In en, this message translates to:
  /// **'Duas & Adhkar'**
  String get exploreSectionDuasAdhkar;

  /// Card title for Daily Adhkar.
  ///
  /// In en, this message translates to:
  /// **'Daily Adhkar'**
  String get exploreDailyAdhkarTitle;

  /// Card description for Daily Adhkar.
  ///
  /// In en, this message translates to:
  /// **'Morning & Evening Remembrance'**
  String get exploreDailyAdhkarDesc;

  /// Card title for Dua collections.
  ///
  /// In en, this message translates to:
  /// **'Dua Collections'**
  String get exploreDuaCollectionsTitle;

  /// Card description for Dua collections.
  ///
  /// In en, this message translates to:
  /// **'Supplications by Circumstance'**
  String get exploreDuaCollectionsDesc;

  /// Title for More screen.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// Section title on More screen.
  ///
  /// In en, this message translates to:
  /// **'Your Journey'**
  String get moreYourJourney;

  /// Card title for Progress on More screen.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get moreProgressTitle;

  /// Card description for Progress on More screen.
  ///
  /// In en, this message translates to:
  /// **'Your heatmap, streaks, and totals'**
  String get moreProgressDesc;

  /// Card title for Achievements on More screen.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get moreAchievementsTitle;

  /// Card description for Achievements on More screen.
  ///
  /// In en, this message translates to:
  /// **'Milestones unlocked on your journey'**
  String get moreAchievementsDesc;

  /// Title for Qibla compass screen.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qiblaTitle;

  /// Title for Zakah screen.
  ///
  /// In en, this message translates to:
  /// **'Zakah calculator'**
  String get zakahTitle;

  /// Title for Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get tasbihTitle;

  /// Title for Quran screen.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quranTitle;

  /// Title for Quran hub screen.
  ///
  /// In en, this message translates to:
  /// **'The Holy Quran'**
  String get quranHubTitle;

  /// Title for Progress screen.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// Title for Knowledge Library screen.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Library'**
  String get knowledgeLibraryTitle;

  /// Title for Hadith collections screen.
  ///
  /// In en, this message translates to:
  /// **'Hadith Collections'**
  String get hadithCollectionsTitle;

  /// Title for Search screen.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// Title for 40 Hadith Nawawi screen.
  ///
  /// In en, this message translates to:
  /// **'40 Hadith of an-Nawawi'**
  String get hadithNawawiTitle;

  /// Title for Duas screen.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get duasTitle;

  /// Title for 99 Names of Allah screen.
  ///
  /// In en, this message translates to:
  /// **'99 Names of Allah'**
  String get namesOfAllahTitle;

  /// Title for Library screen.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTitle;

  /// Title for Al-Manhaj screen.
  ///
  /// In en, this message translates to:
  /// **'Al-Manhaj'**
  String get alManhajTitle;

  /// Title for Achievements screen.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// Title for Session screen.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get sessionTitle;

  /// Title for About screen.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// Title for Downloads screen.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadsTitle;

  /// Message shown on session celebration screen.
  ///
  /// In en, this message translates to:
  /// **'Today\'s portion complete!'**
  String get celebrationPortionComplete;

  /// Section header for study and reference in Explore.
  ///
  /// In en, this message translates to:
  /// **'Study & Reference'**
  String get exploreSectionStudy;

  /// Reading hub section header above the resume/index cards.
  ///
  /// In en, this message translates to:
  /// **'Surah collections'**
  String get readingSurahCollections;

  /// Reading hub Start card subtitle when the user has not read before.
  ///
  /// In en, this message translates to:
  /// **'Begin with Al-Fatihah'**
  String get readingBeginFatiha;

  /// Reading hub Continue card button.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get readingResume;

  /// Reading hub card title: browse the full surah list.
  ///
  /// In en, this message translates to:
  /// **'Surah index'**
  String get readingSurahIndex;

  /// Reading hub Surah index card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse all 114 surahs'**
  String get readingBrowseAll;

  /// Reading hub Surah index card button.
  ///
  /// In en, this message translates to:
  /// **'Index list'**
  String get readingIndexList;

  /// Reading hub section header + card title for the spaced-repetition session.
  ///
  /// In en, this message translates to:
  /// **'Memorisation'**
  String get readingMemorization;

  /// Reading hub Memorization card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your spaced-repetition session'**
  String get readingMemorizationDesc;

  /// Generic Open button.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// Generic Browse button.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get commonBrowse;

  /// Generic Explore button.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get commonExplore;

  /// Generic Review button.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get commonReview;

  /// Generic View button.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get commonView;

  /// Explore hub search launcher placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search surahs, duas & hadiths'**
  String get exploreSearchHint;

  /// Explore section header for Zakah + Qibla.
  ///
  /// In en, this message translates to:
  /// **'Calculate & navigate'**
  String get exploreSectionCalcNavigate;

  /// Explore section header for adhkar reminders.
  ///
  /// In en, this message translates to:
  /// **'Time-aware reminders'**
  String get exploreSectionReminders;

  /// Explore section header for Tasbih + 99 Names.
  ///
  /// In en, this message translates to:
  /// **'Dhikr & devotion'**
  String get exploreSectionDhikr;

  /// Explore Hadith collections card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sahih Bukhari, Muslim & more'**
  String get exploreHadithDesc;

  /// Explore Knowledge Library card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Books on Aqeedah, Fiqh, Tafsir & more'**
  String get exploreKnowledgeDesc;

  /// Explore Zakah card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Calculate your obligatory Zakah'**
  String get exploreZakahDesc;

  /// Explore Zakah card button.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get exploreCalculate;

  /// Explore Qibla card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Find the direction to the Ka\'bah'**
  String get exploreQiblaDesc;

  /// Explore Qibla card button.
  ///
  /// In en, this message translates to:
  /// **'Find Qibla'**
  String get exploreFindQibla;

  /// Explore morning adhkar card title.
  ///
  /// In en, this message translates to:
  /// **'Morning adhkar'**
  String get exploreMorningAdhkarTitle;

  /// Explore morning adhkar card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Hisn al-Muslim morning remembrance'**
  String get exploreMorningAdhkarDesc;

  /// Explore evening adhkar card title.
  ///
  /// In en, this message translates to:
  /// **'Evening adhkar'**
  String get exploreEveningAdhkarTitle;

  /// Explore evening adhkar card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Hisn al-Muslim evening remembrance'**
  String get exploreEveningAdhkarDesc;

  /// Explore adhkar card button.
  ///
  /// In en, this message translates to:
  /// **'Recite'**
  String get exploreRecite;

  /// Explore Tasbih card title.
  ///
  /// In en, this message translates to:
  /// **'Tasbih counter'**
  String get exploreTasbihTitle;

  /// Explore Tasbih card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Digital counter for daily dhikr'**
  String get exploreTasbihDesc;

  /// Explore Tasbih card button.
  ///
  /// In en, this message translates to:
  /// **'Open tasbih'**
  String get exploreOpenTasbih;

  /// Explore 99 Names card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Asma ul-Husna with meanings'**
  String get exploreNamesDesc;

  /// Explore 99 Names card button.
  ///
  /// In en, this message translates to:
  /// **'Open names'**
  String get exploreOpenNames;

  /// More tab section header.
  ///
  /// In en, this message translates to:
  /// **'Library & downloads'**
  String get moreLibraryDownloads;

  /// More tab: manage translation/hadith downloads card.
  ///
  /// In en, this message translates to:
  /// **'Content Library'**
  String get moreContentLibraryTitle;

  /// More Content Library card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage translations & collections'**
  String get moreContentLibraryDesc;

  /// More Knowledge Library card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic books to read offline'**
  String get moreKnowledgeDesc;

  /// More Al-Manhaj card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Guided learning — coming soon'**
  String get moreAlManhajDesc;

  /// More Al-Manhaj card button.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get moreDiscover;

  /// More tab section header.
  ///
  /// In en, this message translates to:
  /// **'Settings & about'**
  String get moreSettingsAbout;

  /// More Settings tile subtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan, reciter, theme, notifications'**
  String get moreSettingsSubtitle;

  /// More About tile subtitle.
  ///
  /// In en, this message translates to:
  /// **'Foundation, license, and credits'**
  String get moreAboutSubtitle;

  /// Home greeting with the user's name.
  ///
  /// In en, this message translates to:
  /// **'Assalamu alaikum, {name}'**
  String todayGreetingNamed(Object name);

  /// Home hero card when nothing remains for today.
  ///
  /// In en, this message translates to:
  /// **'Today\'s portions are done'**
  String get todayGoalDone;

  /// Today plan panel: how many of today's portions (new + reviews) are done.
  ///
  /// In en, this message translates to:
  /// **'{done} of {planned} portions done today'**
  String todayGoalProgress(Object done, Object planned);

  /// Home hero breakdown: new items, reviews, estimated minutes.
  ///
  /// In en, this message translates to:
  /// **'{newCount} new · {reviews} reviews · ~{minutes} min'**
  String todayBreakdown(Object newCount, Object reviews, Object minutes);

  /// Home hero streak + weekly goal line.
  ///
  /// In en, this message translates to:
  /// **'{streak} day streak · {completed}/{goal} this week'**
  String todayStreakWeek(Object streak, Object completed, Object goal);

  /// Breakdown row: new memorization.
  ///
  /// In en, this message translates to:
  /// **'Sabaq (new)'**
  String get todaySabaq;

  /// Breakdown row: recent revision.
  ///
  /// In en, this message translates to:
  /// **'Sabqi (recent revision)'**
  String get todaySabqi;

  /// Breakdown row: long-term revision.
  ///
  /// In en, this message translates to:
  /// **'Manzil (long-term revision)'**
  String get todayManzil;

  /// Home section eyebrow above the continue-reading card.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get todaySectionContinue;

  /// Home section eyebrow.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get todaySectionRecent;

  /// Home section eyebrow.
  ///
  /// In en, this message translates to:
  /// **'Streak & insights'**
  String get todaySectionStreak;

  /// Home section eyebrow above adhkar tiles.
  ///
  /// In en, this message translates to:
  /// **'Remembrance'**
  String get todaySectionRemembrance;

  /// Home section eyebrow above the tools row.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get todaySectionTools;

  /// Recent-activity row, session not yet done.
  ///
  /// In en, this message translates to:
  /// **'Today\'s session in progress'**
  String get todaySessionInProgress;

  /// Recent-activity row, session done.
  ///
  /// In en, this message translates to:
  /// **'Today\'s session completed'**
  String get todaySessionCompleted;

  /// Recent-activity row for a newly unlocked achievement.
  ///
  /// In en, this message translates to:
  /// **'Unlocked: {title}'**
  String todayUnlocked(Object title);

  /// Streak card label.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get todayCurrentStreak;

  /// Home card label for the normal Quran reading streak (distinct from the memorization streak).
  ///
  /// In en, this message translates to:
  /// **'Reading streak'**
  String get todayReadingStreak;

  /// Streak card day count.
  ///
  /// In en, this message translates to:
  /// **'{streak, plural, =1{1 day} other{{streak} days}}'**
  String todayStreakDays(int streak);

  /// Key-insights empty state on a fresh install.
  ///
  /// In en, this message translates to:
  /// **'Complete a session to start\nyour 7-day activity chart'**
  String get todayInsightsEmpty;

  /// Ease-back banner after a break.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Today\'s new material is halved to help you ease back in.'**
  String get todayWelcomeBack;

  /// Al-Manhaj teaser card on Home.
  ///
  /// In en, this message translates to:
  /// **'Discover Al-Manhaj — coming soon'**
  String get todayAlManhajTeaser;

  /// Short Zakah label for the Home tools pill.
  ///
  /// In en, this message translates to:
  /// **'Zakah'**
  String get zakahShort;

  /// Reader options bottom-sheet title.
  ///
  /// In en, this message translates to:
  /// **'Reader options'**
  String get readerOptions;

  /// Reader option toggle.
  ///
  /// In en, this message translates to:
  /// **'Classic Mushaf mode'**
  String get readerMushafMode;

  /// Reader Mushaf-mode subtitle.
  ///
  /// In en, this message translates to:
  /// **'Continuous Arabic page layout'**
  String get readerMushafModeDesc;

  /// Reader option toggle.
  ///
  /// In en, this message translates to:
  /// **'Tajweed highlighting'**
  String get readerTajweed;

  /// Reader Tajweed subtitle.
  ///
  /// In en, this message translates to:
  /// **'Colour-coded Tajweed rules'**
  String get readerTajweedDesc;

  /// Reader translation toggle + inline label.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get readerTranslation;

  /// Inline bold lead-in before the ayah translation.
  ///
  /// In en, this message translates to:
  /// **'Translation:'**
  String get readerTranslationLabel;

  /// Reader transliteration toggle.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get readerTransliteration;

  /// Reader translation-language chooser label.
  ///
  /// In en, this message translates to:
  /// **'Translation language'**
  String get readerTranslationLanguage;

  /// Reader link to the Content Library.
  ///
  /// In en, this message translates to:
  /// **'More translations in Library'**
  String get readerMoreTranslations;

  /// Reader font-size slider label.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get readerFontSize;

  /// Reader reciter picker label.
  ///
  /// In en, this message translates to:
  /// **'Reciter'**
  String get readerReciter;

  /// Reader auto-play toggle.
  ///
  /// In en, this message translates to:
  /// **'Auto-play on swipe'**
  String get readerAutoPlaySwipe;

  /// Reader auto-play subtitle.
  ///
  /// In en, this message translates to:
  /// **'Paging to another ayah plays it automatically'**
  String get readerAutoPlaySwipeDesc;

  /// SnackBar when picking an uninstalled translation language.
  ///
  /// In en, this message translates to:
  /// **'{language} isn\'t downloaded yet — get it from the Library.'**
  String readerLangNotDownloaded(Object language);

  /// Reader reciter sample-play tooltip.
  ///
  /// In en, this message translates to:
  /// **'Play sample'**
  String get readerPlaySample;

  /// Generic Download button/tooltip.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get commonDownload;

  /// Generic Read tooltip.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get commonRead;

  /// Book reader app-bar fallback title.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get bookReaderTitle;

  /// Knowledge book-list search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search titles and authors'**
  String get bookSearchHint;

  /// Knowledge book-list empty state.
  ///
  /// In en, this message translates to:
  /// **'No books match'**
  String get bookNoMatch;

  /// Book download confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'Download book?'**
  String get bookDownloadConfirmTitle;

  /// Book download confirm dialog body.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is {size}. It will be saved to this device for offline reading.'**
  String bookDownloadConfirmBody(Object title, Object size);

  /// Surah screen: open the paged reader tooltip.
  ///
  /// In en, this message translates to:
  /// **'Open in reader'**
  String get surahOpenInReader;

  /// Dua group screen fallback title.
  ///
  /// In en, this message translates to:
  /// **'Unknown group'**
  String get duaUnknownGroup;

  /// Hadith chapter detail search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search by hadith number or keyword'**
  String get hadithSearchHint;

  /// Hadith chapter detail empty state.
  ///
  /// In en, this message translates to:
  /// **'No matching hadith'**
  String get hadithNoMatch;

  /// Duas tab section header.
  ///
  /// In en, this message translates to:
  /// **'Daily Adhkar'**
  String get duasDailyAdhkar;

  /// Duas tab search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search occasions (e.g. \"travel\", \"sleep\")'**
  String get duasSearchHint;

  /// Duas tab section header for the essential shelf.
  ///
  /// In en, this message translates to:
  /// **'Essential'**
  String get duasEssential;

  /// Duas tab section header grouping occasions.
  ///
  /// In en, this message translates to:
  /// **'By circumstance'**
  String get duasByCircumstance;

  /// Duas tab search empty state.
  ///
  /// In en, this message translates to:
  /// **'No matching occasions'**
  String get duasNoMatch;

  /// Adhkar card status, done.
  ///
  /// In en, this message translates to:
  /// **'Completed today'**
  String get duasCompletedToday;

  /// Adhkar card status, pending.
  ///
  /// In en, this message translates to:
  /// **'Not done yet today'**
  String get duasNotDoneToday;

  /// Link to switch to morning adhkar.
  ///
  /// In en, this message translates to:
  /// **'View morning adhkar'**
  String get duasViewMorning;

  /// Link to switch to evening adhkar.
  ///
  /// In en, this message translates to:
  /// **'View evening adhkar'**
  String get duasViewEvening;

  /// Hadith shelf search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search collections by book or title'**
  String get hadithSearchCollections;

  /// Count pill on a hadith collection card.
  ///
  /// In en, this message translates to:
  /// **'{count} hadiths'**
  String hadithCount(Object count);

  /// Nawawi 40 collection card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Essential compilation covering core principles of Islam'**
  String get hadithNawawiDesc;

  /// Hadith collection download status.
  ///
  /// In en, this message translates to:
  /// **'Downloaded — tap to open'**
  String get hadithStatusDownloaded;

  /// Hadith collection download status.
  ///
  /// In en, this message translates to:
  /// **'Download failed — tap to retry'**
  String get hadithStatusFailed;

  /// Hadith collection download status.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get hadithStatusNotDownloaded;

  /// Hadith collection details tooltip.
  ///
  /// In en, this message translates to:
  /// **'Collection details'**
  String get hadithCollectionDetails;

  /// Hadith list search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search hadith'**
  String get hadithListSearch;

  /// Generic All filter chip.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// Bookmarked filter chip.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get commonBookmarked;

  /// Hadith list empty state.
  ///
  /// In en, this message translates to:
  /// **'No hadith match'**
  String get hadithListNoMatch;

  /// Tasbih preset section header.
  ///
  /// In en, this message translates to:
  /// **'Multi-stage remembrance'**
  String get tasbihMultiStage;

  /// Tasbih preset section header.
  ///
  /// In en, this message translates to:
  /// **'Individual dhikr presets'**
  String get tasbihIndividualPresets;

  /// Tasbih counter hint.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere'**
  String get tasbihTapAnywhere;

  /// Tasbih counter: change preset link.
  ///
  /// In en, this message translates to:
  /// **'Choose another preset'**
  String get tasbihChooseAnother;

  /// Tasbih completed count.
  ///
  /// In en, this message translates to:
  /// **'Complete — {done} / {total}'**
  String tasbihComplete(Object done, Object total);

  /// Qibla empty state.
  ///
  /// In en, this message translates to:
  /// **'Set your city to calculate the Qibla direction — the same location used for prayer times.'**
  String get qiblaSetCity;

  /// Qibla accuracy disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Based on {city} — a city-level estimate, not exact GPS.'**
  String qiblaBasedOn(Object city);

  /// Qibla bearing readout.
  ///
  /// In en, this message translates to:
  /// **'{degrees}° from North'**
  String qiblaFromNorth(Object degrees);

  /// Qibla live-compass loading.
  ///
  /// In en, this message translates to:
  /// **'Reading compass…'**
  String get qiblaReadingCompass;

  /// Qibla live heading vs bearing.
  ///
  /// In en, this message translates to:
  /// **'Facing {heading}° — Qibla is {qibla}°'**
  String qiblaFacing(Object heading, Object qibla);

  /// Compass north abbreviation.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get qiblaNorth;

  /// 99 Names search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search by name or meaning'**
  String get asmaSearchHint;

  /// 99 Names empty state.
  ///
  /// In en, this message translates to:
  /// **'No matching name'**
  String get asmaNoMatch;

  /// Adhkar reader completion.
  ///
  /// In en, this message translates to:
  /// **'All done!'**
  String get adhkarAllDone;

  /// Adhkar reader complete button.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get adhkarMarkCompleted;

  /// Adhkar reader restart button.
  ///
  /// In en, this message translates to:
  /// **'Read again'**
  String get adhkarReadAgain;

  /// Shown when the morning adhkar are done for the day (celebration dialog and already-done view).
  ///
  /// In en, this message translates to:
  /// **'You\'ve completed today\'s morning adhkar.'**
  String get adhkarCompletedMorning;

  /// Shown when the evening adhkar are done for the day (celebration dialog and already-done view).
  ///
  /// In en, this message translates to:
  /// **'You\'ve completed today\'s evening adhkar.'**
  String get adhkarCompletedEvening;

  /// Adhkar completion — one or more achievements newly unlocked.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked: {names}'**
  String adhkarAchievementUnlocked(String names);

  /// Progress stat tile.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get progressCurrentStreak;

  /// Progress stat tile.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get progressLongestStreak;

  /// Progress stat tile.
  ///
  /// In en, this message translates to:
  /// **'Days consistent'**
  String get progressDaysConsistent;

  /// Progress stat tile: memorized ayahs.
  ///
  /// In en, this message translates to:
  /// **'Ayahs'**
  String get progressAyahs;

  /// Progress stat tile: hadith learned.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get progressHadith;

  /// Progress stat tile: duas learned.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get progressDuas;

  /// Progress stat label.
  ///
  /// In en, this message translates to:
  /// **'Review accuracy'**
  String get progressReviewAccuracy;

  /// Progress review-accuracy empty state.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get progressNoReviews;

  /// Progress estimate label.
  ///
  /// In en, this message translates to:
  /// **'Estimated completion'**
  String get progressEstimatedCompletion;

  /// Progress estimate empty state.
  ///
  /// In en, this message translates to:
  /// **'Not enough pace data yet'**
  String get progressNoPaceData;

  /// Achievements category.
  ///
  /// In en, this message translates to:
  /// **'Quranic journey'**
  String get achievementsQuranicJourney;

  /// Achievements category.
  ///
  /// In en, this message translates to:
  /// **'Path of hadith'**
  String get achievementsPathOfHadith;

  /// Achievements category.
  ///
  /// In en, this message translates to:
  /// **'Dhikr & devotion'**
  String get achievementsDhikrDevotion;

  /// Achievements category.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get achievementsConsistency;

  /// Achievements progress header (N of M unlocked).
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get achievementsUnlocked;

  /// Knowledge Library subtitle.
  ///
  /// In en, this message translates to:
  /// **'Books published by IslamHouse, downloaded on demand.'**
  String get knowledgePublishedBy;

  /// Knowledge Library empty state for a language.
  ///
  /// In en, this message translates to:
  /// **'No books in this language yet.'**
  String get knowledgeNoBooks;

  /// Content Library section header.
  ///
  /// In en, this message translates to:
  /// **'Quran audio'**
  String get libraryQuranAudio;

  /// Content Library Quran-audio card.
  ///
  /// In en, this message translates to:
  /// **'Recitation audio downloads'**
  String get libraryRecitationDownloads;

  /// Content Library section header.
  ///
  /// In en, this message translates to:
  /// **'Quran translations'**
  String get libraryQuranTranslations;

  /// Content Library translation search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search languages'**
  String get librarySearchLanguages;

  /// Content Library section header.
  ///
  /// In en, this message translates to:
  /// **'Hadith collections'**
  String get libraryHadithCollections;

  /// Content Library item status: complete.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get libraryDownloaded;

  /// Content Library item status: failed.
  ///
  /// In en, this message translates to:
  /// **'Download failed — tap to retry'**
  String get libraryDownloadFailed;

  /// Content Library item status: not downloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get libraryNotDownloaded;

  /// Al-Manhaj coming-soon description.
  ///
  /// In en, this message translates to:
  /// **'A structured Islamic-studies platform — coming soon, in shā’ Allah. It will offer sequenced courses grounded in the Quran and Sunnah upon the understanding of the Salaf: guided study tracks, vetted texts and audio, and teacher commentary — all in the same neutral, aqeedah-safe spirit as Wird.'**
  String get almanhajComingSoon;

  /// Al-Manhaj offline reassurance.
  ///
  /// In en, this message translates to:
  /// **'Wird itself stays fully offline and account-free — no sign-in, ever.'**
  String get almanhajOfflineNote;

  /// Al-Manhaj support card title.
  ///
  /// In en, this message translates to:
  /// **'Support this project'**
  String get almanhajSupportTitle;

  /// Al-Manhaj support card body.
  ///
  /// In en, this message translates to:
  /// **'Wird has no account, no ads, and no server — it stays free. If it has been useful, you can support development here:'**
  String get almanhajSupportBody;

  /// Knowledge Library discipline card: book count.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String knowledgeBooksCount(Object count);

  /// Generic Copy action.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// Generic Share action.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// Generic Clear action.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// The word 'Surah' as a standalone label.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get commonSurahWord;

  /// Session screen empty state.
  ///
  /// In en, this message translates to:
  /// **'Nothing to do right now.'**
  String get sessionNothingToDo;

  /// Memorization fade step 1.
  ///
  /// In en, this message translates to:
  /// **'Read it once more, in full.'**
  String get flowReadOnceMore;

  /// Memorization fade step 2.
  ///
  /// In en, this message translates to:
  /// **'Just the first word of each line now — recall the rest.'**
  String get flowFirstWord;

  /// Memorization fade step 3.
  ///
  /// In en, this message translates to:
  /// **'Fully hidden — recall it from memory.'**
  String get flowFullyHidden;

  /// Talqin step, with audio.
  ///
  /// In en, this message translates to:
  /// **'Listen & repeat — play the recitation, or recite it yourself and press Continue when ready.'**
  String get flowListenRepeatAudio;

  /// Talqin step, no audio.
  ///
  /// In en, this message translates to:
  /// **'Listen & repeat — read the text aloud, then Continue.'**
  String get flowListenRepeatText;

  /// Session play button.
  ///
  /// In en, this message translates to:
  /// **'Play recitation'**
  String get flowPlayRecitation;

  /// Session repeat-counter hint.
  ///
  /// In en, this message translates to:
  /// **'Tap after each repeat'**
  String get flowTapAfterRepeat;

  /// Session meaning step header.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get flowMeaning;

  /// Chain-recall step.
  ///
  /// In en, this message translates to:
  /// **'Chain recall — tap each line to reveal it, and recall the next one\'s beginning from the previous one\'s ending.'**
  String get flowChainRecall;

  /// Self-test step.
  ///
  /// In en, this message translates to:
  /// **'Self-test — recite it fully from memory, then reveal to check.'**
  String get flowSelfTest;

  /// Self-test reveal button.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get flowReveal;

  /// Self-grade button: not memorised yet, bring it back soon.
  ///
  /// In en, this message translates to:
  /// **'Needs work'**
  String get flowNeedsWork;

  /// Downloads screen web note.
  ///
  /// In en, this message translates to:
  /// **'The web app streams audio — install the Android app for offline recitation.'**
  String get downloadsWebNote;

  /// Downloads scope option.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get downloadsMyPlan;

  /// Downloads scope option.
  ///
  /// In en, this message translates to:
  /// **'Full Quran'**
  String get downloadsFullQuran;

  /// Downloads Wi-Fi toggle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only'**
  String get downloadsWifiOnly;

  /// Download status: paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get downloadsPaused;

  /// Download status: failed.
  ///
  /// In en, this message translates to:
  /// **'Failed — tap to retry'**
  String get downloadsFailed;

  /// Data sources screen title.
  ///
  /// In en, this message translates to:
  /// **'Data sources & licenses'**
  String get dataSourcesTitle;

  /// Log viewer title.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics & logs'**
  String get logsTitle;

  /// Log viewer copied toast.
  ///
  /// In en, this message translates to:
  /// **'Logs copied'**
  String get logsCopied;

  /// Log viewer empty state.
  ///
  /// In en, this message translates to:
  /// **'No logs captured yet.'**
  String get logsEmpty;

  /// Plan edit screen title.
  ///
  /// In en, this message translates to:
  /// **'Edit Quran plan'**
  String get planEditTitle;

  /// Plan edit section: what to memorize.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get planSelection;

  /// Plan scope option.
  ///
  /// In en, this message translates to:
  /// **'The whole Quran'**
  String get planWholeQuran;

  /// Plan scope option.
  ///
  /// In en, this message translates to:
  /// **'Specific juz (para)'**
  String get planSpecificJuz;

  /// Plan scope option.
  ///
  /// In en, this message translates to:
  /// **'Specific surahs'**
  String get planSpecificSurahs;

  /// Plan edit section: order.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get planDirection;

  /// Plan order option.
  ///
  /// In en, this message translates to:
  /// **'Normal order (start to end)'**
  String get planNormalOrder;

  /// Plan order option.
  ///
  /// In en, this message translates to:
  /// **'Reversed order (an-Nas first)'**
  String get planReversedOrder;

  /// Plan edit daily-minutes label.
  ///
  /// In en, this message translates to:
  /// **'Daily minutes'**
  String get planDailyMinutes;

  /// Plan edit save button.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get planSaveChanges;

  /// Short minutes label for chips.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String commonMinutesShort(Object count);

  /// Talqin repeat counter.
  ///
  /// In en, this message translates to:
  /// **'Repeated {done} of {target} times'**
  String flowRepeatedCount(Object done, Object target);

  /// Generic Stop button.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get commonStop;

  /// Self-grade button: memorised, space out the next review.
  ///
  /// In en, this message translates to:
  /// **'I\'ve got it'**
  String get flowGotIt;

  /// Reset confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get settingsResetSure;

  /// Reset confirm dialog body.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone from within the app — you would need to restore the backup manually. Reset {label} progress now?'**
  String settingsResetBody(Object label);

  /// Settings section: memorization plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get settingsPlan;

  /// Settings note when plan has no Quran.
  ///
  /// In en, this message translates to:
  /// **'No Quran selection in your current plan.'**
  String get settingsNoQuranSelection;

  /// Settings theme-colour label.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get settingsColour;

  /// Settings section.
  ///
  /// In en, this message translates to:
  /// **'Prayer times'**
  String get settingsPrayerTimes;

  /// Settings section.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// Settings web notifications limitation note.
  ///
  /// In en, this message translates to:
  /// **'The web app can\'t reliably post reminders while it isn\'t open — install the Android app for daily and adhkar reminders. The Duas tab still shows which adhkar period it is right now.'**
  String get settingsWebNotifNote;

  /// Settings backup export button.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get settingsExportData;

  /// Settings backup note when none yet.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups run monthly on this device.'**
  String get settingsBackupsMonthly;

  /// Settings reset section header.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get settingsResetProgress;

  /// Settings reset-all button.
  ///
  /// In en, this message translates to:
  /// **'Reset everything'**
  String get settingsResetEverything;

  /// Settings About row.
  ///
  /// In en, this message translates to:
  /// **'About & data sources'**
  String get settingsAboutDataSources;

  /// Prayer-time method option.
  ///
  /// In en, this message translates to:
  /// **'Auto (based on location)'**
  String get settingsPrayerMethodAuto;

  /// Prayer-time method option.
  ///
  /// In en, this message translates to:
  /// **'Online (AlAdhan calendar)'**
  String get settingsPrayerMethodOnline;

  /// Prayer-time method option.
  ///
  /// In en, this message translates to:
  /// **'Offline (calculated on-device)'**
  String get settingsPrayerMethodOffline;

  /// Settings notification toggle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get settingsDailyReminder;

  /// Settings reminder-time label.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get settingsReminderTime;

  /// Settings notification toggle.
  ///
  /// In en, this message translates to:
  /// **'Morning adhkar reminder'**
  String get settingsMorningReminder;

  /// Morning adhkar reminder subtitle.
  ///
  /// In en, this message translates to:
  /// **'A silent, ongoing reminder from Fajr until it\'s done'**
  String get settingsMorningReminderDesc;

  /// Settings notification toggle.
  ///
  /// In en, this message translates to:
  /// **'Evening adhkar reminder'**
  String get settingsEveningReminder;

  /// Evening adhkar reminder subtitle.
  ///
  /// In en, this message translates to:
  /// **'A silent, ongoing reminder from Asr until it\'s done'**
  String get settingsEveningReminderDesc;

  /// Settings notification toggle.
  ///
  /// In en, this message translates to:
  /// **'Streak-at-risk reminder'**
  String get settingsStreakReminder;

  /// Settings adhan-tone label.
  ///
  /// In en, this message translates to:
  /// **'Adhan tone'**
  String get settingsAdhanTone;

  /// Adhan tone picker title.
  ///
  /// In en, this message translates to:
  /// **'Choose adhan tone'**
  String get settingsChooseAdhanTone;

  /// Adhan preview button.
  ///
  /// In en, this message translates to:
  /// **'Preview adhan'**
  String get settingsPreviewAdhan;

  /// Adhan per-prayer selector intro.
  ///
  /// In en, this message translates to:
  /// **'Remind me with adhan for (needs a location set above):'**
  String get settingsRemindAdhanFor;

  /// Reset confirm dialog title (first).
  ///
  /// In en, this message translates to:
  /// **'Reset {label} progress?'**
  String settingsResetTitle(Object label);

  /// Reset confirm dialog body (first).
  ///
  /// In en, this message translates to:
  /// **'This erases your {label} memorisation progress and starts it over from scratch. A backup of your current data will be exported first.'**
  String settingsResetFirstBody(Object label);

  /// Reset-progress chip per scope.
  ///
  /// In en, this message translates to:
  /// **'Reset {label}'**
  String settingsResetChip(Object label);

  /// Prayer-times source indicator.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String settingsSource(Object source);

  /// Streak-at-risk reminder subtitle.
  ///
  /// In en, this message translates to:
  /// **'A heads-up 2 hours before your reminder if today\'s portion isn\'t done yet'**
  String get settingsStreakReminderDesc;

  /// Onboarding offline-disclaimer dialog title.
  ///
  /// In en, this message translates to:
  /// **'Welcome — a quick note'**
  String get obDisclaimerTitle;

  /// Onboarding offline-disclaimer dialog body.
  ///
  /// In en, this message translates to:
  /// **'Wird is fully offline. Your progress lives on this device — you never need an account to use any part of the app.'**
  String get obDisclaimerBody;

  /// Generic acknowledge button.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// Generic finish button.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get commonFinish;

  /// Onboarding language step title.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get obLanguageTitle;

  /// Onboarding language step subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred display language for Wird.'**
  String get obLanguageSubtitle;

  /// Onboarding welcome step title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wird'**
  String get obWelcomeTitle;

  /// Onboarding welcome body.
  ///
  /// In en, this message translates to:
  /// **'Memorise the Quran, the 40 Hadith of an-Nawawi, and daily duas — at your own pace, fully offline.'**
  String get obWelcomeBody;

  /// Onboarding profile step title.
  ///
  /// In en, this message translates to:
  /// **'What\'s your name?'**
  String get obNameTitle;

  /// Onboarding name field label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get obName;

  /// Onboarding avatar picker label.
  ///
  /// In en, this message translates to:
  /// **'Pick an icon'**
  String get obPickIcon;

  /// Onboarding restore button.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get obRestoreBackup;

  /// Onboarding restore error.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String obRestoreFailed(Object error);

  /// Onboarding finish error.
  ///
  /// In en, this message translates to:
  /// **'Could not finish setup: {error}'**
  String obFinishError(Object error);

  /// Onboarding scope step title.
  ///
  /// In en, this message translates to:
  /// **'What do you want to memorise?'**
  String get obScopeTitle;

  /// Onboarding scope: hadith option.
  ///
  /// In en, this message translates to:
  /// **'40 Hadith of an-Nawawi'**
  String get obScopeHadith;

  /// Onboarding scope: duas option.
  ///
  /// In en, this message translates to:
  /// **'Also start with morning/evening duas'**
  String get obScopeAlsoDuas;

  /// Onboarding duas option subtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds the adhkar set to your memorisation queue — you can add or remove individual duas any time from the Duas tab.'**
  String get obScopeAlsoDuasDesc;

  /// Onboarding scope validation.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one of Quran or Hadith.'**
  String get obScopeChooseOne;

  /// Onboarding Quran-selection step title (skip case).
  ///
  /// In en, this message translates to:
  /// **'Quran selection'**
  String get obQuranSelTitle;

  /// Onboarding when Quran not chosen.
  ///
  /// In en, this message translates to:
  /// **'You\'ve chosen to skip Quran memorisation.'**
  String get obQuranSkip;

  /// Onboarding Quran-scope step title.
  ///
  /// In en, this message translates to:
  /// **'How much of the Quran?'**
  String get obQuranHowMuch;

  /// Onboarding reversed-order explanation.
  ///
  /// In en, this message translates to:
  /// **'Reversed order follows the traditional \"from the back\" method: juz 30 first, shortest surahs first — great for building momentum early on.'**
  String get obReversedNote;

  /// Onboarding daily-time step title.
  ///
  /// In en, this message translates to:
  /// **'How much time per day?'**
  String get obTimeTitle;

  /// Onboarding pace estimate.
  ///
  /// In en, this message translates to:
  /// **'At this pace, you could finish your Quran selection in {duration}.'**
  String obPaceEstimate(Object duration);

  /// Onboarding notifications step title.
  ///
  /// In en, this message translates to:
  /// **'Stay consistent'**
  String get obConsistentTitle;

  /// Onboarding web-notifications note.
  ///
  /// In en, this message translates to:
  /// **'Notifications aren\'t available in the web app — install the Android app for reminders.'**
  String get obNotifWeb;

  /// Onboarding morning adhkar reminder subtitle.
  ///
  /// In en, this message translates to:
  /// **'30 minutes after Fajr'**
  String get obMorningReminderDesc;

  /// Onboarding evening adhkar reminder subtitle.
  ///
  /// In en, this message translates to:
  /// **'30 minutes after Asr'**
  String get obEveningReminderDesc;

  /// Onboarding adhan toggle.
  ///
  /// In en, this message translates to:
  /// **'Prayer-time adhan'**
  String get obPrayerAdhan;

  /// Onboarding adhan toggle subtitle.
  ///
  /// In en, this message translates to:
  /// **'Play the call to prayer at each of the five prayer times (needs your location; fine-tune per prayer in Settings)'**
  String get obPrayerAdhanDesc;

  /// Onboarding final step title.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get obAllSet;

  /// Onboarding final step web note.
  ///
  /// In en, this message translates to:
  /// **'The web app streams recitation audio, so there\'s nothing to download here — install the Android app if you want it fully offline.'**
  String get obWebAudioNote;

  /// Onboarding download step title.
  ///
  /// In en, this message translates to:
  /// **'Download for offline use'**
  String get obDownloadTitle;

  /// Onboarding download step body.
  ///
  /// In en, this message translates to:
  /// **'Download the recitation audio for your plan now, so everything works without an internet connection. You can always do this later from Settings → Downloads.'**
  String get obDownloadDesc;

  /// Onboarding download button.
  ///
  /// In en, this message translates to:
  /// **'Download now'**
  String get obDownloadNow;

  /// Onboarding skip-download button.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get obSkipForNow;

  /// Onboarding extra-translation picker label.
  ///
  /// In en, this message translates to:
  /// **'Additional translation (optional)'**
  String get obAddlTranslation;

  /// Onboarding extra-translation description.
  ///
  /// In en, this message translates to:
  /// **'Choose one more language to download alongside the bundled English translation. You can change this later.'**
  String get obAddlTranslationDesc;

  /// Onboarding translation picker button.
  ///
  /// In en, this message translates to:
  /// **'Select translation… ({label})'**
  String obSelectTranslation(Object label);

  /// Generic Back nav button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// Generic Next nav button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// Generic 'None' option.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get commonNone;

  /// Onboarding juz picker trigger, none selected.
  ///
  /// In en, this message translates to:
  /// **'Select juz (para)…'**
  String get obSelectJuz;

  /// Onboarding juz picker trigger, some selected.
  ///
  /// In en, this message translates to:
  /// **'Selected juz ({count}/30) — tap to edit'**
  String obSelectedJuz(Object count);

  /// Onboarding juz picker dialog title.
  ///
  /// In en, this message translates to:
  /// **'Select juz (para)'**
  String get obSelectJuzTitle;

  /// Juz number label.
  ///
  /// In en, this message translates to:
  /// **'Juz {n}'**
  String commonJuzN(Object n);

  /// Surah number label.
  ///
  /// In en, this message translates to:
  /// **'Surah {n}'**
  String commonSurahN(Object n);

  /// Select-all action.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get commonSelectAll;

  /// Clear-all action.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get commonClearAll;

  /// Picker done button with selected count.
  ///
  /// In en, this message translates to:
  /// **'Done ({count})'**
  String obDoneCount(Object count);

  /// Onboarding surah picker trigger, none selected.
  ///
  /// In en, this message translates to:
  /// **'Select surahs…'**
  String get obSelectSurahs;

  /// Onboarding surah picker trigger, some selected.
  ///
  /// In en, this message translates to:
  /// **'Selected surahs ({count}/114) — tap to edit'**
  String obSelectedSurahs(Object count);

  /// Onboarding surah picker dialog title.
  ///
  /// In en, this message translates to:
  /// **'Select surahs'**
  String get obSelectSurahsTitle;

  /// Onboarding surah picker search.
  ///
  /// In en, this message translates to:
  /// **'Search surah name or number…'**
  String get obSearchSurah;

  /// Onboarding surah picker load error.
  ///
  /// In en, this message translates to:
  /// **'Error loading surahs: {error}'**
  String obErrorSurahs(Object error);

  /// Onboarding translation picker dialog title.
  ///
  /// In en, this message translates to:
  /// **'Select translation'**
  String get obSelectTranslationTitle;

  /// Onboarding hadith-collections picker label.
  ///
  /// In en, this message translates to:
  /// **'Hadith collections (optional)'**
  String get obHadithCollections;

  /// Onboarding hadith-collections description.
  ///
  /// In en, this message translates to:
  /// **'The 40 Hadith of an-Nawawi is always included. Download any of these larger collections now, or later from the Hadith tab.'**
  String get obHadithCollectionsDesc;

  /// Onboarding hadith picker trigger.
  ///
  /// In en, this message translates to:
  /// **'Select Hadith collections… ({count})'**
  String obSelectHadith(Object count);

  /// Onboarding hadith picker dialog title.
  ///
  /// In en, this message translates to:
  /// **'Select hadith collections'**
  String get obSelectHadithTitle;

  /// Surah browser search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search surah name or number'**
  String get quranSearchHint;

  /// Surah metadata: ayah count.
  ///
  /// In en, this message translates to:
  /// **'{count} ayahs'**
  String quranAyahsCount(Object count);

  /// Surah revelation type.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get quranMeccan;

  /// Surah revelation type.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get quranMedinan;

  /// About screen intro.
  ///
  /// In en, this message translates to:
  /// **'Wird is an offline-first, ad-free companion for memorising the Quran, the 40 Hadith of an-Nawawi, and daily duas — at your own pace, with no account required.'**
  String get aboutIntro;

  /// About screen section header.
  ///
  /// In en, this message translates to:
  /// **'Our foundation'**
  String get aboutFoundation;

  /// About screen methodology statement.
  ///
  /// In en, this message translates to:
  /// **'Wird presents content in line with the understanding of Ahlus Sunnah wal Jama\'ah, upon the manhaj (methodology) of the Salaf — free of sectarian bias, drawing only from authentic, attributed sources.'**
  String get aboutFoundationBody;

  /// About screen section header.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get aboutLicense;

  /// About screen license text.
  ///
  /// In en, this message translates to:
  /// **'Wird is free and open-source software, licensed under the GNU General Public License v3 (GPL-3.0).'**
  String get aboutLicenseBody;

  /// About screen link to data sources.
  ///
  /// In en, this message translates to:
  /// **'Data sources & full licenses'**
  String get aboutDataSourcesLink;

  /// About screen credits expander.
  ///
  /// In en, this message translates to:
  /// **'Credits & acknowledgements'**
  String get aboutCredits;

  /// Global search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search surahs and duas'**
  String get searchHint;

  /// Global search empty prompt.
  ///
  /// In en, this message translates to:
  /// **'Type to search ayahs, hadith and duas'**
  String get searchTypePrompt;

  /// Global search results header.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get searchSurahs;

  /// City picker search placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search for a city'**
  String get citySearchHint;

  /// City picker manual-coords option.
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates manually'**
  String get cityCoordManually;

  /// City picker manual-coords dialog title.
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates'**
  String get cityEnterCoords;

  /// City picker label field.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get cityLabelOptional;

  /// City picker latitude field.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get cityLatitude;

  /// City picker longitude field.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get cityLongitude;

  /// City picker default custom label.
  ///
  /// In en, this message translates to:
  /// **'Custom location'**
  String get cityCustomLocation;

  /// City picker confirm button.
  ///
  /// In en, this message translates to:
  /// **'Use these coordinates'**
  String get cityUseCoords;

  /// Location section detect error.
  ///
  /// In en, this message translates to:
  /// **'Could not detect your location.'**
  String get locationCouldNotDetect;

  /// Location section no-city note.
  ///
  /// In en, this message translates to:
  /// **'No city selected — using fixed 06:00/17:00 reminder times.'**
  String get locationNoCity;

  /// Celebration streak count.
  ///
  /// In en, this message translates to:
  /// **'{count}-day streak'**
  String celebrationStreak(Object count);

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Cash & savings'**
  String get zakahCatMonetary;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Cash, bank balances, and money owed to you'**
  String get zakahCatMonetaryBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Gold & silver'**
  String get zakahCatMetals;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'By weight, valued at your entered price'**
  String get zakahCatMetalsBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Business assets'**
  String get zakahCatBusiness;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Trade goods / inventory held for sale'**
  String get zakahCatBusinessBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Investments & shares'**
  String get zakahCatInvestments;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Trading or long-term holdings'**
  String get zakahCatInvestmentsBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Agriculture'**
  String get zakahCatAgriculture;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Crops & fruits (ushr, in kind)'**
  String get zakahCatAgricultureBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Livestock'**
  String get zakahCatLivestock;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Free-grazing camels, cattle, sheep/goats'**
  String get zakahCatLivestockBlurb;

  /// Zakah category.
  ///
  /// In en, this message translates to:
  /// **'Rikaz'**
  String get zakahCatRikaz;

  /// Zakah category blurb.
  ///
  /// In en, this message translates to:
  /// **'Buried treasure / windfall find (20%)'**
  String get zakahCatRikazBlurb;

  /// Zakah setup section header.
  ///
  /// In en, this message translates to:
  /// **'Setup'**
  String get zakahSetup;

  /// Zakah currency label.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get zakahCurrency;

  /// Zakah nisab basis label.
  ///
  /// In en, this message translates to:
  /// **'Nisab basis'**
  String get zakahNisabBasis;

  /// Zakah nisab basis: silver.
  ///
  /// In en, this message translates to:
  /// **'Silver (595g)'**
  String get zakahSilverBasis;

  /// Zakah nisab basis: gold.
  ///
  /// In en, this message translates to:
  /// **'Gold (85g)'**
  String get zakahGoldBasis;

  /// Zakah gold price field.
  ///
  /// In en, this message translates to:
  /// **'Gold price / gram'**
  String get zakahGoldPrice;

  /// Zakah silver price field.
  ///
  /// In en, this message translates to:
  /// **'Silver price / gram'**
  String get zakahSilverPrice;

  /// Zakah category-toggle section header.
  ///
  /// In en, this message translates to:
  /// **'Which apply to you?'**
  String get zakahWhichApply;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Receivables (money owed to you)'**
  String get zakahReceivables;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Debts due now (deducted)'**
  String get zakahDebtsDue;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Gold owned (grams)'**
  String get zakahGoldGrams;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Silver owned (grams)'**
  String get zakahSilverGrams;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Trade goods value'**
  String get zakahTradeGoods;

  /// Zakah field.
  ///
  /// In en, this message translates to:
  /// **'Zakatable investment value'**
  String get zakahInvestmentValue;

  /// Zakah agriculture option.
  ///
  /// In en, this message translates to:
  /// **'Rain-fed (10%)'**
  String get zakahRainFed;

  /// Zakah agriculture option.
  ///
  /// In en, this message translates to:
  /// **'Irrigated (5%)'**
  String get zakahIrrigated;

  /// Zakah agriculture field.
  ///
  /// In en, this message translates to:
  /// **'Harvest weight (kg)'**
  String get zakahHarvestWeight;

  /// Zakah livestock field.
  ///
  /// In en, this message translates to:
  /// **'Number of animals'**
  String get zakahNumberAnimals;

  /// Zakah rikaz field.
  ///
  /// In en, this message translates to:
  /// **'Value of the find'**
  String get zakahFindValue;

  /// Zakah livestock type.
  ///
  /// In en, this message translates to:
  /// **'Camels'**
  String get zakahCamels;

  /// Zakah livestock type.
  ///
  /// In en, this message translates to:
  /// **'Cattle'**
  String get zakahCattle;

  /// Zakah livestock type.
  ///
  /// In en, this message translates to:
  /// **'Sheep/goats'**
  String get zakahSheepGoats;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Zakatable wealth'**
  String get zakahZakatableWealth;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Nisab threshold'**
  String get zakahNisabThreshold;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Monetary Zakah (2.5%)'**
  String get zakahMonetaryDue;

  /// Zakah summary: below nisab.
  ///
  /// In en, this message translates to:
  /// **'Below nisab — nothing due'**
  String get zakahBelowNisabNothing;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Agriculture — below nisab'**
  String get zakahAgricultureBelowNisab;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Livestock'**
  String get zakahLivestock;

  /// Zakah summary: below nisab (short).
  ///
  /// In en, this message translates to:
  /// **'Below nisab'**
  String get zakahBelowNisab;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Livestock due'**
  String get zakahLivestockDue;

  /// Zakah summary row.
  ///
  /// In en, this message translates to:
  /// **'Rikaz (20%)'**
  String get zakahRikazDue;

  /// Zakah summary section header.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get zakahSummary;

  /// Zakah summary empty state.
  ///
  /// In en, this message translates to:
  /// **'Select the categories above and enter your values.'**
  String get zakahSelectCategories;

  /// Prayer name.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get prayerFajr;

  /// Prayer name.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get prayerDhuhr;

  /// Prayer name.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get prayerAsr;

  /// Prayer name.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get prayerMaghrib;

  /// Prayer name.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get prayerIsha;

  /// Adhan preview error.
  ///
  /// In en, this message translates to:
  /// **'Could not play preview: {error}'**
  String settingsPreviewError(Object error);

  /// Backup export error.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String settingsExportError(Object error);

  /// Reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'{label} progress reset.'**
  String settingsResetDone(Object label);

  /// Reset error.
  ///
  /// In en, this message translates to:
  /// **'Reset failed: {error}'**
  String settingsResetError(Object error);

  /// Theme mode: follow system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Theme mode: light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Theme mode: dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Theme mode: AMOLED black.
  ///
  /// In en, this message translates to:
  /// **'AMOLED'**
  String get themeAmoled;

  /// Shown under the Finish button while the plan is being generated.
  ///
  /// In en, this message translates to:
  /// **'Preparing your plan…'**
  String get obPreparingPlan;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Daily routine'**
  String get duaGroupDailyRoutine;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Prayer & the mosque'**
  String get duaGroupPrayer;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Morning, evening & sleep'**
  String get duaGroupMorningEveningSleep;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Distress & protection'**
  String get duaGroupDistressProtection;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Food, family & social life'**
  String get duaGroupFoodSocialFamily;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Illness & bereavement'**
  String get duaGroupIllnessDeath;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Travel, Hajj & Umrah'**
  String get duaGroupTravelHajj;

  /// Dua circumstance-group title.
  ///
  /// In en, this message translates to:
  /// **'Remembrance & nature'**
  String get duaGroupRemembranceNature;

  /// Count of occasions inside a dua group.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 occasion} other{{count} occasions}}'**
  String duasOccasionCount(int count);

  /// Count of duas inside a category.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 dua} other{{count} duas}}'**
  String duasDuaCount(int count);

  /// Nawawi collection label (gold) in the hadith detail app-bar.
  ///
  /// In en, this message translates to:
  /// **'Nawawi'**
  String get hadithCollectionNawawi;

  /// Hadith detail app-bar, the numbered part.
  ///
  /// In en, this message translates to:
  /// **'Hadith {number}'**
  String hadithNumbered(int number);

  /// Authenticity note for Bukhari/Muslim.
  ///
  /// In en, this message translates to:
  /// **'One of the two most authentic books after the Quran. Its hadith are accepted as authentic (ṣaḥīḥ).'**
  String get hadithNoteSahihayn;

  /// Authenticity note for Malik's Muwatta.
  ///
  /// In en, this message translates to:
  /// **'The Muwaṭṭaʾ of Imām Mālik — one of the earliest collections. Grades shown are from the noted verifier.'**
  String get hadithNoteMuwatta;

  /// Authenticity note for the Sunan collections.
  ///
  /// In en, this message translates to:
  /// **'A Sunan collection containing hadith of varying authenticity. Each hadith shows its grade — verify weak (ḍaʿīf) narrations before relying on them.'**
  String get hadithNoteSunan;

  /// Fallback authenticity note.
  ///
  /// In en, this message translates to:
  /// **'Each hadith shows its authenticity grade where the source provides one.'**
  String get hadithNoteGeneric;

  /// Duration in minutes (time chip).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String durationMin(int count);

  /// Duration in whole hours (time chip).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hr} other{{count} hr}}'**
  String durationHr(int count);

  /// Duration hours + minutes (time chip).
  ///
  /// In en, this message translates to:
  /// **'{hours} hr {minutes} min'**
  String durationHrMin(int hours, int minutes);

  /// Pace estimate, very short.
  ///
  /// In en, this message translates to:
  /// **'less than a day'**
  String get durationLessThanDay;

  /// Pace estimate in days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String durationDaysValue(int count);

  /// Pace estimate in weeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String durationWeeksValue(int count);

  /// Pace estimate in months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{about a month} other{about {count} months}}'**
  String durationAboutMonth(int count);

  /// Number of years for a pace estimate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String durationYearsValue(int count);

  /// Number of months for a pace estimate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String durationMonthsValue(int count);

  /// Pace estimate, single unit (value is a localized duration).
  ///
  /// In en, this message translates to:
  /// **'about {value}'**
  String durationAbout(String value);

  /// Pace estimate, two units (both localized durations).
  ///
  /// In en, this message translates to:
  /// **'about {first}, {second}'**
  String durationAboutTwo(String first, String second);

  /// First-run tour, step 1 title.
  ///
  /// In en, this message translates to:
  /// **'Four tabs on the bar'**
  String get tourStep1Title;

  /// First-run tour, step 1 body.
  ///
  /// In en, this message translates to:
  /// **'Today, Read, Explore, and More sit on the bar below.'**
  String get tourStep1Body;

  /// First-run tour, step 2 title.
  ///
  /// In en, this message translates to:
  /// **'Keep listening anywhere'**
  String get tourStep2Title;

  /// First-run tour, step 2 body.
  ///
  /// In en, this message translates to:
  /// **'When you play Quran audio, a mini-player docks above the tabs so you can keep listening while you browse Duas, Explore, or anywhere else.'**
  String get tourStep2Body;

  /// First-run tip title explaining the Read and Explore tabs.
  ///
  /// In en, this message translates to:
  /// **'Where things are'**
  String get tourStep3Title;

  /// First-run tip body explaining the Read and Explore tabs.
  ///
  /// In en, this message translates to:
  /// **'Quran, Hadith and Duas are in the Read tab. Qibla, Zakah, Tasbih and the Knowledge Library are in Explore.'**
  String get tourStep3Body;

  /// Bold lead-in before hadith citations.
  ///
  /// In en, this message translates to:
  /// **'Reference: '**
  String get referenceLabel;

  /// Zakah calculator, manual metal-price input label. {code} is the currency code.
  ///
  /// In en, this message translates to:
  /// **'Metal price per gram ({code}), entered manually'**
  String zakahMetalPriceLabel(String code);

  /// Zakah calculator intro/disclaimer banner.
  ///
  /// In en, this message translates to:
  /// **'Zakah is due on wealth held for one lunar year (hawl) that reaches the nisab threshold. Amounts here are estimates to help you plan — consult a trustworthy scholar for your specific situation.'**
  String get zakahGeneralNote;

  /// Memorization exercise prompt.
  ///
  /// In en, this message translates to:
  /// **'Tap the next word'**
  String get sessionTapNextWord;

  /// Memorization exercise prompt.
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank'**
  String get sessionFillBlank;

  /// Memorization exercise prompt.
  ///
  /// In en, this message translates to:
  /// **'Recall the ayah from these first letters'**
  String get sessionRecallFirstLetters;

  /// Memorization exercise action.
  ///
  /// In en, this message translates to:
  /// **'Show full text'**
  String get sessionShowFullText;

  /// Memorization exercise prompt.
  ///
  /// In en, this message translates to:
  /// **'Drag the ayahs into the correct order'**
  String get sessionDragOrder;

  /// Memorization exercise, wrong answer.
  ///
  /// In en, this message translates to:
  /// **'Not quite — try again'**
  String get sessionNotQuite;

  /// Memorization exercise action, verify ordering.
  ///
  /// In en, this message translates to:
  /// **'Check order'**
  String get sessionCheckOrder;

  /// Memorization new-material step progress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String sessionStepOf(int current, int total);

  /// Review flow, reveal the answer.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get sessionReveal;

  /// Review flow instruction.
  ///
  /// In en, this message translates to:
  /// **'Recall it from memory, then reveal to check.'**
  String get sessionRecallThenReveal;

  /// SM-2 review grade (hardest).
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get gradeAgain;

  /// SM-2 review grade.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get gradeHard;

  /// SM-2 review grade.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get gradeGood;

  /// SM-2 review grade (easiest).
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get gradeEasy;

  /// Snackbar when achievements unlock after a session.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked: {names}'**
  String sessionAchievementUnlocked(String names);

  /// Generic load-error state.
  ///
  /// In en, this message translates to:
  /// **'Failed to load: {error}'**
  String commonFailedToLoad(String error);

  /// Settings row to check for an app update.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateCheck;

  /// Progress while checking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get updateChecking;

  /// Update dialog/banner title.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailableTitle;

  /// Update banner text.
  ///
  /// In en, this message translates to:
  /// **'Wird {version} is available'**
  String updateAvailableBanner(String version);

  /// Confirm update action.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// Dismiss update prompt.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// Shown when no update is available.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version'**
  String get updateUpToDate;

  /// Progress while downloading the APK.
  ///
  /// In en, this message translates to:
  /// **'Downloading update…'**
  String get updateDownloading;

  /// App-bar action/tooltip on a surah to mark the whole surah as already memorized.
  ///
  /// In en, this message translates to:
  /// **'Mark as memorised'**
  String get quranMarkMemorized;

  /// Confirmation dialog body when marking a surah as already memorized.
  ///
  /// In en, this message translates to:
  /// **'Mark this entire surah as already memorised? It will be scheduled for long-term revision instead of shown as new.'**
  String get quranMarkMemorizedBody;

  /// Confirm button that marks the surah memorized.
  ///
  /// In en, this message translates to:
  /// **'Mark memorised'**
  String get quranMarkMemorizedConfirm;

  /// Snackbar shown after marking a surah memorized.
  ///
  /// In en, this message translates to:
  /// **'Added to long-term revision'**
  String get quranMarkedForRevision;

  /// Toggle in plan editing to add/remove the Hadith track.
  ///
  /// In en, this message translates to:
  /// **'Include Hadith'**
  String get planIncludeHadith;

  /// Toggle in plan editing to add/remove the Duas & Adhkar track.
  ///
  /// In en, this message translates to:
  /// **'Include Duas & Adhkar'**
  String get planIncludeDuas;

  /// Toggle: enter the five prayer times by hand instead of computing them from a location.
  ///
  /// In en, this message translates to:
  /// **'Set prayer times manually'**
  String get settingsUseManualTimes;

  /// SnackBar shown while the adhan preview is playing, with a Stop action.
  ///
  /// In en, this message translates to:
  /// **'Playing adhan…'**
  String get settingsPlayingAdhan;

  /// Title on the full-screen adhan player when the prayer name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Time to pray'**
  String get adhanCallTitle;

  /// Title on the adhan player naming the prayer, e.g. "Time for Fajr".
  ///
  /// In en, this message translates to:
  /// **'Time for {salah}'**
  String adhanCallFor(String salah);

  /// Hint on the adhan player telling the user tapping stops the adhan.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to silence'**
  String get adhanTapToSilence;

  /// App-bar action opening a picker to mark whole juz as already memorized.
  ///
  /// In en, this message translates to:
  /// **'Mark a juz as memorised'**
  String get quranMarkJuzMemorized;

  /// Shown when a search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get searchNoResults;

  /// Hint in the global search box.
  ///
  /// In en, this message translates to:
  /// **'Search ayahs, hadith, duas…'**
  String get searchHintAll;

  /// Filter chip / section label for the 99 Names of Allah in search.
  ///
  /// In en, this message translates to:
  /// **'99 Names'**
  String get searchNames;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'{salah} — time to pray'**
  String notifAdhanTitle(String salah);

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'It is time for {salah}.'**
  String notifAdhanBody(String salah);

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'Today\'s memorisation'**
  String get notifDailyTitle;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'Keep your streak going — open Wird for today\'s portion.'**
  String get notifDailyBody;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'A few minutes of remembrance to start the day.'**
  String get notifMorningBody;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'A few minutes of remembrance before the day ends.'**
  String get notifEveningBody;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'Streak at risk'**
  String get notifStreakTitle;

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'2 hours left to keep your {days}-day streak.'**
  String notifStreakBody(int days);

  /// Notification text (scheduled in the background).
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget today\'s portion.'**
  String get notifStreakBodyNone;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get tasbihCustom;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get tasbihRecent;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get tasbihNoSessions;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Custom dhikr & target'**
  String get tasbihCustomTitle;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Dhikr (e.g. Salawat, SubhanAllah)'**
  String get tasbihCustomName;

  /// Tasbih screen.
  ///
  /// In en, this message translates to:
  /// **'Target count'**
  String get tasbihCustomTarget;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'No internet connection available for audio.'**
  String get audioErrorOffline;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Unable to play audio. Please check your connection or try another reciter.'**
  String get audioErrorGeneric;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'This page doesn\'t exist'**
  String get notFoundTitle;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'The link may be old or mistyped.'**
  String get notFoundBody;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Go home'**
  String get notFoundHome;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Monthly backup saved to this device'**
  String get backupMonthlySaved;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} surahs downloaded'**
  String downloadsCount(int done, int total);

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Estimated size: {size}'**
  String downloadsSize(String size);

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get progressJuz;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'Download ~{mb} MB?'**
  String storageTitle(String mb);

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'This browser tab keeps downloads in its own storage, which the browser can clear when space runs low.'**
  String get storageBodyUnknown;

  /// UI text.
  ///
  /// In en, this message translates to:
  /// **'This browser tab already uses {used} MB of its {quota} MB storage. Browsers can clear this storage when space runs low — continue?'**
  String storageBody(String used, String quota);

  /// Screen-reader label.
  ///
  /// In en, this message translates to:
  /// **'Hidden word. Tap to reveal.'**
  String get a11yHiddenWord;

  /// Screen-reader label.
  ///
  /// In en, this message translates to:
  /// **'Tap to count'**
  String get a11yTasbihCounter;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Sahih al-Bukhari'**
  String get hadithNameBukhari;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Sahih Muslim'**
  String get hadithNameMuslim;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Sunan Abu Dawud'**
  String get hadithNameAbudawud;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Jami at-Tirmidhi'**
  String get hadithNameTirmidhi;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Sunan an-Nasai'**
  String get hadithNameNasai;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Sunan Ibn Majah'**
  String get hadithNameIbnmajah;

  /// Collection name.
  ///
  /// In en, this message translates to:
  /// **'Muwatta Malik'**
  String get hadithNameMalik;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'The most authentic book after the Quran, compiled by Imam Muhammad al-Bukhari.'**
  String get hadithDescBukhari;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'The second most authentic Hadith collection, compiled by Imam Muslim ibn al-Hajjaj.'**
  String get hadithDescMuslim;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'Focuses mainly on hadith about rulings (fiqh), compiled by Abu Dawud as-Sijistani.'**
  String get hadithDescAbudawud;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'Known for stating the grade of each hadith (sahih, hasan, da\'if), compiled by Imam at-Tirmidhi.'**
  String get hadithDescTirmidhi;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'Known for strict conditions on authenticity, compiled by Imam an-Nasa\'i.'**
  String get hadithDescNasai;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'The sixth of the six major books, compiled by Ibn Majah al-Qazwini.'**
  String get hadithDescIbnmajah;

  /// Collection description.
  ///
  /// In en, this message translates to:
  /// **'One of the earliest collections of hadith and rulings, by Imam Malik ibn Anas.'**
  String get hadithDescMalik;

  /// Hadith grade badge.
  ///
  /// In en, this message translates to:
  /// **'Sahih'**
  String get gradeSahih;

  /// Hadith grade badge.
  ///
  /// In en, this message translates to:
  /// **'Hasan'**
  String get gradeHasan;

  /// Hadith grade badge (weak).
  ///
  /// In en, this message translates to:
  /// **'Da\'if'**
  String get gradeDaif;

  /// Hadith grade badge (fabricated).
  ///
  /// In en, this message translates to:
  /// **'Mawdu\''**
  String get gradeMawdu;

  /// Hadith grade badge when the source gives no grade.
  ///
  /// In en, this message translates to:
  /// **'Ungraded'**
  String get gradeUngraded;

  /// Caution under a weak hadith.
  ///
  /// In en, this message translates to:
  /// **'Weak narration — do not rely on it for rulings or creed.'**
  String get gradeCautionDaif;

  /// Caution under a fabricated hadith.
  ///
  /// In en, this message translates to:
  /// **'Reported as fabricated — not to be attributed to the Prophet ﷺ.'**
  String get gradeCautionMawdu;

  /// Caution under a hadith with no grade.
  ///
  /// In en, this message translates to:
  /// **'No grade given in the source — check before acting on it.'**
  String get gradeCautionUngraded;

  /// Chapter for hadith the source leaves outside any book.
  ///
  /// In en, this message translates to:
  /// **'Other narrations'**
  String get hadithOtherNarrations;

  /// Narrator line.
  ///
  /// In en, this message translates to:
  /// **'Narrated by {name}'**
  String hadithNarratedBy(String name);

  /// Heading over the hadith explanation.
  ///
  /// In en, this message translates to:
  /// **'Understand'**
  String get hadithUnderstand;

  /// Bookmark button tooltip.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get commonBookmark;

  /// Button to re-download a collection with the app language's translation.
  ///
  /// In en, this message translates to:
  /// **'Get the {language} text'**
  String hadithGetLanguageText(String language);

  /// Note when no translation exists in the app language.
  ///
  /// In en, this message translates to:
  /// **'Hadith translations are in English for now — there is no vetted translation in this language yet.'**
  String get hadithEnglishOnlyNote;

  /// Snackbar when a hadith collection download fails.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get hadithDownloadFailed;

  /// Share sheet button: share the card as a picture.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get shareAsImage;

  /// Share sheet button: share as plain text.
  ///
  /// In en, this message translates to:
  /// **'Share text'**
  String get shareAsText;

  /// Hijri month 1.
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get hijriMonth1;

  /// Hijri month 2.
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get hijriMonth2;

  /// Hijri month 3.
  ///
  /// In en, this message translates to:
  /// **'Rabi al-Awwal'**
  String get hijriMonth3;

  /// Hijri month 4.
  ///
  /// In en, this message translates to:
  /// **'Rabi al-Akhir'**
  String get hijriMonth4;

  /// Hijri month 5.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Ula'**
  String get hijriMonth5;

  /// Hijri month 6.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Akhirah'**
  String get hijriMonth6;

  /// Hijri month 7.
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get hijriMonth7;

  /// Hijri month 8.
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get hijriMonth8;

  /// Hijri month 9.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get hijriMonth9;

  /// Hijri month 10.
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get hijriMonth10;

  /// Hijri month 11.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qadah'**
  String get hijriMonth11;

  /// Hijri month 12.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get hijriMonth12;

  /// Hijri date line on Today.
  ///
  /// In en, this message translates to:
  /// **'{day} {month} {year} AH'**
  String hijriDate(String day, String month, String year);

  /// Settings switch.
  ///
  /// In en, this message translates to:
  /// **'Show the Hijri date'**
  String get settingsHijriDate;

  /// Settings row to shift the Hijri date to match local moon sighting.
  ///
  /// In en, this message translates to:
  /// **'Hijri date adjustment: {days} days'**
  String settingsHijriAdjust(String days);

  /// Settings switch, off by default.
  ///
  /// In en, this message translates to:
  /// **'Send anonymous crash reports'**
  String get settingsCrashReports;

  /// Settings switch subtitle.
  ///
  /// In en, this message translates to:
  /// **'Only the error and the app version — nothing about you or what you read. Off unless you turn it on.'**
  String get settingsCrashReportsDesc;

  /// Title of the whole-Quran reading plan.
  ///
  /// In en, this message translates to:
  /// **'Khatmah plan'**
  String get khatmahTitle;

  /// Khatmah card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Read the whole Quran by a date you choose, a portion a day.'**
  String get khatmahDesc;

  /// Plan length chip.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String khatmahDays(int days);

  /// Plan end date.
  ///
  /// In en, this message translates to:
  /// **'Finish by {date}'**
  String khatmahFinishBy(String date);

  /// Button to choose an end date.
  ///
  /// In en, this message translates to:
  /// **'Pick a finish date'**
  String get khatmahPickDate;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Start plan'**
  String get khatmahStart;

  /// Progress line.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {days}'**
  String khatmahDayOf(int day, int days);

  /// Today's reading range, e.g. 2:142 to 2:252.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String khatmahRange(String from, String to);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Share plan link'**
  String get khatmahShare;

  /// Text sent with the plan link.
  ///
  /// In en, this message translates to:
  /// **'Join me in reading the whole Quran in {days} days, starting {date}:'**
  String khatmahShareText(int days, String date);

  /// Dialog title when opening a shared plan link.
  ///
  /// In en, this message translates to:
  /// **'Join this plan?'**
  String get khatmahJoinTitle;

  /// Dialog body.
  ///
  /// In en, this message translates to:
  /// **'The whole Quran in {days} days, starting {date}.'**
  String khatmahJoinBody(int days, String date);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get khatmahJoin;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Stop plan'**
  String get khatmahStop;

  /// Button to tick off a day.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get khatmahMarkDone;

  /// Plan not started yet.
  ///
  /// In en, this message translates to:
  /// **'Starts on {date}'**
  String khatmahStartsOn(String date);

  /// Plan ended.
  ///
  /// In en, this message translates to:
  /// **'Plan complete — may Allah accept it from you.'**
  String get khatmahFinished;

  /// Day label in the plan list.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String khatmahDayN(int day);

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Aqeedah (Creed)'**
  String get libDiscAqeedah;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get libDiscTafsir;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get libDiscHadith;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Fiqh (Jurisprudence)'**
  String get libDiscFiqh;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Seerah (Biography)'**
  String get libDiscSeerah;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Manners & Ethics'**
  String get libDiscAdab;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Da\'wah'**
  String get libDiscDawah;

  /// Library topic.
  ///
  /// In en, this message translates to:
  /// **'Arabic Language'**
  String get libDiscArabic;

  /// Under an expanded hadith: which scholar's grade the badge shows. name = scholar's name.
  ///
  /// In en, this message translates to:
  /// **'Graded by {name}'**
  String hadithGradedBy(Object name);

  /// Under an expanded hadith: other scholars whose grade differs, e.g. 'Zubair Ali Zai: Hasan'.
  ///
  /// In en, this message translates to:
  /// **'Other scholars: {list}'**
  String hadithOtherGrades(Object list);

  /// Title of the bookmarks list screen and its More-tab card.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarksTitle;

  /// More-tab card description for bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Ayahs and hadith you saved'**
  String get bookmarksDesc;

  /// Shown when the bookmarks list is empty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet. Tap the bookmark icon on an ayah or hadith to save it here.'**
  String get bookmarksEmpty;

  /// Bottom tab and hub title holding Quran, Hadith and Duas.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get navRead;

  /// Read hub row under the Quran title.
  ///
  /// In en, this message translates to:
  /// **'114 surahs, reader and recitation'**
  String get readHubQuranDesc;

  /// Read hub row under the Hadith title.
  ///
  /// In en, this message translates to:
  /// **'Nawawi 40 and seven collections'**
  String get readHubHadithDesc;

  /// Read hub row under the Duas title.
  ///
  /// In en, this message translates to:
  /// **'Hisn al-Muslim, morning and evening adhkar'**
  String get readHubDuasDesc;

  /// Session header: first stage (listen, meaning, read in full).
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get sessionStageLearn;

  /// Session header: second stage (hints, hidden, chain recall).
  ///
  /// In en, this message translates to:
  /// **'Recall'**
  String get sessionStageRecall;

  /// Session header: last stage (self-test and grade).
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get sessionStageTest;

  /// Small note above the two self-grade buttons explaining what they do.
  ///
  /// In en, this message translates to:
  /// **'Needs work brings it back sooner. Got it spaces it out.'**
  String get flowGradeHint;

  /// Small tagline under the Wird logo on the first setup screen. Keep short, uppercase where the script has case.
  ///
  /// In en, this message translates to:
  /// **'LEARN · MEMORISE · GROW'**
  String get brandTagline;

  /// Intro line on the Data sources screen.
  ///
  /// In en, this message translates to:
  /// **'Wird only shows Quran, hadith and dua text from these sources, unchanged. Tap a source to open its site.'**
  String get dataSourcesIntro;

  /// Data sources heading for Quran audio.
  ///
  /// In en, this message translates to:
  /// **'Recitation audio'**
  String get dataSourcesRecitation;

  /// Data sources heading for fonts and the adhan tone.
  ///
  /// In en, this message translates to:
  /// **'Fonts and sounds'**
  String get dataSourcesFonts;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Evergreen & Ivory'**
  String get paletteEvergreen;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Classic Emerald & Gold'**
  String get paletteClassic;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Deep Forest & Brass'**
  String get paletteForest;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Jade & Champagne'**
  String get paletteJade;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Midnight Emerald'**
  String get paletteMidnightEmerald;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Sage & Paper'**
  String get paletteSage;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Ocean Teal'**
  String get paletteTeal;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Royal Sapphire & Gold'**
  String get paletteSapphire;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Desert Sand'**
  String get paletteSand;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Ottoman Ruby & Rose Gold'**
  String get paletteRuby;

  /// Colour theme name in Settings.
  ///
  /// In en, this message translates to:
  /// **'Dusk Plum'**
  String get palettePlum;

  /// Reader options: slider for space between Arabic lines.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get readerLineSpacing;

  /// Data sources section: bundled and downloaded content with editions.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get dataSourcesYourContent;

  /// Data sources: app version row.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get dataSourcesAppVersion;

  /// Note under the on-device content list.
  ///
  /// In en, this message translates to:
  /// **'Each edition is shown exactly as published. Hadith grades come from the scholars named in the source.'**
  String get dataSourcesNoChange;

  /// Button that takes back the last count on a dhikr counter.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Screen-reader label for the adhkar tap counter.
  ///
  /// In en, this message translates to:
  /// **'Counted {count} of {total}. Tap to count.'**
  String adhkarCounterLabel(Object count, Object total);

  /// Button label (screen reader): pause audio or a download.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get commonPause;

  /// Button label (screen reader): play audio or resume a download.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get commonPlay;

  /// Button label (screen reader): previous ayah.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get commonPrevious;

  /// Achievement: first ayah-group memorised.
  ///
  /// In en, this message translates to:
  /// **'First Steps'**
  String get achFirstAyah;

  /// Achievement: one surah fully memorised.
  ///
  /// In en, this message translates to:
  /// **'A Complete Surah'**
  String get achFirstSurah;

  /// Achievement: a juz fully memorised.
  ///
  /// In en, this message translates to:
  /// **'Juz {n} Complete'**
  String achJuz(Object n);

  /// Achievement: n of the Nawawi 40 memorised.
  ///
  /// In en, this message translates to:
  /// **'{n} Hadith'**
  String achHadith(Object n);

  /// Achievement: n duas memorised.
  ///
  /// In en, this message translates to:
  /// **'{n} Duas'**
  String achDuas(Object n);

  /// Achievement: n-day streak.
  ///
  /// In en, this message translates to:
  /// **'{n}-Day Streak'**
  String achStreak(Object n);

  /// Achievement: session before Fajr.
  ///
  /// In en, this message translates to:
  /// **'Early Bird'**
  String get achEarlyBird;

  /// Achievement: session late at night.
  ///
  /// In en, this message translates to:
  /// **'Night Owl'**
  String get achNightOwl;

  /// Achievement: morning adhkar 7 days in a row.
  ///
  /// In en, this message translates to:
  /// **'Adhkar Consistency'**
  String get achAdhkar7;

  /// Achievement: everything in the plan memorised.
  ///
  /// In en, this message translates to:
  /// **'Plan Complete'**
  String get achPlanComplete;

  /// Hadith reader: the source has no Arabic for this narration.
  ///
  /// In en, this message translates to:
  /// **'The Arabic text of this narration is not in the source.'**
  String get hadithArabicMissing;

  /// Hadith reader: the source has no translation for this narration.
  ///
  /// In en, this message translates to:
  /// **'No translation of this narration in the source.'**
  String get hadithTranslationMissing;

  /// Hadith reader: this narration lacks the app-language text, English shown.
  ///
  /// In en, this message translates to:
  /// **'Not in your language in the source — shown in English.'**
  String get hadithShownInEnglish;

  /// Book reader opened for a book that isn't on the device.
  ///
  /// In en, this message translates to:
  /// **'This book isn\'t downloaded. Download it from the library first, then open it here.'**
  String get bookNotDownloaded;

  /// EPUB reader: book has no chapters.
  ///
  /// In en, this message translates to:
  /// **'This book has no chapters.'**
  String get epubNoChapters;

  /// EPUB reader: table of contents button.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get epubContents;

  /// Edit plan: save failed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the plan: {error}'**
  String planSaveError(Object error);

  /// Snackbar after choosing a city or using GPS.
  ///
  /// In en, this message translates to:
  /// **'Location set to {name}.'**
  String locationSetTo(Object name);

  /// Sahih Muslim card: the commonly cited (Fuad Abd al-Baqi) number from the source.
  ///
  /// In en, this message translates to:
  /// **'Cited as {n}'**
  String hadithCitedAs(Object n);

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Memorise your first ayah group.'**
  String get achDescFirstAyah;

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Fully memorise one surah.'**
  String get achDescFirstSurah;

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Fully memorise juz {n}.'**
  String achDescJuz(Object n);

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Memorise {n} of the 40 Hadith of an-Nawawi.'**
  String achDescHadith(Object n);

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Memorise {n} duas.'**
  String achDescDuas(Object n);

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Keep a {n}-day streak.'**
  String achDescStreak(Object n);

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Complete a session before Fajr.'**
  String get achDescEarlyBird;

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Complete a session late at night.'**
  String get achDescNightOwl;

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Complete morning adhkar for 7 days in a row.'**
  String get achDescAdhkar7;

  /// Achievement description.
  ///
  /// In en, this message translates to:
  /// **'Memorise everything in your plan.'**
  String get achDescPlanComplete;

  /// EPUB reader: chapter without a title.
  ///
  /// In en, this message translates to:
  /// **'Chapter {n}'**
  String epubChapterN(Object n);

  /// Today plan button after today's goal is met but more material is available.
  ///
  /// In en, this message translates to:
  /// **'Learn a bit more'**
  String get todayDoMore;

  /// Settings: prayer reminder uses the phone's normal notification sound.
  ///
  /// In en, this message translates to:
  /// **'Default sound'**
  String get toneDefaultSound;

  /// Settings: prayer reminder plays the adhan recording.
  ///
  /// In en, this message translates to:
  /// **'Adhan (call to prayer)'**
  String get toneAdhan;

  /// Qibla compass: shown when the phone points at the Qibla (within 3 degrees).
  ///
  /// In en, this message translates to:
  /// **'You are facing the Qibla'**
  String get qiblaAligned;

  /// Qibla compass: shown when the phone's magnetometer reports low accuracy.
  ///
  /// In en, this message translates to:
  /// **'Compass needs calibrating: move your phone in a figure 8 a few times, away from metal and magnets.'**
  String get qiblaCalibrate;

  /// Qibla compass: fallback when the phone has no fused orientation sensor.
  ///
  /// In en, this message translates to:
  /// **'Basic compass mode: keep your phone flat. The direction may be a few degrees off.'**
  String get qiblaBasicCompass;

  /// Review grade button: plain meaning of 'Again'.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t recall it'**
  String get gradeAgainHint;

  /// Review grade button: plain meaning of 'Hard'.
  ///
  /// In en, this message translates to:
  /// **'Recalled with effort'**
  String get gradeHardHint;

  /// Review grade button: plain meaning of 'Good'.
  ///
  /// In en, this message translates to:
  /// **'Recalled correctly'**
  String get gradeGoodHint;

  /// Review grade button: plain meaning of 'Easy'.
  ///
  /// In en, this message translates to:
  /// **'Effortless'**
  String get gradeEasyHint;

  /// Review grade button: this choice brings the passage back later today.
  ///
  /// In en, this message translates to:
  /// **'Again today'**
  String get gradeNextToday;

  /// Review grade button: when the passage comes back.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Next in 1 day} other{Next in {n} days}}'**
  String gradeNextDays(int n);

  /// Tasbih preset: the hadith reference for this wording and count. {ref} stays in English (book name and number).
  ///
  /// In en, this message translates to:
  /// **'Source: {ref}'**
  String tasbihSource(Object ref);

  /// Tasbih preset with a round number the user chooses for themselves; it is not a count from the Sunnah.
  ///
  /// In en, this message translates to:
  /// **'Personal target, not a narrated count'**
  String get tasbihPersonalTarget;

  /// Settings switch: small vibrations on taps, counts and completions.
  ///
  /// In en, this message translates to:
  /// **'Vibration feedback'**
  String get settingsHaptics;

  /// Settings switch: optional gentle sounds (tasbih tick, completion chime). Off by default.
  ///
  /// In en, this message translates to:
  /// **'Soft sounds'**
  String get settingsSounds;

  /// Settings: explains the soft sounds switch.
  ///
  /// In en, this message translates to:
  /// **'Tasbih tick and a short chime when you finish. Never plays over Quran recitation.'**
  String get settingsSoundsDesc;

  /// No description provided for @commonShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String commonShowAll(int count);

  /// No description provided for @commonShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get commonShowLess;

  /// No description provided for @commonJuzWord.
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get commonJuzWord;

  /// No description provided for @tasbihGenericDhikr.
  ///
  /// In en, this message translates to:
  /// **'Dhikr'**
  String get tasbihGenericDhikr;

  /// No description provided for @bookOpenTabFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the book. Your browser may have blocked the new tab.'**
  String get bookOpenTabFailed;

  /// No description provided for @nowPlayingSurahAyah.
  ///
  /// In en, this message translates to:
  /// **'Surah {surah} · Ayah {ayah}'**
  String nowPlayingSurahAyah(int surah, int ayah);

  /// No description provided for @shababTitle.
  ///
  /// In en, this message translates to:
  /// **'Shabab Us Sunnah'**
  String get shababTitle;

  /// No description provided for @shababSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lessons and series'**
  String get shababSubtitle;

  /// No description provided for @shababSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get shababSeries;

  /// No description provided for @shababLatest.
  ///
  /// In en, this message translates to:
  /// **'More lessons'**
  String get shababLatest;

  /// No description provided for @shababWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch on YouTube'**
  String get shababWatch;

  /// No description provided for @shababOpenChannel.
  ///
  /// In en, this message translates to:
  /// **'Open the channel'**
  String get shababOpenChannel;

  /// No description provided for @shababDraft.
  ///
  /// In en, this message translates to:
  /// **'Preview list. Being confirmed with Shabab Us Sunnah.'**
  String get shababDraft;

  /// No description provided for @shababLessonCount.
  ///
  /// In en, this message translates to:
  /// **'{count} lessons'**
  String shababLessonCount(int count);

  /// No description provided for @shababTopicPrayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get shababTopicPrayer;

  /// No description provided for @shababTopicAqeedah.
  ///
  /// In en, this message translates to:
  /// **'Aqeedah'**
  String get shababTopicAqeedah;

  /// No description provided for @shababTopicQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get shababTopicQuran;

  /// No description provided for @shababTopicHadith.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get shababTopicHadith;

  /// No description provided for @shababTopicCharacter.
  ///
  /// In en, this message translates to:
  /// **'Heart and character'**
  String get shababTopicCharacter;

  /// No description provided for @shababTopicRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan and Zakah'**
  String get shababTopicRamadan;

  /// No description provided for @shababTopicGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get shababTopicGeneral;

  /// No description provided for @recitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Check my recitation (beta)'**
  String get recitationTitle;

  /// No description provided for @recitationIntro.
  ///
  /// In en, this message translates to:
  /// **'Recite from memory. Wird listens on your phone and marks missed or extra words. It does not check tajweed, and the recording never leaves your phone.'**
  String get recitationIntro;

  /// No description provided for @recitationDownload.
  ///
  /// In en, this message translates to:
  /// **'Download the speech model (78 MB)'**
  String get recitationDownload;

  /// No description provided for @recitationStart.
  ///
  /// In en, this message translates to:
  /// **'Start reciting'**
  String get recitationStart;

  /// No description provided for @recitationStop.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get recitationStop;

  /// No description provided for @recitationListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get recitationListening;

  /// No description provided for @recitationWorking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get recitationWorking;

  /// No description provided for @recitationScore.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of words heard'**
  String recitationScore(int percent);

  /// No description provided for @recitationLegend.
  ///
  /// In en, this message translates to:
  /// **'Grey: missed. Red: not in the text.'**
  String get recitationLegend;

  /// No description provided for @recitationNoMic.
  ///
  /// In en, this message translates to:
  /// **'Wird needs the microphone for this.'**
  String get recitationNoMic;

  /// No description provided for @recitationFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check that. Please try again.'**
  String get recitationFailed;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// Update download stopped (network). The next try continues where it stopped.
  ///
  /// In en, this message translates to:
  /// **'The download stopped. Check your connection and try again; it will continue where it stopped.'**
  String get updateFailedNetwork;

  /// Update file failed its size/checksum check and was deleted.
  ///
  /// In en, this message translates to:
  /// **'The downloaded update was damaged and has been deleted. Please try again.'**
  String get updateFailedCorrupt;

  /// Update file is for another app, older, or signed with another key; refused.
  ///
  /// In en, this message translates to:
  /// **'This update file doesn\'t match the installed app, so it wasn\'t installed. Your data is safe.'**
  String get updateFailedIdentity;

  /// Small note under the mic status: audio is processed on the phone only.
  ///
  /// In en, this message translates to:
  /// **'Stays on this phone. Nothing is recorded or sent.'**
  String get recitationPrivacy;

  /// Mic is on, waiting for the learner to start reciting.
  ///
  /// In en, this message translates to:
  /// **'Listening… start when you\'re ready'**
  String get recitationWaiting;

  /// Learner paused; the app is waiting, not finishing yet.
  ///
  /// In en, this message translates to:
  /// **'Take your time — continue when ready'**
  String get recitationPausedHint;

  /// Button: pause listening.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get recitationPause;

  /// Button: resume listening.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get recitationResume;

  /// Button: finish now (optional; the app also stops by itself).
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get recitationFinish;

  /// Button: try the recitation again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get recitationRetry;

  /// Button: play the correct recitation audio.
  ///
  /// In en, this message translates to:
  /// **'Hear it recited'**
  String get recitationHearCorrect;

  /// Setting: how long a pause must be before the app decides the learner has finished.
  ///
  /// In en, this message translates to:
  /// **'Finish after a pause of'**
  String get recitationWaitLabel;

  /// Short duration label, e.g. '2.5 s'.
  ///
  /// In en, this message translates to:
  /// **'{s} s'**
  String recitationSeconds(String s);

  /// Result headline: words recited correctly out of the words that could be assessed.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} words recited as written'**
  String recitationResult(int correct, int total);

  /// Count of words the app could not judge reliably (shown, not counted as mistakes).
  ///
  /// In en, this message translates to:
  /// **'{n} could not be assessed reliably'**
  String recitationUncertain(int n);

  /// No speech was detected.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t hear any recitation. Check the microphone and try again.'**
  String get recitationNothingHeard;

  /// Legend: word was not heard (high confidence).
  ///
  /// In en, this message translates to:
  /// **'Not heard'**
  String get recitationKeyMissed;

  /// Legend: possible issue in this word (medium confidence).
  ///
  /// In en, this message translates to:
  /// **'Possible issue — listen and retry'**
  String get recitationKeyPossible;

  /// Legend: could not assess reliably (low confidence, not a mistake).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t assess'**
  String get recitationKeyUnsure;

  /// Legend: an extra or repeated word was heard.
  ///
  /// In en, this message translates to:
  /// **'Extra or repeated'**
  String get recitationKeyExtra;

  /// Respectful note: the app helps but is not a teacher.
  ///
  /// In en, this message translates to:
  /// **'This is a practice aid. Recite to a qualified teacher to check your tajweed.'**
  String get recitationTeacherNote;

  /// Title of the sheet listing the Tajweed rules highlighted in one ayah.
  ///
  /// In en, this message translates to:
  /// **'Tajweed in this ayah'**
  String get tajweedSheetTitle;

  /// Note: the rule explanations have not yet been checked by a qualified teacher.
  ///
  /// In en, this message translates to:
  /// **'Rule notes are awaiting review by a qualified teacher. The colours show the text\'s rules; they don\'t check your recitation.'**
  String get tajweedPendingReview;

  /// Hub section: videos the user started and didn't finish.
  ///
  /// In en, this message translates to:
  /// **'Continue watching'**
  String get shababContinueWatching;

  /// Hub section: videos the user bookmarked.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get shababSaved;

  /// Button: bookmark this video.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shababSave;

  /// Button: remove bookmark.
  ///
  /// In en, this message translates to:
  /// **'Saved ✓'**
  String get shababUnsave;

  /// Label for the user's own notes on a video.
  ///
  /// In en, this message translates to:
  /// **'My notes'**
  String get shababNotes;

  /// Hint in the notes field; the time button adds the current position.
  ///
  /// In en, this message translates to:
  /// **'Write a note. Tap the clock to add the current time.'**
  String get shababNoteHint;

  /// Tooltip: insert the current video time into the note.
  ///
  /// In en, this message translates to:
  /// **'Add current time'**
  String get shababAddTime;

  /// The video can't be played (removed, private, offline).
  ///
  /// In en, this message translates to:
  /// **'This video can\'t be played right now. Check your connection, or try again later.'**
  String get shababUnavailable;

  /// Video is not cleared for playback inside the app.
  ///
  /// In en, this message translates to:
  /// **'This video isn\'t available inside Wird. You can watch it on YouTube.'**
  String get shababRestricted;

  /// Search field hint in the Shabab hub.
  ///
  /// In en, this message translates to:
  /// **'Search lessons'**
  String get shababSearchHint;

  /// Button: next lesson in the series.
  ///
  /// In en, this message translates to:
  /// **'Next lesson'**
  String get shababNext;

  /// Plan screen section: how many new items per day for each track.
  ///
  /// In en, this message translates to:
  /// **'New items per day'**
  String get planNewPerDay;

  /// Explains the per-track daily amounts.
  ///
  /// In en, this message translates to:
  /// **'Set each track on its own. Auto fits your daily time. Pause stops new learning in that track; its revision continues.'**
  String get planNewPerDayHint;

  /// Per-track amount: automatic (time budget only).
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get planCapAuto;

  /// Per-track amount: paused (no new items).
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get planCapPaused;

  /// Progress section title: separate tracker per track.
  ///
  /// In en, this message translates to:
  /// **'By track'**
  String get trackSection;

  /// Items held in long-term memory (3+ week interval).
  ///
  /// In en, this message translates to:
  /// **'Retained'**
  String get trackMastered;

  /// Items currently being learned/revised.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get trackLearning;

  /// Items not yet introduced.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get trackNotStarted;

  /// Revision items due today in this track.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get trackDueToday;

  /// Share of reviews after a gap of a week or more that were recalled well.
  ///
  /// In en, this message translates to:
  /// **'Recalled after a week or more: {percent}%'**
  String trackRetention(int percent);

  /// No delayed-recall data yet.
  ///
  /// In en, this message translates to:
  /// **'Long-term recall: not measured yet'**
  String get trackRetentionNone;

  /// Label for the small chart of revisions due over the next 7 days.
  ///
  /// In en, this message translates to:
  /// **'Revision, next 7 days'**
  String get trackNext7;

  /// Why today's plan: revision is waiting.
  ///
  /// In en, this message translates to:
  /// **'Revision comes first today: more is due than fits your time.'**
  String get adviceRevisionFirst;

  /// Why today's plan: recent recall was weak.
  ///
  /// In en, this message translates to:
  /// **'Recent recall was shaky, so fewer new items until it settles.'**
  String get adviceConsolidate;

  /// Why today's plan: returning after a break (no guilt).
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Today starts lighter so you can pick up again easily.'**
  String get adviceWelcomeBack;

  /// Why today's plan: recall is strong.
  ///
  /// In en, this message translates to:
  /// **'Recall has been strong — a good day for new material.'**
  String get adviceReadyForNew;

  /// Why today's plan: one item keeps being hard and returns sooner.
  ///
  /// In en, this message translates to:
  /// **'One passage has been hard; it comes back sooner, in smaller parts.'**
  String get adviceTargeted;

  /// Why today's plan: nothing due, nothing new.
  ///
  /// In en, this message translates to:
  /// **'All caught up. Keep what you\'ve memorised fresh, or add something new.'**
  String get adviceMaintenance;

  /// Small heading above the reason for today's plan.
  ///
  /// In en, this message translates to:
  /// **'Why this plan'**
  String get adviceWhy;

  /// Plan screen: section with ready-made starting plans (guided curricula).
  ///
  /// In en, this message translates to:
  /// **'Start from a guided plan'**
  String get curTitle;

  /// Explains that a guided plan only fills in the choices below.
  ///
  /// In en, this message translates to:
  /// **'Fills in the choices below. You can change anything before saving; your history is kept.'**
  String get curHint;

  /// Guided plan: Juz 30.
  ///
  /// In en, this message translates to:
  /// **'Juz \'Amma'**
  String get curJuzAmma;

  /// Guided plan: Al-Fatihah and the last short surahs.
  ///
  /// In en, this message translates to:
  /// **'Al-Fatihah and short surahs'**
  String get curShortSurahs;

  /// Guided plan: Juz 30 plus the Forty Hadith.
  ///
  /// In en, this message translates to:
  /// **'Juz \'Amma + 40 Hadith'**
  String get curQuranHadith;

  /// Guided plan: daily-life duas first (Quran paused).
  ///
  /// In en, this message translates to:
  /// **'Daily duas first'**
  String get curDailyDuas;

  /// Guided plan: the whole Quran at a steady pace.
  ///
  /// In en, this message translates to:
  /// **'Whole Quran, steady pace'**
  String get curWholeQuran;

  /// Plan: open the picker for exact hadith
  ///
  /// In en, this message translates to:
  /// **'Choose hadith'**
  String get planChooseHadith;

  /// Plan: open the picker for exact duas
  ///
  /// In en, this message translates to:
  /// **'Choose duas'**
  String get planChooseDuas;

  /// Picker: clear all picks
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get planChooseClear;

  /// Picker: confirm
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get planChooseDone;

  /// Picker search hint
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get planChooseSearch;

  /// Picker: nothing picked means all items in book order
  ///
  /// In en, this message translates to:
  /// **'None picked: all, in book order'**
  String get planChooseAllHint;

  /// Picker: number chosen
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chosen} other{{count} chosen}}'**
  String planChosenCount(int count);

  /// Recall badge title; n = items, track = Quran/Hadith/Duas
  ///
  /// In en, this message translates to:
  /// **'{track}: {n} kept'**
  String achRecall(String n, String track);

  /// Recall badge description
  ///
  /// In en, this message translates to:
  /// **'Still recall {n} items in {track} after three weeks.'**
  String achDescRecall(String n, String track);

  /// Today card when the whole plan is learned
  ///
  /// In en, this message translates to:
  /// **'Your plan is learned'**
  String get planDoneTitle;

  /// Completion card body
  ///
  /// In en, this message translates to:
  /// **'Everything in your plan has been learned. It now runs in keep-up mode: reviews only, so you don\'t forget. Start a new plan whenever you\'re ready; nothing is lost.'**
  String get planDoneBody;

  /// Completion card: open progress
  ///
  /// In en, this message translates to:
  /// **'See progress'**
  String get planDoneSummary;

  /// Completion card: start a new plan
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get planDoneNew;

  /// Settings: quiet hours switch
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get settingsQuietHours;

  /// Quiet hours off description
  ///
  /// In en, this message translates to:
  /// **'Reminders wait until quiet hours end. The adhan is never moved.'**
  String get settingsQuietHoursDesc;

  /// Quiet hours start button prefix
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get settingsQuietFrom;

  /// Quiet hours end button prefix
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get settingsQuietTo;

  /// Settings: Look & feel page title
  ///
  /// In en, this message translates to:
  /// **'Look & feel'**
  String get lookFeelTitle;

  /// Settings entry subtitle
  ///
  /// In en, this message translates to:
  /// **'Page style, vibration, blur, motion, sounds'**
  String get lookFeelSubtitle;

  /// Look & feel: page transition style
  ///
  /// In en, this message translates to:
  /// **'Page style'**
  String get lookFeelPageStyle;

  /// Page style explanation
  ///
  /// In en, this message translates to:
  /// **'Fluid slides pages like an iPhone and follows your finger when you go back. Classic uses Android\'s own style.'**
  String get lookFeelPageStyleDesc;

  /// Look & feel: vibration strength
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get lookFeelHaptics;

  /// Vibration explanation
  ///
  /// In en, this message translates to:
  /// **'A different feel for taps, counts, finishing a set and mistakes. Your phone\'s own touch-vibration switch still applies.'**
  String get lookFeelHapticsDesc;

  /// Look & feel: frosted blur
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get lookFeelBlur;

  /// Blur explanation
  ///
  /// In en, this message translates to:
  /// **'A frosted tab bar, and a soft blur behind sheets and previews. Auto turns it off when your phone asks for less motion or more contrast.'**
  String get lookFeelBlurDesc;

  /// Look & feel: motion
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get lookFeelMotion;

  /// Motion explanation
  ///
  /// In en, this message translates to:
  /// **'Reduced keeps screens changing instantly, without sliding or bouncing. It also follows your phone\'s \"Remove animations\".'**
  String get lookFeelMotionDesc;

  /// Option: automatic
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get lookFeelAuto;

  /// Option: iOS-like page style
  ///
  /// In en, this message translates to:
  /// **'Fluid'**
  String get lookFeelFluid;

  /// Option: Android page style
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get lookFeelClassic;

  /// Option: off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get lookFeelOff;

  /// Option: on
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get lookFeelOn;

  /// Option: light vibration
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lookFeelLight;

  /// Option: normal vibration
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get lookFeelNormal;

  /// Option: full motion
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get lookFeelFull;

  /// Option: reduced motion
  ///
  /// In en, this message translates to:
  /// **'Reduced'**
  String get lookFeelReduced;

  /// Hint where text size lives
  ///
  /// In en, this message translates to:
  /// **'Text size is set inside each reader (Aa). The Quran reader also has line spacing.'**
  String get lookFeelTextHint;

  /// Tooltip: open item quick actions
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get itemMoreActions;

  /// Action: add this hadith/dua to my plan
  ///
  /// In en, this message translates to:
  /// **'Add to my plan'**
  String get itemAddToPlan;

  /// Snackbar: added to plan
  ///
  /// In en, this message translates to:
  /// **'Added to your plan'**
  String get itemAddedToPlan;

  /// Snackbar: already in plan
  ///
  /// In en, this message translates to:
  /// **'Already in your plan'**
  String get itemAlreadyInPlan;

  /// Snackbar: copied to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get itemCopied;

  /// No description provided for @quranPackPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Download the Quran translation?'**
  String get quranPackPromptTitle;

  /// No description provided for @quranPackPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Get the Quran translation in {language}? It\'s about 1 MB and works offline.'**
  String quranPackPromptBody(String language);

  /// No description provided for @quranPackDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading the Quran translation…'**
  String get quranPackDownloading;

  /// No description provided for @hadithNameHadeethenc.
  ///
  /// In en, this message translates to:
  /// **'Encyclopedia of Translated Prophetic Hadiths'**
  String get hadithNameHadeethenc;

  /// No description provided for @hadithDescHadeethenc.
  ///
  /// In en, this message translates to:
  /// **'Simplified explanations and clear translations of the authentic Prophetic hadiths. From HadeethEnc.'**
  String get hadithDescHadeethenc;

  /// Downloads screen when My plan has nothing to download.
  ///
  /// In en, this message translates to:
  /// **'No plan yet. Set one up, or pick Full Quran.'**
  String get downloadsNoPlan;

  /// Qibla screen location line when no city is set.
  ///
  /// In en, this message translates to:
  /// **'No city selected yet.'**
  String get qiblaNoCity;

  /// Today card title, monthly backup reminder.
  ///
  /// In en, this message translates to:
  /// **'Back up your progress'**
  String get backupReminderTitle;

  /// Today card body, monthly backup reminder.
  ///
  /// In en, this message translates to:
  /// **'Your progress is only on this phone. Save a backup file to Drive, Files or a chat, so you don\'t lose it if the phone is lost.'**
  String get backupReminderBody;

  /// Button: share a backup file.
  ///
  /// In en, this message translates to:
  /// **'Save backup'**
  String get backupReminderAction;

  /// Button: hide the backup reminder for a month.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get backupReminderLater;

  /// Settings: heading over today's five prayer times.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prayer times'**
  String get prayerTodayTitle;

  /// iPhone Safari hint title.
  ///
  /// In en, this message translates to:
  /// **'Add Wird to your Home Screen'**
  String get iosInstallTitle;

  /// iPhone Safari hint body.
  ///
  /// In en, this message translates to:
  /// **'Tap the Share button in Safari, then \"Add to Home Screen\". Wird then opens full screen, works offline, and Safari won\'t clear your progress after a while of not using it.'**
  String get iosInstallBody;

  /// Dismiss the iPhone install hint.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get iosInstallDismiss;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'fil',
    'hi',
    'ml',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'fil':
      return AppLocalizationsFil();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
