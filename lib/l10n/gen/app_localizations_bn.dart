// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'উইর্দ';

  @override
  String get commonContinue => 'চালিয়ে যান';

  @override
  String get commonStart => 'শুরু করুন';

  @override
  String get commonCancel => 'বাতিল';

  @override
  String get commonSave => 'সংরক্ষণ করুন';

  @override
  String get commonDelete => 'মুছুন';

  @override
  String get commonDone => 'সম্পন্ন';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String get commonSearch => 'অনুসন্ধান';

  @override
  String get commonSettings => 'সেটিংস';

  @override
  String get navToday => 'আজ';

  @override
  String get navQuran => 'কুরআন';

  @override
  String get navHadith => 'হাদিস';

  @override
  String get readerContinueReading => 'পড়া চালিয়ে যান';

  @override
  String get readerStartReading => 'পড়া শুরু করুন';

  @override
  String progressStepOf(int current, int total) {
    return 'ধাপ $current / $total';
  }

  @override
  String achievementProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String backupLastAuto(String date) {
    return 'সর্বশেষ স্বয়ংক্রিয় ব্যাকআপ: $date';
  }

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsTheme => 'থিম';

  @override
  String get settingsBackup => 'ব্যাকআপ';

  @override
  String get settingsMonthlyBackupNotice =>
      'মাসিক ব্যাকআপ এই ডিভাইসে সংরক্ষিত হয়েছে';

  @override
  String get navHome => 'হোম';

  @override
  String get navExplore => 'অন্বেষণ';

  @override
  String get navDuas => 'দোয়া';

  @override
  String get navMore => 'আরও';

  @override
  String get navAlManhaj => 'আল-মানহাজ';

  @override
  String get headerProfileTooltip => 'প্রোফাইল ও সেটিংস';

  @override
  String get headerRemindersTooltip => 'স্মারক';

  @override
  String get locationTitle => 'অবস্থান';

  @override
  String get locationLoading => 'লোড হচ্ছে…';

  @override
  String get locationUseMyLocation => 'আমার অবস্থান ব্যবহার করুন';

  @override
  String get locationChooseCity => 'শহর নির্বাচন করুন';

  @override
  String get locationDetecting => 'সনাক্ত করা হচ্ছে…';

  @override
  String get todayMyProgress => 'আমার অগ্রগতি';

  @override
  String get todayGreeting => 'আসসালামু আলাইকুম';

  @override
  String get todayAllDone => 'আজকের সব কাজ সম্পন্ন';

  @override
  String get todayStartSession => 'উইর্দ শুরু করুন';

  @override
  String get todayContinueReading => 'পড়া চালিয়ে যান';

  @override
  String get todayKeyInsights => 'মূল তথ্য';

  @override
  String get exploreTitle => 'অন্বেষণ';

  @override
  String get exploreSectionDuasAdhkar => 'দোয়া ও আযকার';

  @override
  String get exploreDailyAdhkarTitle => 'দৈনিক আযকার';

  @override
  String get exploreDailyAdhkarDesc => 'সকাল ও সন্ধ্যার যিকির';

  @override
  String get exploreDuaCollectionsTitle => 'দোয়া সংকলন';

  @override
  String get exploreDuaCollectionsDesc => 'পরিস্থিতি অনুযায়ী দোয়া';

  @override
  String get moreTitle => 'আরও';

  @override
  String get moreYourJourney => 'আপনার যাত্রা';

  @override
  String get moreProgressTitle => 'অগ্রগতি';

  @override
  String get moreProgressDesc => 'আপনার কার্যকলাপ ও পরিসংখ্যান';

  @override
  String get moreAchievementsTitle => 'অর্জন';

  @override
  String get moreAchievementsDesc => 'আপনার যাত্রায় অর্জিত মাইলফলক';

  @override
  String get qiblaTitle => 'কিবলা';

  @override
  String get zakahTitle => 'যাকাত ক্যালকুলেটর';

  @override
  String get tasbihTitle => 'তাসবীহ';

  @override
  String get quranTitle => 'কুরআন';

  @override
  String get quranHubTitle => 'পবিত্র কুরআন';

  @override
  String get progressTitle => 'অগ্রগতি';

  @override
  String get knowledgeLibraryTitle => 'জ্ঞান ভান্ডার';

  @override
  String get hadithCollectionsTitle => 'হাদীস সংকলন';

  @override
  String get searchTitle => 'অনুসন্ধান';

  @override
  String get hadithNawawiTitle => 'ইমাম নববীর ৪০ হাদিস';

  @override
  String get duasTitle => 'দোয়া';

  @override
  String get namesOfAllahTitle => 'আল্লাহর ৯৯ নাম';

  @override
  String get libraryTitle => 'লাইব্রেরি';

  @override
  String get alManhajTitle => 'আল-মানহাজ';

  @override
  String get achievementsTitle => 'অর্জন';

  @override
  String get sessionTitle => 'আজকের উইর্দ';

  @override
  String get aboutTitle => 'সম্পর্কে';

  @override
  String get downloadsTitle => 'ডাউনলোড';

  @override
  String get celebrationPortionComplete => 'আজকের অংশ সম্পন্ন!';

  @override
  String get exploreSectionStudy => 'অধ্যয়ন ও তথ্যসূত্র';

  @override
  String get readingSurahCollections => 'সূরা সংকলন';

  @override
  String get readingBeginFatiha => 'আল-ফাতিহা দিয়ে শুরু করুন';

  @override
  String get readingResume => 'চালিয়ে যান';

  @override
  String get readingSurahIndex => 'সূরা সূচক';

  @override
  String get readingBrowseAll => 'সব ১১৪টি সূরা দেখুন';

  @override
  String get readingIndexList => 'সূচক তালিকা';

  @override
  String get readingMemorization => 'হিফজ';

  @override
  String get readingMemorizationDesc => 'আপনার স্পেসড-রিপিটিশন সেশন';

  @override
  String get commonOpen => 'খুলুন';

  @override
  String get commonBrowse => 'ব্রাউজ করুন';

  @override
  String get commonExplore => 'অন্বেষণ';

  @override
  String get commonReview => 'পর্যালোচনা';

  @override
  String get commonView => 'দেখুন';

  @override
  String get exploreSearchHint => 'সূরা, দোয়া ও হাদীস অনুসন্ধান করুন';

  @override
  String get exploreSectionCalcNavigate => 'হিসাব ও দিক';

  @override
  String get exploreSectionReminders => 'সময় অনুযায়ী স্মরণ';

  @override
  String get exploreSectionDhikr => 'যিকির ও ইবাদত';

  @override
  String get exploreHadithDesc => 'সহীহ বুখারী, মুসলিম ও আরও';

  @override
  String get exploreKnowledgeDesc => 'আকিদা, ফিকহ, তাফসীর ও আরও অনেক বিষয়ে বই';

  @override
  String get exploreZakahDesc => 'আপনার ফরজ যাকাতের হিসাব করুন';

  @override
  String get exploreCalculate => 'গণনা করুন';

  @override
  String get exploreQiblaDesc => 'কাবার দিক খুঁজুন';

  @override
  String get exploreFindQibla => 'কিবলা খুঁজুন';

  @override
  String get exploreMorningAdhkarTitle => 'সকালের যিকির';

  @override
  String get exploreMorningAdhkarDesc => 'হিসনুল মুসলিমের সকালের যিকির';

  @override
  String get exploreEveningAdhkarTitle => 'সন্ধ্যার যিকির';

  @override
  String get exploreEveningAdhkarDesc => 'হিসনুল মুসলিমের সন্ধ্যার যিকির';

  @override
  String get exploreRecite => 'পড়ুন';

  @override
  String get exploreTasbihTitle => 'তাসবিহ কাউন্টার';

  @override
  String get exploreTasbihDesc => 'দৈনিক যিকিরের জন্য ডিজিটাল গণনা';

  @override
  String get exploreOpenTasbih => 'তাসবিহ খুলুন';

  @override
  String get exploreNamesDesc => 'অর্থসহ আসমাউল হুসনা';

  @override
  String get exploreOpenNames => 'নামগুলো খুলুন';

  @override
  String get moreLibraryDownloads => 'লাইব্রেরি ও ডাউনলোড';

  @override
  String get moreContentLibraryTitle => 'বিষয়বস্তু লাইব্রেরি';

  @override
  String get moreContentLibraryDesc => 'অনুবাদ ও সংগ্রহ পরিচালনা করুন';

  @override
  String get moreKnowledgeDesc => 'অফলাইনে পড়ার জন্য ইসলামী বই';

  @override
  String get moreAlManhajDesc => 'নির্দেশিত শিক্ষা — শীঘ্রই আসছে';

  @override
  String get moreDiscover => 'আবিষ্কার করুন';

  @override
  String get moreSettingsAbout => 'সেটিংস ও পরিচিতি';

  @override
  String get moreSettingsSubtitle => 'পরিকল্পনা, কারী, রং, বিজ্ঞপ্তি';

  @override
  String get moreAboutSubtitle => 'প্রতিষ্ঠা, লাইসেন্স এবং ক্রেডিট';

  @override
  String todayGreetingNamed(Object name) {
    return 'আসসালামু আলাইকুম, $name';
  }

  @override
  String get todayGoalDone => 'আজকের অংশগুলো সম্পন্ন';

  @override
  String todayGoalProgress(Object done, Object planned) {
    return 'আজকের $plannedটির মধ্যে $doneটি অংশ সম্পন্ন';
  }

  @override
  String todayBreakdown(Object newCount, Object reviews, Object minutes) {
    return '$newCount নতুন · $reviews পুনরাবৃত্তি · ~$minutes মিনিট';
  }

  @override
  String todayStreakWeek(Object streak, Object completed, Object goal) {
    return '$streak দিনের ধারাবাহিকতা · এই সপ্তাহে $completed/$goal';
  }

  @override
  String get todaySabaq => 'সবক (নতুন)';

  @override
  String get todaySabqi => 'সবকি (সাম্প্রতিক পুনরাবৃত্তি)';

  @override
  String get todayManzil => 'মনজিল (পুরোনো পুনরাবৃত্তি)';

  @override
  String get todaySectionContinue => 'চালিয়ে যান';

  @override
  String get todaySectionRecent => 'সাম্প্রতিক কার্যকলাপ';

  @override
  String get todaySectionStreak => 'ধারাবাহিকতা ও তথ্য';

  @override
  String get todaySectionRemembrance => 'যিকির';

  @override
  String get todaySectionTools => 'সরঞ্জাম';

  @override
  String get todaySessionInProgress => 'আজকের উইর্দ চলছে';

  @override
  String get todaySessionCompleted => 'আজকের উইর্দ সম্পন্ন';

  @override
  String todayUnlocked(Object title) {
    return 'অর্জিত: $title';
  }

  @override
  String get todayCurrentStreak => 'হিফজের ধারাবাহিকতা';

  @override
  String get todayReadingStreak => 'তিলাওয়াতের ধারাবাহিকতা';

  @override
  String todayStreakDays(int streak) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak দিন',
      one: '১ দিন',
    );
    return '$_temp0';
  }

  @override
  String get todayInsightsEmpty =>
      'আপনার ৭ দিনের কার্যকলাপ চার্ট শুরু করতে\nএকটি সেশন সম্পন্ন করুন';

  @override
  String get todayWelcomeBack =>
      'আবার স্বাগতম! সহজে ফিরে আসার জন্য আজ নতুন অংশ অর্ধেক করা হয়েছে।';

  @override
  String get todayAlManhajTeaser => 'আল-মানহাজ — শীঘ্রই আসছে';

  @override
  String get zakahShort => 'যাকাত';

  @override
  String get readerOptions => 'পড়ার বিকল্প';

  @override
  String get readerMushafMode => 'ক্লাসিক মুসহাফ মোড';

  @override
  String get readerMushafModeDesc => 'ক্রমাগত আরবি পৃষ্ঠার বিন্যাস';

  @override
  String get readerTajweed => 'তাজবীদের রং';

  @override
  String get readerTajweedDesc => 'রঙে চিহ্নিত তাজবীদের নিয়ম';

  @override
  String get readerTranslation => 'অনুবাদ';

  @override
  String get readerTranslationLabel => 'অনুবাদঃ';

  @override
  String get readerTransliteration => 'উচ্চারণ (প্রতিবর্ণীকরণ)';

  @override
  String get readerTranslationLanguage => 'অনুবাদ ভাষা';

  @override
  String get readerMoreTranslations => 'লাইব্রেরিতে আরও অনুবাদ';

  @override
  String get readerFontSize => 'ফন্টের আকার';

  @override
  String get readerReciter => 'কারী';

  @override
  String get readerAutoPlaySwipe => 'সোয়াইপ করলে অটো প্লে';

  @override
  String get readerAutoPlaySwipeDesc =>
      'পরের আয়াতে গেলে তার তিলাওয়াত নিজে থেকে চলবে';

  @override
  String readerLangNotDownloaded(Object language) {
    return '$language এখনো ডাউনলোড করা হয়নি — লাইব্রেরি থেকে এটি পান।';
  }

  @override
  String get readerPlaySample => 'নমুনা শুনুন';

  @override
  String get commonDownload => 'ডাউনলোড করুন';

  @override
  String get commonRead => 'পড়ুন';

  @override
  String get bookReaderTitle => 'পড়া';

  @override
  String get bookSearchHint => 'শিরোনাম এবং লেখক অনুসন্ধান করুন';

  @override
  String get bookNoMatch => 'কোনো বই মেলেনি';

  @override
  String get bookDownloadConfirmTitle => 'বই ডাউনলোড করবেন?';

  @override
  String bookDownloadConfirmBody(Object title, Object size) {
    return '\"$title\" এর আকার $size। এটি অফলাইন পড়ার জন্য এই ডিভাইসে সংরক্ষণ করা হবে।';
  }

  @override
  String get surahOpenInReader => 'রিডারে খুলুন';

  @override
  String get duaUnknownGroup => 'অজানা গ্রুপ';

  @override
  String get hadithSearchHint => 'হাদিস নম্বর বা কীওয়ার্ড দিয়ে খুঁজুন';

  @override
  String get hadithNoMatch => 'কোনো হাদিস মেলেনি';

  @override
  String get duasDailyAdhkar => 'দৈনিক যিকির';

  @override
  String get duasSearchHint => 'উপলক্ষ খুঁজুন (যেমন \"সফর\", \"ঘুম\")';

  @override
  String get duasEssential => 'অপরিহার্য';

  @override
  String get duasByCircumstance => 'পরিস্থিতি অনুযায়ী';

  @override
  String get duasNoMatch => 'কোনো উপলক্ষ পাওয়া যায়নি';

  @override
  String get duasCompletedToday => 'আজ সম্পন্ন';

  @override
  String get duasNotDoneToday => 'আজ এখনো শেষ হয়নি';

  @override
  String get duasViewMorning => 'সকালের যিকির দেখুন';

  @override
  String get duasViewEvening => 'সন্ধ্যার যিকির দেখুন';

  @override
  String get hadithSearchCollections =>
      'বই বা শিরোনাম অনুযায়ী সংগ্রহ অনুসন্ধান করুন';

  @override
  String hadithCount(Object count) {
    return '$countটি হাদিস';
  }

  @override
  String get hadithNawawiDesc => 'ইসলামের মূলনীতির মূল সংকলন';

  @override
  String get hadithStatusDownloaded => 'ডাউনলোড হয়েছে — খুলতে চাপ দিন';

  @override
  String get hadithStatusFailed => 'ডাউনলোড ব্যর্থ — আবার চেষ্টা করতে চাপ দিন';

  @override
  String get hadithStatusNotDownloaded => 'ডাউনলোড করা হয়নি';

  @override
  String get hadithCollectionDetails => 'সংগ্রহের বিবরণ';

  @override
  String get hadithListSearch => 'হাদীস অনুসন্ধান';

  @override
  String get commonAll => 'সব';

  @override
  String get commonBookmarked => 'বুকমার্ক';

  @override
  String get hadithListNoMatch => 'কোনো হাদিস মেলেনি';

  @override
  String get tasbihMultiStage => 'বহু ধাপের যিকির';

  @override
  String get tasbihIndividualPresets => 'আলাদা আলাদা যিকির';

  @override
  String get tasbihTapAnywhere => 'যে কোন জায়গায় চাপ দিন';

  @override
  String get tasbihChooseAnother => 'অন্য প্রিসেট বেছে নিন';

  @override
  String tasbihComplete(Object done, Object total) {
    return 'সম্পূর্ণ — $done / $total';
  }

  @override
  String get qiblaSetCity =>
      'কিবলার দিক নির্ণয়ের জন্য আপনার শহর সেট করুন — নামাজের সময় ব্যবহৃত একই অবস্থান।';

  @override
  String qiblaBasedOn(Object city) {
    return '$city এর উপর ভিত্তি করে — এটি শহর-ভিত্তিক একটি আনুমানিক হিসাব, সঠিক GPS নয়।';
  }

  @override
  String qiblaFromNorth(Object degrees) {
    return 'উত্তর দিক থেকে $degrees°';
  }

  @override
  String get qiblaReadingCompass => 'কম্পাস পড়ছে…';

  @override
  String qiblaFacing(Object heading, Object qibla) {
    return 'দিক $heading° — কিবলা $qibla°';
  }

  @override
  String get qiblaNorth => 'উ';

  @override
  String get asmaSearchHint => 'নাম বা অর্থ অনুসারে অনুসন্ধান করুন';

  @override
  String get asmaNoMatch => 'কোনো নাম মেলেনি';

  @override
  String get adhkarAllDone => 'সব শেষ!';

  @override
  String get adhkarMarkCompleted => 'সম্পন্ন হিসেবে চিহ্নিত করুন';

  @override
  String get adhkarReadAgain => 'আবার পড়ুন';

  @override
  String get adhkarCompletedMorning =>
      'আপনি আজকের সকালের যিকির সম্পন্ন করেছেন।';

  @override
  String get adhkarCompletedEvening =>
      'আপনি আজকের সন্ধ্যার যিকির সম্পন্ন করেছেন।';

  @override
  String adhkarAchievementUnlocked(String names) {
    return 'অর্জন আনলক হয়েছে: $names';
  }

  @override
  String get progressCurrentStreak => 'বর্তমান ধারাবাহিকতা';

  @override
  String get progressLongestStreak => 'দীর্ঘতম ধারাবাহিকতা';

  @override
  String get progressDaysConsistent => 'নিয়মিত দিন';

  @override
  String get progressAyahs => 'আয়াত';

  @override
  String get progressHadith => 'হাদিস';

  @override
  String get progressDuas => 'দোয়া';

  @override
  String get progressReviewAccuracy => 'পুনরাবৃত্তির নির্ভুলতা';

  @override
  String get progressNoReviews => 'এখনো কোনো পুনরাবৃত্তি নেই';

  @override
  String get progressEstimatedCompletion => 'অনুমানিত সমাপ্তি';

  @override
  String get progressNoPaceData => 'এখনও পর্যাপ্ত গতির তথ্য নেই';

  @override
  String get achievementsQuranicJourney => 'কুরআনের যাত্রা';

  @override
  String get achievementsPathOfHadith => 'হাদীসের পথ';

  @override
  String get achievementsDhikrDevotion => 'যিকির ও ইবাদত';

  @override
  String get achievementsConsistency => 'নিয়মিততা';

  @override
  String get achievementsUnlocked => 'অর্জিত';

  @override
  String get knowledgePublishedBy =>
      'ইসলাম হাউস প্রকাশিত বই, চাহিদা অনুযায়ী ডাউনলোড করা যায়।';

  @override
  String get knowledgeNoBooks => 'এই ভাষায় এখনো কোন বই নেই।';

  @override
  String get libraryQuranAudio => 'কুরআন অডিও';

  @override
  String get libraryRecitationDownloads => 'তিলাওয়াতের অডিও ডাউনলোড';

  @override
  String get libraryQuranTranslations => 'কুরআন অনুবাদ';

  @override
  String get librarySearchLanguages => 'ভাষা খুঁজুন';

  @override
  String get libraryHadithCollections => 'হাদীস সংগ্রহ';

  @override
  String get libraryDownloaded => 'ডাউনলোড করা হয়েছে';

  @override
  String get libraryDownloadFailed =>
      'ডাউনলোড হয়নি — আবার চেষ্টা করতে চাপ দিন';

  @override
  String get libraryNotDownloaded => 'ডাউনলোড করা হয়নি';

  @override
  String get almanhajComingSoon =>
      'ইসলামী শিক্ষার একটি সুসংগঠিত প্ল্যাটফর্ম — শীঘ্রই আসছে, ইন শা\'আল্লাহ। সালাফদের বোঝাপড়া অনুযায়ী কুরআন ও সুন্নাহর ভিত্তিতে এতে সাজানো কোর্স থাকবে: গাইডেড স্টাডি ট্র্যাক, যাচাইকৃত পাঠ্য ও অডিও এবং শিক্ষকের ব্যাখ্যা — সবই উইর্দের মতো নিরপেক্ষ ও আকীদা-নিরাপদ ধারায়।';

  @override
  String get almanhajOfflineNote =>
      'উইর্দ নিজে সবসময় অফলাইন ও অ্যাকাউন্ট ছাড়া থাকবে — কখনো সাইন-ইন নয়।';

  @override
  String get almanhajSupportTitle => 'এই প্রকল্পকে সমর্থন করুন';

  @override
  String get almanhajSupportBody =>
      'উইর্দ-এ কোনো অ্যাকাউন্ট, বিজ্ঞাপন বা সার্ভার নেই — এটি বিনামূল্যে থাকবে। যদি এটি আপনার কাজে লেগে থাকে, এখানে এর উন্নয়নে সাহায্য করতে পারেন:';

  @override
  String knowledgeBooksCount(Object count) {
    return '$count টি বই';
  }

  @override
  String get commonCopy => 'কপি করুন';

  @override
  String get commonShare => 'ভাগ করে নিন';

  @override
  String get commonClear => 'মুছে ফেলুন';

  @override
  String get commonSurahWord => 'সূরা';

  @override
  String get sessionNothingToDo => 'এখনই কিছু করার নেই।';

  @override
  String get flowReadOnceMore => 'আবার পড়ুন, পুরোটা।';

  @override
  String get flowFirstWord =>
      'এখন প্রতিটি লাইনের শুধু প্রথম শব্দ — বাকিটা মুখস্থ থেকে বলুন।';

  @override
  String get flowFullyHidden => 'পুরোপুরি লুকানো — মুখস্থ থেকে বলুন।';

  @override
  String get flowListenRepeatAudio =>
      'শুনুন ও পুনরাবৃত্তি করুন — তিলাওয়াত চালান বা নিজে পড়ুন, প্রস্তুত হলে «চালিয়ে যান» চাপুন।';

  @override
  String get flowListenRepeatText =>
      'শুনুন ও পুনরাবৃত্তি করুন — জোরে পড়ুন, তারপর চালিয়ে যান।';

  @override
  String get flowPlayRecitation => 'তিলাওয়াত চালান';

  @override
  String get flowTapAfterRepeat => 'প্রতিবার পুনরাবৃত্তির পর চাপ দিন';

  @override
  String get flowMeaning => 'অর্থ';

  @override
  String get flowChainRecall =>
      'ধারাবাহিক স্মরণ — প্রতিটি লাইন দেখতে চাপ দিন, আর আগের লাইনের শেষ থেকে পরের লাইনের শুরু মনে করুন।';

  @override
  String get flowSelfTest =>
      'নিজে যাচাই — পুরোটা মুখস্থ থেকে পড়ুন, তারপর মেলাতে দেখান।';

  @override
  String get flowReveal => 'দেখান';

  @override
  String get flowNeedsWork => 'আরও অনুশীলন';

  @override
  String get downloadsWebNote =>
      'ওয়েব অ্যাপ অডিও স্ট্রিম করে — অফলাইন তিলাওয়াতের জন্য অ্যান্ড্রয়েড অ্যাপ ইনস্টল করুন।';

  @override
  String get downloadsMyPlan => 'আমার পরিকল্পনা';

  @override
  String get downloadsFullQuran => 'সম্পূর্ণ কুরআন';

  @override
  String get downloadsWifiOnly => 'শুধুমাত্র ওয়াই-ফাই';

  @override
  String get downloadsPaused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get downloadsFailed => 'ব্যর্থ — আবার চেষ্টা করতে চাপ দিন';

  @override
  String get dataSourcesTitle => 'তথ্য উৎস ও লাইসেন্স';

  @override
  String get logsTitle => 'ডায়াগনস্টিকস & লগ';

  @override
  String get logsCopied => 'লগ কপি হয়েছে';

  @override
  String get logsEmpty => 'এখনো কোনো লগ ধরা যায়নি।';

  @override
  String get planEditTitle => 'কুরআন পরিকল্পনা সম্পাদনা করুন';

  @override
  String get planSelection => 'নির্বাচন';

  @override
  String get planWholeQuran => 'পুরো কুরআন';

  @override
  String get planSpecificJuz => 'নির্দিষ্ট পারা';

  @override
  String get planSpecificSurahs => 'নির্দিষ্ট সূরা';

  @override
  String get planDirection => 'দিকনির্দেশনা';

  @override
  String get planNormalOrder => 'স্বাভাবিক ক্রম (শুরু থেকে শেষ)';

  @override
  String get planReversedOrder => 'বিপরীত ক্রম (প্রথম অ্যান-নাস)';

  @override
  String get planDailyMinutes => 'প্রতিদিনের মিনিট';

  @override
  String get planSaveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String commonMinutesShort(Object count) {
    return '$count মিনিট';
  }

  @override
  String flowRepeatedCount(Object done, Object target) {
    return '$target বারের মধ্যে $done বার পুনরাবৃত্তি করা হয়েছে';
  }

  @override
  String get commonStop => 'থামুন';

  @override
  String get flowGotIt => 'মুখস্থ হয়েছে';

  @override
  String get settingsResetSure => 'আপনি কি নিশ্চিত?';

  @override
  String settingsResetBody(Object label) {
    return 'অ্যাপের ভেতর থেকে এটি পূর্বাবস্থায় ফেরানো যাবে না — আপনাকে ম্যানুয়ালি ব্যাকআপ পুনরুদ্ধার করতে হবে। এখন কি $label অগ্রগতি রিসেট করবেন?';
  }

  @override
  String get settingsPlan => 'পরিকল্পনা';

  @override
  String get settingsNoQuranSelection => 'বর্তমান পরিকল্পনায় কুরআন নেই।';

  @override
  String get settingsColour => 'রঙ';

  @override
  String get settingsPrayerTimes => 'নামাজের সময়';

  @override
  String get settingsNotifications => 'বিজ্ঞপ্তি';

  @override
  String get settingsWebNotifNote =>
      'ওয়েব অ্যাপ খোলা না থাকলে নির্ভরযোগ্যভাবে রিমাইন্ডার পাঠাতে পারে না — দৈনিক ও যিকিরের রিমাইন্ডারের জন্য অ্যান্ড্রয়েড অ্যাপ ইনস্টল করুন। দোয়া ট্যাব এখনো দেখায় এখন কোন যিকিরের সময়।';

  @override
  String get settingsExportData => 'আমার ডেটা এক্সপোর্ট করুন';

  @override
  String get settingsBackupsMonthly =>
      'এই ডিভাইসে প্রতি মাসে স্বয়ংক্রিয় ব্যাকআপ করা হয়।';

  @override
  String get settingsResetProgress => 'অগ্রগতি পুনরায় সেট করুন';

  @override
  String get settingsResetEverything => 'সবকিছু পুনরায় সেট করুন';

  @override
  String get settingsAboutDataSources => 'পরিচিতি ও তথ্যসূত্র';

  @override
  String get settingsPrayerMethodAuto => 'অটো (অবস্থান অনুযায়ী)';

  @override
  String get settingsPrayerMethodOnline => 'অনলাইন (AlAdhan ক্যালেন্ডার)';

  @override
  String get settingsPrayerMethodOffline => 'অফলাইন (ডিভাইসে গণনা করা)';

  @override
  String get settingsDailyReminder => 'দৈনিক রিমাইন্ডার';

  @override
  String get settingsReminderTime => 'রিমাইন্ডারের সময়';

  @override
  String get settingsMorningReminder => 'সকালের যিকিরের রিমাইন্ডার';

  @override
  String get settingsMorningReminderDesc =>
      'একটি নীরব রিমাইন্ডার, ফজর থেকে সম্পন্ন হওয়া পর্যন্ত';

  @override
  String get settingsEveningReminder => 'সন্ধ্যার যিকিরের রিমাইন্ডার';

  @override
  String get settingsEveningReminderDesc =>
      'একটি নীরব রিমাইন্ডার, আসর থেকে সম্পন্ন হওয়া পর্যন্ত';

  @override
  String get settingsStreakReminder => 'ধারাবাহিকতা ভাঙার রিমাইন্ডার';

  @override
  String get settingsAdhanTone => 'আযানের আওয়াজ';

  @override
  String get settingsChooseAdhanTone => 'আযানের আওয়াজ বেছে নিন';

  @override
  String get settingsPreviewAdhan => 'আযান শুনুন';

  @override
  String get settingsRemindAdhanFor =>
      'এই নামাজগুলোর জন্য আযান দিয়ে মনে করিয়ে দিন (উপরে অবস্থান সেট থাকা দরকার):';

  @override
  String settingsResetTitle(Object label) {
    return '$label অগ্রগতি রিসেট করবেন?';
  }

  @override
  String settingsResetFirstBody(Object label) {
    return 'এটি আপনার $label মুখস্থ করার অগ্রগতি মুছে ফেলবে এবং শুরু থেকে আবার শুরু করবে। আপনার বর্তমান ডেটার একটি ব্যাকআপ প্রথমে এক্সপোর্ট করা হবে।';
  }

  @override
  String settingsResetChip(Object label) {
    return '$label রিসেট করুন';
  }

  @override
  String settingsSource(Object source) {
    return 'উৎস: $source';
  }

  @override
  String get settingsStreakReminderDesc =>
      'আপনার স্মরণ করিয়ে দেওয়ার ২ ঘণ্টা আগে সতর্কতা যদি আজকের অংশটি এখনো শেষ না হয়';

  @override
  String get obDisclaimerTitle => 'স্বাগতম — একটি ছোট কথা';

  @override
  String get obDisclaimerBody =>
      'উইর্দ পুরোপুরি অফলাইন। আপনার অগ্রগতি এই ডিভাইসেই থাকে — অ্যাপের কোনো অংশের জন্য অ্যাকাউন্ট লাগে না।';

  @override
  String get commonGotIt => 'বুঝেছি';

  @override
  String get commonFinish => 'শেষ করুন';

  @override
  String get obLanguageTitle => 'ভাষা নির্বাচন করুন';

  @override
  String get obLanguageSubtitle => 'উইর্দ-এর জন্য আপনার ভাষা বেছে নিন।';

  @override
  String get obWelcomeTitle => 'উইর্দ-এ স্বাগতম';

  @override
  String get obWelcomeBody =>
      'কুরআন, ইমাম নববীর ৪০ হাদিস ও দৈনিক দোয়া নিজের গতিতে মুখস্থ করুন — পুরোপুরি অফলাইনে।';

  @override
  String get obNameTitle => 'আপনার নাম কী?';

  @override
  String get obName => 'নাম';

  @override
  String get obPickIcon => 'একটি আইকন নির্বাচন করুন';

  @override
  String get obRestoreBackup => 'ব্যাকআপ থেকে পুনরুদ্ধার করুন';

  @override
  String obRestoreFailed(Object error) {
    return 'পুনরুদ্ধার ব্যর্থ হয়েছে: $error';
  }

  @override
  String obFinishError(Object error) {
    return 'সেটআপ সম্পন্ন করা যায়নি: $error';
  }

  @override
  String get obScopeTitle => 'আপনি কী মুখস্থ করতে চান?';

  @override
  String get obScopeHadith => 'ইমাম নববীর ৪০ হাদিস';

  @override
  String get obScopeAlsoDuas => 'সকাল-সন্ধ্যার যিকিরও যোগ করুন';

  @override
  String get obScopeAlsoDuasDesc =>
      'যিকিরগুলো আপনার মুখস্থের তালিকায় যোগ হবে — দোয়া অংশ থেকে যেকোনো সময় কোনো দোয়া যোগ বা বাদ দিতে পারবেন।';

  @override
  String get obScopeChooseOne => 'কুরআন বা হাদিসের অন্তত একটি বেছে নিন।';

  @override
  String get obQuranSelTitle => 'কুরআন নির্বাচন';

  @override
  String get obQuranSkip => 'আপনি কুরআন মুখস্থ না করার সিদ্ধান্ত নিয়েছেন।';

  @override
  String get obQuranHowMuch => 'কুরআনের কতটুকু?';

  @override
  String get obReversedNote =>
      'উল্টো ক্রম হলো প্রচলিত \"পেছন থেকে\" পদ্ধতি: আগে ত্রিশতম পারা, আগে ছোট সূরা — শুরুতে গতি তৈরিতে খুব সহায়ক।';

  @override
  String get obTimeTitle => 'প্রতিদিন কত সময়?';

  @override
  String obPaceEstimate(Object duration) {
    return 'এই গতিতে আপনার নির্বাচিত কুরআন অংশ $duration-এ শেষ হতে পারে।';
  }

  @override
  String get obConsistentTitle => 'ধারাবাহিক থাকুন';

  @override
  String get obNotifWeb =>
      'ওয়েব অ্যাপে নোটিফিকেশন পাওয়া যায় না — রিমাইন্ডারের জন্য অ্যান্ড্রয়েড অ্যাপ ইনস্টল করুন।';

  @override
  String get obMorningReminderDesc => 'ফজরের ৩০ মিনিট পর';

  @override
  String get obEveningReminderDesc => 'আসরের ৩০ মিনিট পর';

  @override
  String get obPrayerAdhan => 'নামাজের সময় আযান';

  @override
  String get obPrayerAdhanDesc =>
      'পাঁচ ওয়াক্ত নামাজের সময় আযান চালান (আপনার অবস্থান লাগবে; প্রতিটি নামাজ সেটিংসে আলাদা করে বদলানো যায়)।';

  @override
  String get obAllSet => 'সব প্রস্তুত';

  @override
  String get obWebAudioNote =>
      'ওয়েব অ্যাপ তিলাওয়াতের অডিও স্ট্রিম করে, তাই এখানে ডাউনলোড করার কিছু নেই — পুরোপুরি অফলাইনে চাইলে অ্যান্ড্রয়েড অ্যাপ ইনস্টল করুন।';

  @override
  String get obDownloadTitle => 'অফলাইন ব্যবহারের জন্য ডাউনলোড করুন';

  @override
  String get obDownloadDesc =>
      'আপনার পরিকল্পনার জন্য পাঠের অডিও এখনই ডাউনলোড করুন, যাতে ইন্টারনেট সংযোগ ছাড়াই সবকিছু কাজ করে। আপনি সেটিংস → ডাউনলোড থেকে এটি পরে করতে পারেন।';

  @override
  String get obDownloadNow => 'এখনই ডাউনলোড করুন';

  @override
  String get obSkipForNow => 'এখন নয়';

  @override
  String get obAddlTranslation => 'অতিরিক্ত অনুবাদ (বিকল্প)';

  @override
  String get obAddlTranslationDesc =>
      'সাথে থাকা ইংরেজি অনুবাদের পাশাপাশি আরও একটি ভাষা ডাউনলোড করুন। পরে বদলাতে পারবেন।';

  @override
  String obSelectTranslation(Object label) {
    return 'অনুবাদ নির্বাচন করুন… ($label)';
  }

  @override
  String get commonBack => 'পেছনে';

  @override
  String get commonNext => 'পরবর্তী';

  @override
  String get commonNone => 'কিছুই নয়';

  @override
  String get obSelectJuz => 'পারা নির্বাচন করুন…';

  @override
  String obSelectedJuz(Object count) {
    return 'নির্বাচিত পারা ($count/৩০) — বদলাতে চাপ দিন';
  }

  @override
  String get obSelectJuzTitle => 'পারা নির্বাচন করুন';

  @override
  String commonJuzN(Object n) {
    return 'পারা $n';
  }

  @override
  String commonSurahN(Object n) {
    return 'সূরা $n';
  }

  @override
  String get commonSelectAll => 'সব নির্বাচন করুন';

  @override
  String get commonClearAll => 'সব মুছে ফেলুন';

  @override
  String obDoneCount(Object count) {
    return 'সম্পন্ন ($count)';
  }

  @override
  String get obSelectSurahs => 'সূরা নির্বাচন করুন…';

  @override
  String obSelectedSurahs(Object count) {
    return 'নির্বাচিত সূরা ($count/১১৪) — বদলাতে চাপ দিন';
  }

  @override
  String get obSelectSurahsTitle => 'সূরা নির্বাচন করুন';

  @override
  String get obSearchSurah => 'সূরা নাম বা নম্বর অনুসন্ধান করুন...';

  @override
  String obErrorSurahs(Object error) {
    return 'সূরা লোড করতে ত্রুটি: $error';
  }

  @override
  String get obSelectTranslationTitle => 'অনুবাদ নির্বাচন করুন';

  @override
  String get obHadithCollections => 'হাদীস সংকলন (ঐচ্ছিক)';

  @override
  String get obHadithCollectionsDesc =>
      'ইমাম নববীর ৪০ হাদিস সবসময় অন্তর্ভুক্ত। এই বড় সংকলনগুলোর যেকোনোটি এখন ডাউনলোড করুন, বা পরে হাদিস অংশ থেকে।';

  @override
  String obSelectHadith(Object count) {
    return 'হাদিস সংকলন নির্বাচন করুন… ($count)';
  }

  @override
  String get obSelectHadithTitle => 'হাদীস সংগ্রহ নির্বাচন করুন';

  @override
  String get quranSearchHint => 'সূরা নাম বা সংখ্যা অনুসন্ধান করুন';

  @override
  String quranAyahsCount(Object count) {
    return '$countটি আয়াত';
  }

  @override
  String get quranMeccan => 'মক্কা';

  @override
  String get quranMedinan => 'মাদানি';

  @override
  String get aboutIntro =>
      'উইর্দ কুরআন, ইমাম নববীর ৪০ হাদিস ও দৈনিক দোয়া নিজের গতিতে মুখস্থ করার অফলাইন, বিজ্ঞাপনমুক্ত সঙ্গী — কোনো অ্যাকাউন্ট লাগে না।';

  @override
  String get aboutFoundation => 'আমাদের ভিত্তি';

  @override
  String get aboutFoundationBody =>
      'উইর্দ আহলুস সুন্নাহ ওয়াল জামাআহর বুঝ ও সালাফের মানহাজ অনুযায়ী বিষয়বস্তু উপস্থাপন করে — দলীয় পক্ষপাত ছাড়া, শুধু বিশুদ্ধ ও সূত্রযুক্ত উৎস থেকে।';

  @override
  String get aboutLicense => 'লাইসেন্স';

  @override
  String get aboutLicenseBody =>
      'উইর্দ একটি মুক্ত এবং ওপেন সোর্স সফটওয়্যার, যা GNU জেনারেল পাবলিক লাইসেন্স v3 (GPL-3.0) এর অধীনে লাইসেন্সপ্রাপ্ত।';

  @override
  String get aboutDataSourcesLink => 'তথ্য উৎস ও সম্পূর্ণ লাইসেন্স';

  @override
  String get aboutCredits => 'ক্রেডিট এবং স্বীকৃতি';

  @override
  String get searchHint => 'সূরা ও দোয়া অনুসন্ধান করুন';

  @override
  String get searchTypePrompt => 'আয়াত, হাদীস ও দোআ অনুসন্ধান করতে টাইপ করুন';

  @override
  String get searchSurahs => 'সূরা';

  @override
  String get citySearchHint => 'একটি শহর অনুসন্ধান করুন';

  @override
  String get cityCoordManually => 'ম্যানুয়ালি স্থানাঙ্ক লিখুন';

  @override
  String get cityEnterCoords => 'স্থানাঙ্ক লিখুন';

  @override
  String get cityLabelOptional => 'লেবেল (বিকল্প)';

  @override
  String get cityLatitude => 'অক্ষাংশ';

  @override
  String get cityLongitude => 'দ্রাঘিমাংশ';

  @override
  String get cityCustomLocation => 'কাস্টম অবস্থান';

  @override
  String get cityUseCoords => 'এই কোঅর্ডিনেট ব্যবহার করুন';

  @override
  String get locationCouldNotDetect => 'আপনার অবস্থান সনাক্ত করতে পারিনি।';

  @override
  String get locationNoCity =>
      'কোনো শহর নির্বাচিত নয় — 06:00/17:00 নির্ধারিত রিমাইন্ডার সময় ব্যবহার করা হচ্ছে।';

  @override
  String celebrationStreak(Object count) {
    return '$count-দিনের ধারা';
  }

  @override
  String get zakahCatMonetary => 'নগদ ও সঞ্চয়';

  @override
  String get zakahCatMonetaryBlurb =>
      'নগদ, ব্যাংক ব্যালেন্স এবং আপনার পাওনা টাকা';

  @override
  String get zakahCatMetals => 'সোনা ও রূপা';

  @override
  String get zakahCatMetalsBlurb => 'আপনার প্রবেশকৃত মূল্যে ওজন অনুযায়ী';

  @override
  String get zakahCatBusiness => 'ব্যবসায়িক সম্পদ';

  @override
  String get zakahCatBusinessBlurb => 'বিক্রির জন্য রাখা বাণিজ্যিক পণ্য / স্টক';

  @override
  String get zakahCatInvestments => 'বিনিয়োগ ও শেয়ার';

  @override
  String get zakahCatInvestmentsBlurb => 'ট্রেডিং বা দীর্ঘমেয়াদী আধিপত্য';

  @override
  String get zakahCatAgriculture => 'কৃষি';

  @override
  String get zakahCatAgricultureBlurb => 'ফসল ও ফলমূল (উশর, পণ্য হিসেবে)';

  @override
  String get zakahCatLivestock => 'গবাদি পশু';

  @override
  String get zakahCatLivestockBlurb =>
      'মুক্ত চারণভূমিতে থাকা উট, গরু, ভেড়া/ছাগল';

  @override
  String get zakahCatRikaz => 'রিকাজ';

  @override
  String get zakahCatRikazBlurb => 'গুপ্তধন / অপ্রত্যাশিত প্রাপ্ত সম্পদ (২০%)';

  @override
  String get zakahSetup => 'সেটআপ';

  @override
  String get zakahCurrency => 'মুদ্রা';

  @override
  String get zakahNisabBasis => 'নিসাব ভিত্তি';

  @override
  String get zakahSilverBasis => 'রুপা (৫৯৫ গ্রাম)';

  @override
  String get zakahGoldBasis => 'সোনা (৮৫ গ্রাম)';

  @override
  String get zakahGoldPrice => 'স্বর্ণের দাম / গ্রাম';

  @override
  String get zakahSilverPrice => 'রুপোর দাম / গ্রাম';

  @override
  String get zakahWhichApply => 'কোনটি আপনার ক্ষেত্রে প্রযোজ্য?';

  @override
  String get zakahReceivables => 'পাওনা (আপনার কাছে প্রাপ্য টাকা)';

  @override
  String get zakahDebtsDue => 'বর্তমানে পরিশোধযোগ্য ঋণ (বাদ দেওয়া)';

  @override
  String get zakahGoldGrams => 'স্বর্ণের মালিকানা (গ্রাম)';

  @override
  String get zakahSilverGrams => 'সিলভার (গ্রাম)';

  @override
  String get zakahTradeGoods => 'পণ্যের মূল্য';

  @override
  String get zakahInvestmentValue => 'যাকাতযোগ্য বিনিয়োগের মূল্য';

  @override
  String get zakahRainFed => 'বৃষ্টিতে নির্ভরশীল (১০%)';

  @override
  String get zakahIrrigated => 'সেচনির্ভর (৫%)';

  @override
  String get zakahHarvestWeight => 'ফসলের ওজন (কেজি)';

  @override
  String get zakahNumberAnimals => 'পশু সংখ্যা';

  @override
  String get zakahFindValue => 'আবিষ্কারের মূল্য';

  @override
  String get zakahCamels => 'উট';

  @override
  String get zakahCattle => 'গবাদি পশু';

  @override
  String get zakahSheepGoats => 'ভেড়া/ছাগল';

  @override
  String get zakahZakatableWealth => 'যাকাতযোগ্য সম্পদ';

  @override
  String get zakahNisabThreshold => 'নিসাবের সীমা';

  @override
  String get zakahMonetaryDue => 'আর্থিক যাকাত (২.৫%)';

  @override
  String get zakahBelowNisabNothing => 'নিসাবের নিচে — কিছু ওয়াজিব নয়';

  @override
  String get zakahAgricultureBelowNisab => 'কৃষি — নিসাবের নিচে';

  @override
  String get zakahLivestock => 'গবাদি পশু';

  @override
  String get zakahBelowNisab => 'নিসাবের নিচে';

  @override
  String get zakahLivestockDue => 'গবাদি পশুর যাকাত';

  @override
  String get zakahRikazDue => 'রিকাজ (২০%)';

  @override
  String get zakahSummary => 'সংক্ষিপ্ত বিবরণ';

  @override
  String get zakahSelectCategories =>
      'উপরের বিভাগগুলো নির্বাচন করুন এবং আপনার মান লিখুন।';

  @override
  String get prayerFajr => 'ফজর';

  @override
  String get prayerDhuhr => 'যোহর';

  @override
  String get prayerAsr => 'আসর';

  @override
  String get prayerMaghrib => 'মাগরিব';

  @override
  String get prayerIsha => 'এশা';

  @override
  String settingsPreviewError(Object error) {
    return 'পূর্বরূপ চালানো যায়নি: $error';
  }

  @override
  String settingsExportError(Object error) {
    return 'রপ্তানি ব্যর্থ হয়েছে: $error';
  }

  @override
  String settingsResetDone(Object label) {
    return '$label অগ্রগতি রিসেট করা হয়েছে।';
  }

  @override
  String settingsResetError(Object error) {
    return 'রিসেট ব্যর্থ হয়েছে: $error';
  }

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'অন্ধকার';

  @override
  String get themeAmoled => 'অ্যামোলেড';

  @override
  String get obPreparingPlan => 'আপনার পরিকল্পনা তৈরি হচ্ছে…';

  @override
  String get duaGroupDailyRoutine => 'দৈনন্দিন রুটিন';

  @override
  String get duaGroupPrayer => 'নামায ও মসজিদ';

  @override
  String get duaGroupMorningEveningSleep => 'সকাল, সন্ধ্যা এবং ঘুম';

  @override
  String get duaGroupDistressProtection => 'বিপদে এবং সুরক্ষা';

  @override
  String get duaGroupFoodSocialFamily => 'খাদ্য, পরিবার ও সামাজিক জীবন';

  @override
  String get duaGroupIllnessDeath => 'অসুস্থতা ও শোক';

  @override
  String get duaGroupTravelHajj => 'ভ্রমণ, হজ ও উমরাহ';

  @override
  String get duaGroupRemembranceNature => 'স্মৃতি ও প্রকৃতি';

  @override
  String duasOccasionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি উপলক্ষ',
      one: '১টি উপলক্ষ',
    );
    return '$_temp0';
  }

  @override
  String duasDuaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি দোয়া',
      one: '১টি দোয়া',
    );
    return '$_temp0';
  }

  @override
  String get hadithCollectionNawawi => 'নববী';

  @override
  String hadithNumbered(int number) {
    return 'হাদিস $number';
  }

  @override
  String get hadithNoteSahihayn =>
      'কুরআনের পর সবচেয়ে বিশুদ্ধ দুটি গ্রন্থের একটি। এর হাদিসগুলো সহীহ হিসেবে গৃহীত।';

  @override
  String get hadithNoteMuwatta =>
      'ইমাম মালিকের মুয়াত্তা — প্রাচীনতম সংকলনগুলোর একটি। দেখানো মান সংশ্লিষ্ট যাচাইকারীর।';

  @override
  String get hadithNoteSunan =>
      'বিভিন্ন মানের হাদিস সংবলিত সুনান সংকলন। প্রতিটি হাদিসের মান দেখানো আছে — নির্ভর করার আগে যঈফ বর্ণনা যাচাই করুন।';

  @override
  String get hadithNoteGeneric =>
      'উৎসে মান দেওয়া থাকলে প্রতিটি হাদিসের সাথে তা দেখানো হয়।';

  @override
  String durationMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '১ মিনিট',
    );
    return '$_temp0';
  }

  @override
  String durationHr(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ঘণ্টা',
      one: '১ ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String durationHrMin(int hours, int minutes) {
    return '$hours ঘণ্টা $minutes মিনিট';
  }

  @override
  String get durationLessThanDay => 'এক দিনের কম';

  @override
  String durationDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '১ দিন',
    );
    return '$_temp0';
  }

  @override
  String durationWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সপ্তাহ',
      one: '১ সপ্তাহ',
    );
    return '$_temp0';
  }

  @override
  String durationAboutMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রায় $count মাস',
      one: 'প্রায় ১ মাস',
    );
    return '$_temp0';
  }

  @override
  String durationYearsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বছর',
      one: '১ বছর',
    );
    return '$_temp0';
  }

  @override
  String durationMonthsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মাস',
      one: '১ মাস',
    );
    return '$_temp0';
  }

  @override
  String durationAbout(String value) {
    return 'প্রায় $value';
  }

  @override
  String durationAboutTwo(String first, String second) {
    return 'প্রায় $first, $second';
  }

  @override
  String get tourStep1Title => 'পাঁচটা ট্যাব, আর একটা ষষ্ঠ';

  @override
  String get tourStep1Body =>
      'হোম, কুরআন, অন্বেষণ, দোয়া ও আরও নিচের বারে রয়েছে। কিনারের ঠিক পাশেই আল-মানহাজ দেখতে বারটি চেপে ধরে পাশে সোয়াইপ করুন।';

  @override
  String get tourStep2Title => 'যে কোন জায়গায় শুনুন';

  @override
  String get tourStep2Body =>
      'আপনি যখন কোরআন অডিও বাজান, তখন একটি মিনি প্লেয়ার ট্যাবের উপরে ডক করে, যাতে আপনি দুয়া, এক্সপ্লোর, বা অন্য কোথাও ব্রাউজ করার সময় শুনতে পারেন।';

  @override
  String get tourStep3Title => 'কোথায় কী আছে';

  @override
  String get tourStep3Body =>
      'কুরআন, হাদিস ও দোয়া «পড়ুন» ট্যাবে রয়েছে। কিবলা, যাকাত, তাসবিহ ও জ্ঞান ভান্ডার «অন্বেষণ»-এ রয়েছে।';

  @override
  String get referenceLabel => 'রেফারেন্সঃ';

  @override
  String zakahMetalPriceLabel(String code) {
    return 'প্রতি গ্রাম ধাতুর মূল্য ($code), ম্যানুয়ালি প্রবেশ করানো হয়েছে';
  }

  @override
  String get zakahGeneralNote =>
      'নিসাব পরিমাণ সম্পদে এক চন্দ্রবছর (হাওল) পূর্ণ হলে যাকাত ফরজ হয়। এখানকার হিসাব পরিকল্পনা করার জন্য আনুমানিক — আপনার নির্দিষ্ট অবস্থার জন্য নির্ভরযোগ্য আলেমের পরামর্শ নিন।';

  @override
  String get sessionTapNextWord => 'পরের শব্দে চাপ দিন';

  @override
  String get sessionFillBlank => 'ফাঁকা জায়গা পূরণ করুন';

  @override
  String get sessionRecallFirstLetters =>
      'এই প্রথম অক্ষরগুলো থেকে আয়াতটি মনে করুন';

  @override
  String get sessionShowFullText => 'সম্পূর্ণ পাঠ্য দেখান';

  @override
  String get sessionDragOrder => 'আয়াতগুলোকে সঠিক ক্রম অনুসারে টেনে আনুন';

  @override
  String get sessionNotQuite => 'হয়নি — আবার চেষ্টা করুন';

  @override
  String get sessionCheckOrder => 'ক্রম পরীক্ষা করুন';

  @override
  String sessionStepOf(int current, int total) {
    return '$total এর মধ্যে $current ধাপ';
  }

  @override
  String get sessionReveal => 'দেখান';

  @override
  String get sessionRecallThenReveal => 'মুখস্থ থেকে বলুন, তারপর মেলাতে দেখান।';

  @override
  String get gradeAgain => 'আবার';

  @override
  String get gradeHard => 'কঠিন';

  @override
  String get gradeGood => 'ভালো';

  @override
  String get gradeEasy => 'সহজ';

  @override
  String sessionAchievementUnlocked(String names) {
    return 'অর্জন: $names';
  }

  @override
  String commonFailedToLoad(String error) {
    return 'লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get updateCheck => 'আপডেটগুলি পরীক্ষা করুন';

  @override
  String get updateChecking => 'আপডেট খুঁজছি...';

  @override
  String get updateAvailableTitle => 'আপডেট উপলব্ধ';

  @override
  String updateAvailableBanner(String version) {
    return 'Wird $version উপলব্ধ';
  }

  @override
  String get updateNow => 'এখনই আপডেট করুন';

  @override
  String get updateLater => 'পরে';

  @override
  String get updateUpToDate => 'আপনি সর্বশেষ সংস্করণে আছেন';

  @override
  String get updateDownloading => 'আপডেট ডাউনলোড করছি...';

  @override
  String get quranMarkMemorized => 'মুখস্থ হিসেবে চিহ্নিত করুন';

  @override
  String get quranMarkMemorizedBody =>
      'এই সম্পূর্ণ সূরাটি ইতিমধ্যে মুখস্থ হিসেবে চিহ্নিত করবেন? এটি নতুন হিসেবে না দেখিয়ে দীর্ঘমেয়াদী পুনরালোচনার জন্য নির্ধারিত হবে।';

  @override
  String get quranMarkMemorizedConfirm => 'মুখস্থ চিহ্নিত করুন';

  @override
  String get quranMarkedForRevision =>
      'দীর্ঘমেয়াদী পুনরালোচনায় যোগ করা হয়েছে';

  @override
  String get planIncludeHadith => 'হাদিস অন্তর্ভুক্ত করুন';

  @override
  String get planIncludeDuas => 'দোয়া ও যিকির অন্তর্ভুক্ত করুন';

  @override
  String get settingsUseManualTimes => 'নামাজের সময় ম্যানুয়ালি সেট করুন';

  @override
  String get settingsPlayingAdhan => 'আজান বাজছে…';

  @override
  String get adhanCallTitle => 'নামাজের সময়';

  @override
  String adhanCallFor(String salah) {
    return '$salah-এর সময়';
  }

  @override
  String get adhanTapToSilence => 'থামাতে যেকোনো জায়গায় চাপ দিন';

  @override
  String get quranMarkJuzMemorized => 'একটি জুজ মুখস্থ হিসেবে চিহ্নিত করুন';

  @override
  String get searchNoResults => 'কোনো ফলাফল নেই';

  @override
  String get searchHintAll => 'আয়াত, হাদিস ও দোয়া খুঁজুন…';

  @override
  String get searchNames => 'আল্লাহর ৯৯ নাম';

  @override
  String notifAdhanTitle(String salah) {
    return '$salah — নামাজের সময়';
  }

  @override
  String notifAdhanBody(String salah) {
    return '$salah-এর সময় হয়েছে।';
  }

  @override
  String get notifDailyTitle => 'আজকের হিফজ';

  @override
  String get notifDailyBody =>
      'ধারাবাহিকতা বজায় রাখুন — আজকের অংশের জন্য Wird খুলুন।';

  @override
  String get notifMorningBody => 'দিনের শুরুতে কয়েক মিনিট জিকির।';

  @override
  String get notifEveningBody => 'দিন শেষ হওয়ার আগে কয়েক মিনিট জিকির।';

  @override
  String get notifStreakTitle => 'ধারাবাহিকতা ঝুঁকিতে';

  @override
  String notifStreakBody(int days) {
    return 'আপনার $days দিনের ধারাবাহিকতা রাখতে ২ ঘণ্টা বাকি।';
  }

  @override
  String get notifStreakBodyNone => 'আজকের অংশ ভুলবেন না।';

  @override
  String get tasbihCustom => 'নিজস্ব';

  @override
  String get tasbihRecent => 'সাম্প্রতিক সেশন';

  @override
  String get tasbihNoSessions => 'এখনো কোনো সেশন নেই';

  @override
  String get tasbihCustomTitle => 'নিজস্ব জিকির ও লক্ষ্য';

  @override
  String get tasbihCustomName => 'জিকির (যেমন দরুদ, সুবহানাল্লাহ)';

  @override
  String get tasbihCustomTarget => 'লক্ষ্য সংখ্যা';

  @override
  String get audioErrorOffline => 'অডিওর জন্য ইন্টারনেট সংযোগ নেই।';

  @override
  String get audioErrorGeneric =>
      'অডিও চালানো যায়নি। সংযোগ দেখুন বা অন্য কারি বেছে নিন।';

  @override
  String get notFoundTitle => 'এই পেজটি নেই';

  @override
  String get notFoundBody => 'লিংকটি পুরোনো বা ভুল লেখা হতে পারে।';

  @override
  String get notFoundHome => 'হোমে ফিরে যান';

  @override
  String get backupMonthlySaved => 'মাসিক ব্যাকআপ এই ডিভাইসে সংরক্ষিত হয়েছে';

  @override
  String downloadsCount(int done, int total) {
    return '$totalটির মধ্যে $doneটি সূরা ডাউনলোড হয়েছে';
  }

  @override
  String downloadsSize(String size) {
    return 'আনুমানিক আকার: $size';
  }

  @override
  String get progressJuz => 'পারা';

  @override
  String storageTitle(String mb) {
    return 'প্রায় $mb MB ডাউনলোড করবেন?';
  }

  @override
  String get storageBodyUnknown =>
      'এই ব্রাউজার ট্যাব ডাউনলোড নিজের জায়গায় রাখে, জায়গা কমে গেলে ব্রাউজার তা মুছে দিতে পারে।';

  @override
  String storageBody(String used, String quota) {
    return 'এই ব্রাউজার ট্যাব তার $quota MB স্টোরেজের মধ্যে $used MB ইতিমধ্যে ব্যবহার করছে। জায়গা কমে গেলে ব্রাউজার এই স্টোরেজ মুছে ফেলতে পারে — চালিয়ে যাবেন?';
  }

  @override
  String get a11yHiddenWord => 'লুকানো শব্দ। দেখতে চাপ দিন।';

  @override
  String get a11yTasbihCounter => 'গুনতে চাপ দিন';

  @override
  String get hadithNameBukhari => 'সহীহ আল-বুখারী';

  @override
  String get hadithNameMuslim => 'সহীহ মুসলিম';

  @override
  String get hadithNameAbudawud => 'সুনানে আবু দাউদ';

  @override
  String get hadithNameTirmidhi => 'জামে আত-তিরমিযী';

  @override
  String get hadithNameNasai => 'সুনানে নাসাঈ';

  @override
  String get hadithNameIbnmajah => 'সুনানে ইবনে মাজাহ';

  @override
  String get hadithNameMalik => 'মুয়াত্তা মালিক';

  @override
  String get hadithDescBukhari =>
      'কুরআনের পর সবচেয়ে বিশুদ্ধ গ্রন্থ, সংকলন করেছেন ইমাম মুহাম্মাদ আল-বুখারী।';

  @override
  String get hadithDescMuslim =>
      'হাদীসের দ্বিতীয় সর্বাধিক বিশুদ্ধ সংকলন, সংকলন করেছেন ইমাম মুসলিম ইবনুল হাজ্জাজ।';

  @override
  String get hadithDescAbudawud =>
      'মূলত আহকাম (ফিকহ) বিষয়ক হাদীস, সংকলন করেছেন আবু দাউদ আস-সিজিস্তানী।';

  @override
  String get hadithDescTirmidhi =>
      'প্রতিটি হাদীসের মান (সহীহ, হাসান, যঈফ) উল্লেখের জন্য পরিচিত, সংকলন করেছেন ইমাম তিরমিযী।';

  @override
  String get hadithDescNasai =>
      'বিশুদ্ধতার কঠোর শর্তের জন্য পরিচিত, সংকলন করেছেন ইমাম নাসাঈ।';

  @override
  String get hadithDescIbnmajah =>
      'ছয়টি প্রধান গ্রন্থের ষষ্ঠটি, সংকলন করেছেন ইবনে মাজাহ আল-কাযভীনী।';

  @override
  String get hadithDescMalik =>
      'হাদীস ও আহকামের প্রাচীনতম সংকলনগুলোর একটি, ইমাম মালিক ইবনে আনাস রচিত।';

  @override
  String get gradeSahih => 'সহীহ';

  @override
  String get gradeHasan => 'হাসান';

  @override
  String get gradeDaif => 'যঈফ';

  @override
  String get gradeMawdu => 'মাওযূ';

  @override
  String get gradeUngraded => 'মান উল্লেখ নেই';

  @override
  String get gradeCautionDaif =>
      'দুর্বল বর্ণনা — বিধান বা আকীদার ক্ষেত্রে এর উপর নির্ভর করবেন না।';

  @override
  String get gradeCautionMawdu =>
      'জাল বলে চিহ্নিত — এটি নবী ﷺ-এর দিকে সম্পৃক্ত করা যাবে না।';

  @override
  String get gradeCautionUngraded =>
      'উৎসে মান উল্লেখ নেই — আমল করার আগে যাচাই করুন।';

  @override
  String get hadithOtherNarrations => 'অন্যান্য বর্ণনা';

  @override
  String hadithNarratedBy(String name) {
    return 'বর্ণনাকারী: $name';
  }

  @override
  String get hadithUnderstand => 'বুঝুন';

  @override
  String get commonBookmark => 'বুকমার্ক';

  @override
  String hadithGetLanguageText(String language) {
    return '$language পাঠ নিন';
  }

  @override
  String get hadithEnglishOnlyNote =>
      'হাদিসের অনুবাদ আপাতত ইংরেজিতে — এই ভাষায় এখনো যাচাইকৃত অনুবাদ নেই।';

  @override
  String get hadithDownloadFailed =>
      'ডাউনলোড ব্যর্থ হয়েছে। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get shareAsImage => 'ছবি শেয়ার করুন';

  @override
  String get shareAsText => 'লেখা শেয়ার করুন';

  @override
  String get hijriMonth1 => 'মুহাররম';

  @override
  String get hijriMonth2 => 'সফর';

  @override
  String get hijriMonth3 => 'রবিউল আউয়াল';

  @override
  String get hijriMonth4 => 'রবিউস সানি';

  @override
  String get hijriMonth5 => 'জমাদিউল আউয়াল';

  @override
  String get hijriMonth6 => 'জমাদিউস সানি';

  @override
  String get hijriMonth7 => 'রজব';

  @override
  String get hijriMonth8 => 'শাবান';

  @override
  String get hijriMonth9 => 'রমজান';

  @override
  String get hijriMonth10 => 'শাওয়াল';

  @override
  String get hijriMonth11 => 'জিলকদ';

  @override
  String get hijriMonth12 => 'জিলহজ্জ';

  @override
  String hijriDate(String day, String month, String year) {
    return '$day $month $year হি.';
  }

  @override
  String get settingsHijriDate => 'হিজরি তারিখ দেখান';

  @override
  String settingsHijriAdjust(String days) {
    return 'হিজরি তারিখ সমন্বয়: $days দিন';
  }

  @override
  String get settingsCrashReports => 'বেনামী ক্র্যাশ রিপোর্ট পাঠান';

  @override
  String get settingsCrashReportsDesc =>
      'শুধু ত্রুটি ও অ্যাপের সংস্করণ — আপনার বা আপনি কী পড়েন সে সম্পর্কে কিছু নয়। আপনি চালু না করলে বন্ধ থাকবে।';

  @override
  String get khatmahTitle => 'খতম পরিকল্পনা';

  @override
  String get khatmahDesc =>
      'আপনার বেছে নেওয়া তারিখের মধ্যে পুরো কুরআন পড়ুন, প্রতিদিন এক অংশ।';

  @override
  String khatmahDays(int days) {
    return '$days দিন';
  }

  @override
  String khatmahFinishBy(String date) {
    return '$date-এর মধ্যে শেষ';
  }

  @override
  String get khatmahPickDate => 'শেষ করার তারিখ বেছে নিন';

  @override
  String get khatmahStart => 'পরিকল্পনা শুরু করুন';

  @override
  String khatmahDayOf(int day, int days) {
    return 'দিন $day / $days';
  }

  @override
  String khatmahRange(String from, String to) {
    return '$from থেকে $to';
  }

  @override
  String get khatmahShare => 'পরিকল্পনার লিংক শেয়ার করুন';

  @override
  String khatmahShareText(int days, String date) {
    return '$date থেকে শুরু করে $days দিনে পুরো কুরআন পড়তে আমার সাথে যোগ দিন:';
  }

  @override
  String get khatmahJoinTitle => 'এই পরিকল্পনায় যোগ দেবেন?';

  @override
  String khatmahJoinBody(int days, String date) {
    return 'পুরো কুরআন $days দিনে, $date থেকে শুরু।';
  }

  @override
  String get khatmahJoin => 'যোগ দিন';

  @override
  String get khatmahStop => 'পরিকল্পনা বন্ধ করুন';

  @override
  String get khatmahMarkDone => 'পড়া হয়েছে';

  @override
  String khatmahStartsOn(String date) {
    return '$date তারিখে শুরু';
  }

  @override
  String get khatmahFinished => 'পরিকল্পনা সম্পন্ন — আল্লাহ কবুল করুন।';

  @override
  String khatmahDayN(int day) {
    return 'দিন $day';
  }

  @override
  String get libDiscAqeedah => 'আকীদা';

  @override
  String get libDiscTafsir => 'তাফসীর';

  @override
  String get libDiscHadith => 'হাদীস';

  @override
  String get libDiscFiqh => 'ফিকহ';

  @override
  String get libDiscSeerah => 'সীরাত';

  @override
  String get libDiscAdab => 'আদব ও আখলাক';

  @override
  String get libDiscDawah => 'দাওয়াহ';

  @override
  String get libDiscArabic => 'আরবি ভাষা';

  @override
  String hadithGradedBy(Object name) {
    return '$name-এর মান নির্ধারণ';
  }

  @override
  String hadithOtherGrades(Object list) {
    return 'অন্যান্য আলেম: $list';
  }

  @override
  String get bookmarksTitle => 'বুকমার্ক';

  @override
  String get bookmarksDesc => 'আপনার সংরক্ষিত আয়াত ও হাদিস';

  @override
  String get bookmarksEmpty =>
      'এখনো কোনো বুকমার্ক নেই। কোনো আয়াত বা হাদিসে বুকমার্ক আইকনে চাপ দিন, এখানে সংরক্ষিত হবে।';

  @override
  String get navRead => 'পড়ুন';

  @override
  String get readHubQuranDesc => '১১৪টি সূরা, রিডার ও তিলাওয়াত';

  @override
  String get readHubHadithDesc => 'নববী ৪০ ও সাতটি সংকলন';

  @override
  String get readHubDuasDesc => 'হিসনুল মুসলিম, সকাল ও সন্ধ্যার যিকির';

  @override
  String get sessionStageLearn => 'শিখুন';

  @override
  String get sessionStageRecall => 'স্মরণ করুন';

  @override
  String get sessionStageTest => 'যাচাই করুন';

  @override
  String get flowGradeHint =>
      '«আরও অনুশীলন» এটি দ্রুত ফিরিয়ে আনে, «মুখস্থ হয়েছে» বিরতি বাড়ায়।';

  @override
  String get brandTagline => 'শিখুন · মুখস্থ করুন · এগিয়ে যান';

  @override
  String get dataSourcesIntro =>
      'উইর্দ কুরআন, হাদিস ও দোয়ার পাঠ কেবল এই উৎসগুলো থেকে, কোনো পরিবর্তন ছাড়াই দেখায়। কোনো উৎসের সাইট খুলতে সেটিতে চাপ দিন।';

  @override
  String get dataSourcesRecitation => 'তিলাওয়াত অডিও';

  @override
  String get dataSourcesFonts => 'ফন্ট ও শব্দ';

  @override
  String get paletteEvergreen => 'চিরসবুজ ও আইভরি';

  @override
  String get paletteClassic => 'ক্লাসিক পান্না ও সোনালি';

  @override
  String get paletteForest => 'গভীর বন ও পিতল';

  @override
  String get paletteJade => 'জেড ও শ্যাম্পেন';

  @override
  String get paletteMidnightEmerald => 'মধ্যরাতের পান্না';

  @override
  String get paletteSage => 'সেজ ও কাগজ';

  @override
  String get paletteTeal => 'সমুদ্র টিল';

  @override
  String get paletteSapphire => 'রাজকীয় নীলকান্ত ও সোনালি';

  @override
  String get paletteSand => 'মরুভূমির বালি';

  @override
  String get paletteRuby => 'উসমানি রুবি ও গোলাপি সোনা';

  @override
  String get palettePlum => 'গোধূলি প্লাম';

  @override
  String get readerLineSpacing => 'লাইনের ব্যবধান';

  @override
  String get dataSourcesYourContent => 'এই ডিভাইসে';

  @override
  String get dataSourcesAppVersion => 'অ্যাপ সংস্করণ';

  @override
  String get dataSourcesNoChange =>
      'প্রতিটি সংস্করণ হুবহু প্রকাশিত রূপে দেখানো হয়। হাদিসের মান উৎসে উল্লেখিত আলেমদের দেওয়া।';

  @override
  String get commonUndo => 'পূর্বাবস্থা';

  @override
  String adhkarCounterLabel(Object count, Object total) {
    return '$totalটির মধ্যে $countটি গোনা হয়েছে। গুনতে চাপ দিন।';
  }

  @override
  String get commonPause => 'বিরতি';

  @override
  String get commonPlay => 'চালান';

  @override
  String get commonPrevious => 'আগের';

  @override
  String get achFirstAyah => 'প্রথম পদক্ষেপ';

  @override
  String get achFirstSurah => 'একটি পূর্ণ সূরা';

  @override
  String achJuz(Object n) {
    return 'পারা $n সম্পূর্ণ';
  }

  @override
  String achHadith(Object n) {
    return '$nটি হাদিস';
  }

  @override
  String achDuas(Object n) {
    return '$nটি দোয়া';
  }

  @override
  String achStreak(Object n) {
    return '$n দিনের ধারাবাহিকতা';
  }

  @override
  String get achEarlyBird => 'ভোরের পাখি';

  @override
  String get achNightOwl => 'রাতজাগা';

  @override
  String get achAdhkar7 => 'যিকিরে নিয়মিত';

  @override
  String get achPlanComplete => 'পরিকল্পনা সম্পূর্ণ';

  @override
  String get hadithArabicMissing => 'এই বর্ণনার আরবি পাঠ উৎসে নেই।';

  @override
  String get hadithTranslationMissing => 'উৎসে এই বর্ণনার অনুবাদ নেই।';

  @override
  String get hadithShownInEnglish =>
      'উৎসে আপনার ভাষায় নেই — ইংরেজিতে দেখানো হয়েছে।';

  @override
  String get bookNotDownloaded =>
      'এই বইটি ডাউনলোড করা হয়নি। আগে লাইব্রেরি থেকে ডাউনলোড করুন, তারপর এখানে খুলুন।';

  @override
  String get epubNoChapters => 'এই বইয়ে কোনো অধ্যায় নেই।';

  @override
  String get epubContents => 'সূচিপত্র';

  @override
  String planSaveError(Object error) {
    return 'পরিকল্পনা সংরক্ষণ করা যায়নি: $error';
  }

  @override
  String locationSetTo(Object name) {
    return 'অবস্থান নির্ধারিত: $name।';
  }

  @override
  String hadithCitedAs(Object n) {
    return 'প্রচলিত নম্বর: $n';
  }

  @override
  String get achDescFirstAyah => 'আয়াতের প্রথম অংশ মুখস্থ করুন।';

  @override
  String get achDescFirstSurah => 'একটি পূর্ণ সূরা মুখস্থ করুন।';

  @override
  String achDescJuz(Object n) {
    return 'পারা $n পুরোটা মুখস্থ করুন।';
  }

  @override
  String achDescHadith(Object n) {
    return 'ইমাম নববীর ৪০ হাদিসের $nটি মুখস্থ করুন।';
  }

  @override
  String achDescDuas(Object n) {
    return '$nটি দোয়া মুখস্থ করুন।';
  }

  @override
  String achDescStreak(Object n) {
    return '$n দিনের ধারাবাহিকতা রাখুন।';
  }

  @override
  String get achDescEarlyBird => 'ফজরের আগে একটি উইর্দ সম্পন্ন করুন।';

  @override
  String get achDescNightOwl => 'গভীর রাতে একটি উইর্দ সম্পন্ন করুন।';

  @override
  String get achDescAdhkar7 => 'টানা ৭ দিন সকালের যিকির সম্পন্ন করুন।';

  @override
  String get achDescPlanComplete => 'আপনার পরিকল্পনার সবকিছু মুখস্থ করুন।';

  @override
  String epubChapterN(Object n) {
    return 'অধ্যায় $n';
  }

  @override
  String get todayDoMore => 'আরও একটু শিখুন';

  @override
  String get toneDefaultSound => 'সাধারণ শব্দ';

  @override
  String get toneAdhan => 'আযান';

  @override
  String get qiblaAligned => 'আপনি কিবলার দিকে মুখ করে আছেন';

  @override
  String get qiblaCalibrate =>
      'কম্পাস ক্যালিব্রেট করা দরকার: ধাতু ও চুম্বক থেকে দূরে ফোনটি কয়েকবার ৮-এর আকারে ঘোরান।';

  @override
  String get qiblaBasicCompass =>
      'সাধারণ কম্পাস মোড: ফোনটি সমতলে রাখুন। দিক কয়েক ডিগ্রি এদিক-ওদিক হতে পারে।';

  @override
  String get gradeAgainHint => 'মনে পড়েনি';

  @override
  String get gradeHardHint => 'কষ্ট করে মনে পড়েছে';

  @override
  String get gradeGoodHint => 'ঠিকভাবে মনে পড়েছে';

  @override
  String get gradeEasyHint => 'একদম সহজে';

  @override
  String get gradeNextToday => 'আজ আবার';

  @override
  String gradeNextDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন পরে',
      one: '১ দিন পরে',
    );
    return '$_temp0';
  }

  @override
  String tasbihSource(Object ref) {
    return 'সূত্র: $ref';
  }

  @override
  String get tasbihPersonalTarget =>
      'ব্যক্তিগত লক্ষ্য, সুন্নাহয় বর্ণিত সংখ্যা নয়';

  @override
  String get settingsHaptics => 'স্পর্শে হালকা কম্পন';

  @override
  String get settingsSounds => 'মৃদু শব্দ';

  @override
  String get settingsSoundsDesc =>
      'তাসবিহে হালকা টিক আর শেষ হলে ছোট একটি সুর। কুরআন তিলাওয়াতের সময় কখনো বাজে না।';

  @override
  String commonShowAll(int count) {
    return 'সব দেখুন ($count)';
  }

  @override
  String get commonShowLess => 'কম দেখান';

  @override
  String get commonJuzWord => 'পারা';

  @override
  String get tasbihGenericDhikr => 'যিকির';

  @override
  String get bookOpenTabFailed =>
      'বইটি খোলা যায়নি। ব্রাউজার হয়তো নতুন ট্যাব আটকে দিয়েছে।';

  @override
  String nowPlayingSurahAyah(int surah, int ayah) {
    return 'সূরা $surah · আয়াত $ayah';
  }

  @override
  String get shababTitle => 'শাবাব উস সুন্নাহ';

  @override
  String get shababSubtitle => 'পাঠ ও সিরিজ';

  @override
  String get shababSeries => 'সিরিজ';

  @override
  String get shababLatest => 'আরও পাঠ';

  @override
  String get shababWatch => 'ইউটিউবে দেখুন';

  @override
  String get shababOpenChannel => 'চ্যানেল খুলুন';

  @override
  String get shababDraft =>
      'প্রাথমিক তালিকা। শাবাব উস সুন্নাহর সাথে নিশ্চিত করা হচ্ছে।';

  @override
  String shababLessonCount(int count) {
    return '$countটি পাঠ';
  }

  @override
  String get shababTopicPrayer => 'নামাজ';

  @override
  String get shababTopicAqeedah => 'আকীদা';

  @override
  String get shababTopicQuran => 'কুরআন';

  @override
  String get shababTopicHadith => 'হাদিস';

  @override
  String get shababTopicCharacter => 'অন্তর ও চরিত্র';

  @override
  String get shababTopicRamadan => 'রমজান ও যাকাত';

  @override
  String get shababTopicGeneral => 'সাধারণ';

  @override
  String get recitationTitle => 'আমার তিলাওয়াত যাচাই করুন (বেটা)';

  @override
  String get recitationIntro =>
      'মুখস্থ থেকে তিলাওয়াত করুন। উইর্দ আপনার ফোনেই শোনে এবং বাদ পড়া বা অতিরিক্ত শব্দ চিহ্নিত করে। এটি তাজবীদ যাচাই করে না, আর রেকর্ডিং আপনার ফোনের বাইরে যায় না।';

  @override
  String get recitationDownload => 'স্পিচ মডেল ডাউনলোড করুন (৭৮ MB)';

  @override
  String get recitationStart => 'তিলাওয়াত শুরু করুন';

  @override
  String get recitationStop => 'শেষ';

  @override
  String get recitationListening => 'শুনছে…';

  @override
  String get recitationWorking => 'যাচাই হচ্ছে…';

  @override
  String recitationScore(int percent) {
    return '$percent% শব্দ শোনা গেছে';
  }

  @override
  String get recitationLegend => 'ধূসর: বাদ পড়েছে। লাল: পাঠে নেই।';

  @override
  String get recitationNoMic => 'এর জন্য উইর্দের মাইক্রোফোন দরকার।';

  @override
  String get recitationFailed => 'যাচাই করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get commonTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get updateFailedNetwork =>
      'ডাউনলোড থেমে গেছে। সংযোগ দেখে আবার চেষ্টা করুন; যেখানে থেমেছিল সেখান থেকে চলবে।';

  @override
  String get updateFailedCorrupt =>
      'ডাউনলোড করা আপডেটটি নষ্ট ছিল, তাই মুছে ফেলা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get updateFailedIdentity =>
      'এই আপডেট ফাইলটি ইনস্টল করা অ্যাপের সাথে মেলে না, তাই ইনস্টল করা হয়নি। আপনার ডেটা নিরাপদ।';

  @override
  String get recitationPrivacy =>
      'এই ফোনেই থাকে। কিছুই সংরক্ষণ বা পাঠানো হয় না।';

  @override
  String get recitationWaiting => 'শুনছে… প্রস্তুত হলে শুরু করুন';

  @override
  String get recitationPausedHint => 'সময় নিন — প্রস্তুত হলে চালিয়ে যান';

  @override
  String get recitationPause => 'বিরতি';

  @override
  String get recitationResume => 'আবার শুরু';

  @override
  String get recitationFinish => 'শেষ';

  @override
  String get recitationRetry => 'আবার চেষ্টা';

  @override
  String get recitationHearCorrect => 'তিলাওয়াত শুনুন';

  @override
  String get recitationWaitLabel => 'এতক্ষণ থামলে শেষ';

  @override
  String recitationSeconds(String s) {
    return '$s সে.';
  }

  @override
  String recitationResult(int correct, int total) {
    return '$totalটির মধ্যে $correctটি শব্দ লেখা অনুযায়ী';
  }

  @override
  String recitationUncertain(int n) {
    return '$nটি নির্ভরযোগ্যভাবে যাচাই করা যায়নি';
  }

  @override
  String get recitationNothingHeard =>
      'কোনো তিলাওয়াত শোনা যায়নি। মাইক দেখে আবার চেষ্টা করুন।';

  @override
  String get recitationKeyMissed => 'শোনা যায়নি';

  @override
  String get recitationKeyPossible => 'সম্ভাব্য ভুল — শুনে আবার পড়ুন';

  @override
  String get recitationKeyUnsure => 'যাচাই করা যায়নি';

  @override
  String get recitationKeyExtra => 'অতিরিক্ত বা পুনরাবৃত্ত';

  @override
  String get recitationTeacherNote =>
      'এটি অনুশীলনের সহায়ক। তাজবীদ যাচাইয়ের জন্য যোগ্য শিক্ষককে শোনান।';

  @override
  String get tajweedSheetTitle => 'এই আয়াতে তাজবীদ';

  @override
  String get tajweedPendingReview =>
      'নিয়মগুলোর ব্যাখ্যা এখনো যোগ্য শিক্ষকের পর্যালোচনার অপেক্ষায়। রঙগুলো পাঠের নিয়ম দেখায়, আপনার তিলাওয়াত যাচাই করে না।';

  @override
  String get shababContinueWatching => 'দেখা চালিয়ে যান';

  @override
  String get shababSaved => 'সংরক্ষিত';

  @override
  String get shababSave => 'সংরক্ষণ';

  @override
  String get shababUnsave => 'সংরক্ষিত ✓';

  @override
  String get shababNotes => 'আমার নোট';

  @override
  String get shababNoteHint => 'নোট লিখুন। বর্তমান সময় যোগ করতে ঘড়িতে চাপুন।';

  @override
  String get shababAddTime => 'বর্তমান সময় যোগ করুন';

  @override
  String get shababUnavailable =>
      'ভিডিওটি এখন চালানো যাচ্ছে না। সংযোগ দেখুন বা পরে চেষ্টা করুন।';

  @override
  String get shababRestricted =>
      'এই ভিডিও উইর্দ-এর ভেতরে নেই। ইউটিউবে দেখতে পারেন।';

  @override
  String get shababSearchHint => 'পাঠ খুঁজুন';

  @override
  String get shababNext => 'পরের পাঠ';

  @override
  String get planNewPerDay => 'প্রতিদিন নতুন অংশ';

  @override
  String get planNewPerDayHint =>
      'প্রতিটি অংশ আলাদাভাবে ঠিক করুন। «স্বয়ংক্রিয়» আপনার দৈনিক সময়ের সাথে মানায়। «বিরতি» দিলে সেই অংশে নতুন পড়া থামে, পুনরাবৃত্তি চলে।';

  @override
  String get planCapAuto => 'স্বয়ংক্রিয়';

  @override
  String get planCapPaused => 'বিরতি';

  @override
  String get trackSection => 'অংশ অনুযায়ী';

  @override
  String get trackMastered => 'মুখস্থ';

  @override
  String get trackLearning => 'শিখছেন';

  @override
  String get trackNotStarted => 'শুরু হয়নি';

  @override
  String get trackDueToday => 'আজ পুনরাবৃত্তি';

  @override
  String trackRetention(int percent) {
    return 'এক সপ্তাহ বা বেশি পরে মনে ছিল: $percent%';
  }

  @override
  String get trackRetentionNone => 'দীর্ঘমেয়াদি স্মরণ: এখনো মাপা হয়নি';

  @override
  String get trackNext7 => 'আগামী ৭ দিনের পুনরাবৃত্তি';

  @override
  String get adviceRevisionFirst =>
      'আজ আগে পুনরাবৃত্তি: সময়ের চেয়ে বেশি বাকি আছে।';

  @override
  String get adviceConsolidate =>
      'সম্প্রতি মনে রাখা দুর্বল ছিল, তাই স্থির হওয়া পর্যন্ত নতুন কম।';

  @override
  String get adviceWelcomeBack =>
      'ফিরে আসায় স্বাগতম। আজ হালকা শুরু, যাতে সহজে আবার শুরু করতে পারেন।';

  @override
  String get adviceReadyForNew =>
      'মনে রাখা ভালো হচ্ছে — নতুন পড়ার জন্য ভালো দিন।';

  @override
  String get adviceTargeted =>
      'একটি অংশ কঠিন ছিল; এটি তাড়াতাড়ি ও ছোট ভাগে ফিরে আসবে।';

  @override
  String get adviceMaintenance =>
      'সব সম্পন্ন। মুখস্থ তাজা রাখুন বা নতুন কিছু যোগ করুন।';

  @override
  String get adviceWhy => 'কেন এই পরিকল্পনা';

  @override
  String get curTitle => 'তৈরি পরিকল্পনা দিয়ে শুরু করুন';

  @override
  String get curHint =>
      'নিচের পছন্দগুলো পূরণ করে। সংরক্ষণের আগে যেকোনো কিছু বদলাতে পারেন; আপনার ইতিহাস থাকবে।';

  @override
  String get curJuzAmma => 'আম্মা পারা';

  @override
  String get curShortSurahs => 'ফাতিহা ও ছোট সূরা';

  @override
  String get curQuranHadith => 'আম্মা পারা + চল্লিশ হাদীস';

  @override
  String get curDailyDuas => 'দৈনন্দিন দোয়া আগে';

  @override
  String get curWholeQuran => 'পুরো কুরআন, স্থির গতিতে';

  @override
  String get planChooseHadith => 'হাদিস বাছাই করুন';

  @override
  String get planChooseDuas => 'দোআ বাছাই করুন';

  @override
  String get planChooseClear => 'মুছুন';

  @override
  String get planChooseDone => 'সম্পন্ন';

  @override
  String get planChooseSearch => 'খুঁজুন';

  @override
  String get planChooseAllHint => 'কিছু বাছাই হয়নি: সবগুলো, বইয়ের ক্রমে';

  @override
  String planChosenCount(int count) {
    return '$countটি বাছাই করা';
  }

  @override
  String achRecall(String n, String track) {
    return '$track: $nটি মনে আছে';
  }

  @override
  String achDescRecall(String n, String track) {
    return 'তিন সপ্তাহ পরেও $track থেকে $nটি মনে আছে।';
  }

  @override
  String get planDoneTitle => 'আপনার পরিকল্পনা মুখস্থ হয়েছে';

  @override
  String get planDoneBody =>
      'আপনার পরিকল্পনার সবকিছু মুখস্থ হয়েছে। এখন শুধু পুনরাবৃত্তি চলবে যাতে ভুলে না যান। যখন চান নতুন পরিকল্পনা শুরু করুন, কিছুই হারাবে না।';

  @override
  String get planDoneSummary => 'অগ্রগতি দেখুন';

  @override
  String get planDoneNew => 'নতুন পরিকল্পনা';

  @override
  String get settingsQuietHours => 'নীরব সময়';

  @override
  String get settingsQuietHoursDesc =>
      'নীরব সময় শেষ না হওয়া পর্যন্ত রিমাইন্ডার অপেক্ষা করবে। আযানের সময় বদলায় না।';

  @override
  String get settingsQuietFrom => 'থেকে';

  @override
  String get settingsQuietTo => 'পর্যন্ত';

  @override
  String get lookFeelTitle => 'চেহারা ও অনুভব';

  @override
  String get lookFeelSubtitle => 'পাতার ধরন, কম্পন, ঝাপসা, নড়াচড়া, শব্দ';

  @override
  String get lookFeelPageStyle => 'পাতার ধরন';

  @override
  String get lookFeelPageStyleDesc =>
      '«মসৃণ» আইফোনের মতো পাতা সরায় এবং ফিরে যাওয়ার সময় আঙুলের সাথে চলে। «ক্লাসিক» অ্যান্ড্রয়েডের নিজস্ব ধরন।';

  @override
  String get lookFeelHaptics => 'কম্পন';

  @override
  String get lookFeelHapticsDesc =>
      'ট্যাপ, গণনা, সেট শেষ করা ও ভুলের জন্য আলাদা অনুভব। ফোনের নিজস্ব টাচ-কম্পন সেটিং বহাল থাকে।';

  @override
  String get lookFeelBlur => 'ঝাপসা';

  @override
  String get lookFeelBlurDesc =>
      'ঝাপসা ট্যাব বার, আর শিট ও প্রিভিউয়ের পেছনে হালকা ঝাপসা। ফোনে কম নড়াচড়া বা বেশি কনট্রাস্ট চাইলে «স্বয়ংক্রিয়» এটি বন্ধ করে।';

  @override
  String get lookFeelMotion => 'নড়াচড়া';

  @override
  String get lookFeelMotionDesc =>
      '«কম» স্ক্রিন সরানো বা লাফানো ছাড়াই সঙ্গে সঙ্গে বদলায়। এটি ফোনের «অ্যানিমেশন সরান» সেটিংও মানে।';

  @override
  String get lookFeelAuto => 'স্বয়ংক্রিয়';

  @override
  String get lookFeelFluid => 'মসৃণ';

  @override
  String get lookFeelClassic => 'ক্লাসিক';

  @override
  String get lookFeelOff => 'বন্ধ';

  @override
  String get lookFeelOn => 'চালু';

  @override
  String get lookFeelLight => 'হালকা';

  @override
  String get lookFeelNormal => 'স্বাভাবিক';

  @override
  String get lookFeelFull => 'পূর্ণ';

  @override
  String get lookFeelReduced => 'কম';

  @override
  String get lookFeelTextHint =>
      'লেখার আকার প্রতিটি রিডারের ভেতরে (Aa) ঠিক করুন। কুরআন রিডারে লাইনের ফাঁকও আছে।';

  @override
  String get itemMoreActions => 'আরও অপশন';

  @override
  String get itemAddToPlan => 'আমার পরিকল্পনায় যোগ করুন';

  @override
  String get itemAddedToPlan => 'আপনার পরিকল্পনায় যোগ হয়েছে';

  @override
  String get itemAlreadyInPlan => 'আগেই আপনার পরিকল্পনায় আছে';

  @override
  String get itemCopied => 'কপি হয়েছে';

  @override
  String get quranPackPromptTitle => 'কুরআনের অনুবাদ ডাউনলোড করবেন?';

  @override
  String quranPackPromptBody(String language) {
    return '$language ভাষায় কুরআনের অনুবাদ ডাউনলোড করবেন? এটি প্রায় 1 MB এবং অফলাইনে কাজ করে।';
  }

  @override
  String get quranPackDownloading => 'কুরআনের অনুবাদ ডাউনলোড হচ্ছে…';

  @override
  String get hadithNameHadeethenc => 'নববী হাদীসের অনুবাদ বিশ্বকোষ';

  @override
  String get hadithDescHadeethenc =>
      'নববী সহীহ হাদীসসমূহের স্পষ্ট অর্থ ও সরল ব্যাখ্যা। HadeethEnc থেকে।';

  @override
  String get downloadsNoPlan =>
      'এখনো কোনো পরিকল্পনা নেই। পরিকল্পনা তৈরি করুন অথবা পুরো কুরআন বেছে নিন।';

  @override
  String get qiblaNoCity => 'এখনো কোনো শহর বাছাই করা হয়নি।';

  @override
  String get backupReminderTitle => 'আপনার অগ্রগতির ব্যাকআপ নিন';

  @override
  String get backupReminderBody =>
      'আপনার অগ্রগতি শুধু এই ফোনেই আছে। একটি ব্যাকআপ ফাইল Drive, Files বা কোনো চ্যাটে রাখুন, যাতে ফোন হারালেও এটি হারিয়ে না যায়।';

  @override
  String get backupReminderAction => 'ব্যাকআপ সংরক্ষণ করুন';

  @override
  String get backupReminderLater => 'পরে';

  @override
  String get prayerTodayTitle => 'আজকের নামাজের সময়';

  @override
  String get iosInstallTitle => 'Wird হোম স্ক্রিনে যোগ করুন';

  @override
  String get iosInstallBody =>
      'Safari-তে Share বোতামে চাপ দিন, তারপর \"Add to Home Screen\"। এরপর Wird পুরো স্ক্রিনে খুলবে, অফলাইনে চলবে, আর কিছুদিন ব্যবহার না করলেও Safari আপনার অগ্রগতি মুছবে না।';

  @override
  String get iosInstallDismiss => 'বুঝেছি';
}
