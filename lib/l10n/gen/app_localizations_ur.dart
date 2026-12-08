// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'ورد';

  @override
  String get commonContinue => 'جاری رکھیں';

  @override
  String get commonStart => 'شروع کریں';

  @override
  String get commonCancel => 'منسوخ کریں';

  @override
  String get commonSave => 'محفوظ کریں';

  @override
  String get commonDelete => 'حذف کریں';

  @override
  String get commonDone => 'مکمل';

  @override
  String get commonClose => 'بند کریں';

  @override
  String get commonSearch => 'تلاش کریں';

  @override
  String get commonSettings => 'ترتیبات';

  @override
  String get navToday => 'آج';

  @override
  String get navQuran => 'قرآن';

  @override
  String get navHadith => 'حدیث';

  @override
  String get readerContinueReading => 'پڑھنا جاری رکھیں';

  @override
  String get readerStartReading => 'پڑھنا شروع کریں';

  @override
  String progressStepOf(int current, int total) {
    return 'مرحلہ $current از $total';
  }

  @override
  String achievementProgress(int current, int target) {
    return '⁦$current / $target⁩';
  }

  @override
  String backupLastAuto(String date) {
    return 'آخری خودکار بیک اپ: $date';
  }

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get settingsBackup => 'بیک اپ';

  @override
  String get settingsMonthlyBackupNotice =>
      'ماہانہ بیک اپ اس ڈیوائس پر محفوظ ہو گیا';

  @override
  String get navHome => 'ہوم';

  @override
  String get navExplore => 'دریافت';

  @override
  String get navDuas => 'دعائیں';

  @override
  String get navMore => 'مزید';

  @override
  String get navAlManhaj => 'المنہج';

  @override
  String get headerProfileTooltip => 'پروفائل اور ترتیبات';

  @override
  String get headerRemindersTooltip => 'یاد دہانیاں';

  @override
  String get locationTitle => 'مقام';

  @override
  String get locationLoading => 'لوڈ ہو رہا ہے…';

  @override
  String get locationUseMyLocation => 'میرا مقام استعمال کریں';

  @override
  String get locationChooseCity => 'شہر منتخب کریں';

  @override
  String get locationDetecting => 'تلاش جاری ہے…';

  @override
  String get todayMyProgress => 'میری پیشرفت';

  @override
  String get todayGreeting => 'السلام علیکم';

  @override
  String get todayAllDone => 'آج کا کام مکمل';

  @override
  String get todayStartSession => 'ورد شروع کریں';

  @override
  String get todayContinueReading => 'پڑھنا جاری رکھیں';

  @override
  String get todayKeyInsights => 'اہم اعداد و شمار';

  @override
  String get exploreTitle => 'دریافت';

  @override
  String get exploreSectionDuasAdhkar => 'دعائیں اور اذکار';

  @override
  String get exploreDailyAdhkarTitle => 'روزانہ کے اذکار';

  @override
  String get exploreDailyAdhkarDesc => 'صبح اور شام کے اذکار';

  @override
  String get exploreDuaCollectionsTitle => 'دعاؤں کے مجموعے';

  @override
  String get exploreDuaCollectionsDesc => 'مختلف حالات کی دعائیں';

  @override
  String get moreTitle => 'مزید';

  @override
  String get moreYourJourney => 'آپ کا سفر';

  @override
  String get moreProgressTitle => 'پیشرفت';

  @override
  String get moreProgressDesc => 'آپ کی روزانہ کی سرگرمی اور اعداد و شمار';

  @override
  String get moreAchievementsTitle => 'کامیابیاں';

  @override
  String get moreAchievementsDesc => 'حاصل کردہ اعزازات';

  @override
  String get qiblaTitle => 'قبلہ';

  @override
  String get zakahTitle => 'زکوٰۃ کیلکولیٹر';

  @override
  String get tasbihTitle => 'تسبیح';

  @override
  String get quranTitle => 'قرآن';

  @override
  String get quranHubTitle => 'قرآن مجید';

  @override
  String get progressTitle => 'پیشرفت';

  @override
  String get knowledgeLibraryTitle => 'علمی کتب خانہ';

  @override
  String get hadithCollectionsTitle => 'مجموعہ احادیث';

  @override
  String get searchTitle => 'تلاش';

  @override
  String get hadithNawawiTitle => 'اربعین نووی';

  @override
  String get duasTitle => 'دعائیں';

  @override
  String get namesOfAllahTitle => 'اسماء اللہ الحسنیٰ';

  @override
  String get libraryTitle => 'لائبریری';

  @override
  String get alManhajTitle => 'المنہج';

  @override
  String get achievementsTitle => 'کامیابیاں';

  @override
  String get sessionTitle => 'آج کا ورد';

  @override
  String get aboutTitle => 'ایپ کے بارے میں';

  @override
  String get downloadsTitle => 'ڈاؤن لوڈز';

  @override
  String get celebrationPortionComplete => 'آج کا ورد مکمل ہوا!';

  @override
  String get exploreSectionStudy => 'مطالعہ اور حوالہ';

  @override
  String get readingSurahCollections => 'سورتوں کے مجموعے';

  @override
  String get readingBeginFatiha => 'الفاتحہ سے شروع کریں';

  @override
  String get readingResume => 'جاری رکھیں';

  @override
  String get readingSurahIndex => 'سورتوں کی فہرست';

  @override
  String get readingBrowseAll => 'تمام 114 سورتیں دیکھیں';

  @override
  String get readingIndexList => 'فہرست';

  @override
  String get readingMemorization => 'حفظ';

  @override
  String get readingMemorizationDesc => 'وقفے وقفے سے دہرائی والا آپ کا سبق';

  @override
  String get commonOpen => 'کھولیں';

  @override
  String get commonBrowse => 'براؤز کریں';

  @override
  String get commonExplore => 'دیکھیں';

  @override
  String get commonReview => 'جائزہ';

  @override
  String get commonView => 'دیکھیں';

  @override
  String get exploreSearchHint => 'سورتیں، دعائیں اور احادیث تلاش کریں';

  @override
  String get exploreSectionCalcNavigate => 'حساب اور سمت';

  @override
  String get exploreSectionReminders => 'وقت کے مطابق یاد دہانیاں';

  @override
  String get exploreSectionDhikr => 'ذکر و عبادت';

  @override
  String get exploreHadithDesc => 'صحیح بخاری، مسلم اور مزید';

  @override
  String get exploreKnowledgeDesc => 'عقیدہ، فقہ، تفسیر اور مزید کتابیں';

  @override
  String get exploreZakahDesc => 'اپنی فرض زکوٰۃ کا حساب لگائیں';

  @override
  String get exploreCalculate => 'حساب لگائیں';

  @override
  String get exploreQiblaDesc => 'کعبہ کی سمت معلوم کریں';

  @override
  String get exploreFindQibla => 'قبلہ معلوم کریں';

  @override
  String get exploreMorningAdhkarTitle => 'صبح کے اذکار';

  @override
  String get exploreMorningAdhkarDesc => 'حصن المسلم کے صبح کے اذکار';

  @override
  String get exploreEveningAdhkarTitle => 'شام کے اذکار';

  @override
  String get exploreEveningAdhkarDesc => 'حصن المسلم کے شام کے اذکار';

  @override
  String get exploreRecite => 'پڑھیں';

  @override
  String get exploreTasbihTitle => 'تسبیح شمار';

  @override
  String get exploreTasbihDesc => 'روزانہ ذکر کے لیے ڈیجیٹل شمار';

  @override
  String get exploreOpenTasbih => 'تسبیح کھولیں';

  @override
  String get exploreNamesDesc => 'اسماء الحسنیٰ معانی کے ساتھ';

  @override
  String get exploreOpenNames => 'اسماء کھولیں';

  @override
  String get moreLibraryDownloads => 'لائبریری اور ڈاؤن لوڈ';

  @override
  String get moreContentLibraryTitle => 'کنٹینٹ لائبریری';

  @override
  String get moreContentLibraryDesc => 'تراجم اور مجموعوں کا انتظام';

  @override
  String get moreKnowledgeDesc => 'آف لائن پڑھنے کے لیے اسلامی کتابیں';

  @override
  String get moreAlManhajDesc => 'رہنمائی کے ساتھ تعلیم — جلد آ رہا ہے';

  @override
  String get moreDiscover => 'دریافت کریں';

  @override
  String get moreSettingsAbout => 'ترتیبات اور تعارف';

  @override
  String get moreSettingsSubtitle => 'منصوبہ، قاری، تھیم، نوٹیفکیشنز';

  @override
  String get moreAboutSubtitle => 'بنیاد، لائسنس اور کریڈٹس';

  @override
  String todayGreetingNamed(Object name) {
    return 'السلام علیکم، $name';
  }

  @override
  String get todayGoalDone => 'آج کے حصے مکمل ہو گئے';

  @override
  String todayGoalProgress(Object done, Object planned) {
    return 'آج کے $planned میں سے $done حصے مکمل';
  }

  @override
  String todayBreakdown(Object newCount, Object reviews, Object minutes) {
    return '$newCount نیا · $reviews دہرائی · تقریباً $minutes منٹ';
  }

  @override
  String todayStreakWeek(Object streak, Object completed, Object goal) {
    return '$streak دن کا سلسلہ · اس ہفتے $completed/$goal مکمل';
  }

  @override
  String get todaySabaq => 'سبق (نیا)';

  @override
  String get todaySabqi => 'سبقی (حالیہ دہرائی)';

  @override
  String get todayManzil => 'منزل (پرانی دہرائی)';

  @override
  String get todaySectionContinue => 'جاری رکھیں';

  @override
  String get todaySectionRecent => 'حالیہ سرگرمی';

  @override
  String get todaySectionStreak => 'تسلسل اور جھلکیاں';

  @override
  String get todaySectionRemembrance => 'اذکار';

  @override
  String get todaySectionTools => 'اوزار';

  @override
  String get todaySessionInProgress => 'آج کا ورد جاری ہے';

  @override
  String get todaySessionCompleted => 'آج کا ورد مکمل';

  @override
  String todayUnlocked(Object title) {
    return 'حاصل ہوا: $title';
  }

  @override
  String get todayCurrentStreak => 'حفظ کا تسلسل';

  @override
  String get todayReadingStreak => 'تلاوت کا تسلسل';

  @override
  String todayStreakDays(int streak) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String get todayInsightsEmpty =>
      'اپنی 7 دن کی سرگرمی کا چارٹ شروع کرنے کے لیے\nایک سیشن مکمل کریں';

  @override
  String get todayWelcomeBack =>
      'خوش آمدید! آسانی سے واپسی کے لیے آج نیا حصہ آدھا کر دیا گیا ہے۔';

  @override
  String get todayAlManhajTeaser => 'المنہج — جلد آ رہا ہے';

  @override
  String get zakahShort => 'زکوٰۃ';

  @override
  String get readerOptions => 'پڑھنے کے اختیارات';

  @override
  String get readerMushafMode => 'کلاسیکی مصحف انداز';

  @override
  String get readerMushafModeDesc => 'مسلسل عربی صفحہ ترتیب';

  @override
  String get readerTajweed => 'تجوید کے رنگ';

  @override
  String get readerTajweedDesc => 'تجوید کے احکام رنگوں میں';

  @override
  String get readerTranslation => 'ترجمہ';

  @override
  String get readerTranslationLabel => 'ترجمہ:';

  @override
  String get readerTransliteration => 'رومن تلفظ';

  @override
  String get readerTranslationLanguage => 'ترجمے کی زبان';

  @override
  String get readerMoreTranslations => 'لائبریری میں مزید تراجم';

  @override
  String get readerFontSize => 'فونٹ سائز';

  @override
  String get readerReciter => 'قاری';

  @override
  String get readerAutoPlaySwipe => 'صفحہ بدلنے پر خود چلائیں';

  @override
  String get readerAutoPlaySwipeDesc =>
      'اگلی آیت پر جانے سے اس کی تلاوت خود چلتی ہے';

  @override
  String readerLangNotDownloaded(Object language) {
    return '$language ابھی ڈاؤن لوڈ نہیں ہوئی — اسے لائبریری سے حاصل کریں۔';
  }

  @override
  String get readerPlaySample => 'نمونہ سنیں';

  @override
  String get commonDownload => 'ڈاؤن لوڈ کریں';

  @override
  String get commonRead => 'پڑھیں';

  @override
  String get bookReaderTitle => 'مطالعہ';

  @override
  String get bookSearchHint => 'عنوان یا مصنف تلاش کریں';

  @override
  String get bookNoMatch => 'کوئی کتاب نہیں ملی';

  @override
  String get bookDownloadConfirmTitle => 'کتاب ڈاؤن لوڈ کریں؟';

  @override
  String bookDownloadConfirmBody(Object title, Object size) {
    return '\"$title\" کا سائز $size ہے۔ اسے آف لائن پڑھنے کے لیے اس ڈیوائس پر محفوظ کیا جائے گا۔';
  }

  @override
  String get surahOpenInReader => 'ریڈر میں کھولیں';

  @override
  String get duaUnknownGroup => 'نامعلوم گروپ';

  @override
  String get hadithSearchHint => 'حدیث نمبر یا لفظ سے تلاش کریں';

  @override
  String get hadithNoMatch => 'کوئی مماثل حدیث نہیں';

  @override
  String get duasDailyAdhkar => 'روزانہ کے اذکار';

  @override
  String get duasSearchHint => 'موقع تلاش کریں (مثلاً \"سفر\"، \"نیند\")';

  @override
  String get duasEssential => 'ضروری';

  @override
  String get duasByCircumstance => 'حالات کے مطابق';

  @override
  String get duasNoMatch => 'کوئی موقع نہیں ملا';

  @override
  String get duasCompletedToday => 'آج مکمل';

  @override
  String get duasNotDoneToday => 'آج ابھی مکمل نہیں ہوا';

  @override
  String get duasViewMorning => 'صبح کے اذکار دیکھیں';

  @override
  String get duasViewEvening => 'شام کے اذکار دیکھیں';

  @override
  String get hadithSearchCollections =>
      'کتاب یا عنوان کے لحاظ سے مجموعے تلاش کریں';

  @override
  String hadithCount(Object count) {
    return '$count احادیث';
  }

  @override
  String get hadithNawawiDesc =>
      'اسلام کے بنیادی اصولوں پر مشتمل ایک اہم مجموعہ';

  @override
  String get hadithStatusDownloaded => 'ڈاؤن لوڈ ہو گیا — کھولنے کے لیے دبائیں';

  @override
  String get hadithStatusFailed => 'ڈاؤن لوڈ ناکام — دوبارہ کوشش کے لیے دبائیں';

  @override
  String get hadithStatusNotDownloaded => 'ڈاؤن لوڈ نہیں ہوا';

  @override
  String get hadithCollectionDetails => 'مجموعے کی تفصیل';

  @override
  String get hadithListSearch => 'حدیث تلاش کریں';

  @override
  String get commonAll => 'سب';

  @override
  String get commonBookmarked => 'محفوظ کردہ';

  @override
  String get hadithListNoMatch => 'کوئی حدیث نہیں ملی';

  @override
  String get tasbihMultiStage => 'کثیر مرحلہ ذکر';

  @override
  String get tasbihIndividualPresets => 'انفرادی اذکار';

  @override
  String get tasbihTapAnywhere => 'کہیں بھی دبائیں';

  @override
  String get tasbihChooseAnother => 'دوسرا ذکر منتخب کریں';

  @override
  String tasbihComplete(Object done, Object total) {
    return 'مکمل — ⁦$done / $total⁩';
  }

  @override
  String get qiblaSetCity =>
      'قبلہ کی سمت کے لیے اپنا شہر مقرر کریں — یہی مقام نماز کے اوقات کے لیے بھی استعمال ہوتا ہے۔';

  @override
  String qiblaBasedOn(Object city) {
    return '$city کی بنیاد پر — شہر کی سطح کا اندازہ، عین GPS نہیں۔';
  }

  @override
  String qiblaFromNorth(Object degrees) {
    return 'شمال سے $degrees°';
  }

  @override
  String get qiblaReadingCompass => 'قطب نما پڑھا جا رہا ہے…';

  @override
  String qiblaFacing(Object heading, Object qibla) {
    return 'رخ $heading° — قبلہ $qibla° پر ہے۔';
  }

  @override
  String get qiblaNorth => 'ش';

  @override
  String get asmaSearchHint => 'نام یا معنی کے مطابق تلاش کریں';

  @override
  String get asmaNoMatch => 'کوئی مماثل نام نہیں';

  @override
  String get adhkarAllDone => 'سب مکمل!';

  @override
  String get adhkarMarkCompleted => 'مکمل نشان لگائیں';

  @override
  String get adhkarReadAgain => 'دوبارہ پڑھیں';

  @override
  String get adhkarCompletedMorning => 'آپ نے آج کے صبح کے اذکار مکمل کر لیے۔';

  @override
  String get adhkarCompletedEvening => 'آپ نے آج کے شام کے اذکار مکمل کر لیے۔';

  @override
  String adhkarAchievementUnlocked(String names) {
    return 'اعزاز حاصل ہوا: $names';
  }

  @override
  String get progressCurrentStreak => 'موجودہ تسلسل';

  @override
  String get progressLongestStreak => 'سب سے لمبا تسلسل';

  @override
  String get progressDaysConsistent => 'باقاعدہ دن';

  @override
  String get progressAyahs => 'آیات';

  @override
  String get progressHadith => 'احادیث';

  @override
  String get progressDuas => 'دعائیں';

  @override
  String get progressReviewAccuracy => 'دہرائی کی درستی';

  @override
  String get progressNoReviews => 'ابھی کوئی دہرائی نہیں';

  @override
  String get progressEstimatedCompletion => 'متوقع تکمیل';

  @override
  String get progressNoPaceData =>
      'رفتار کا اندازہ لگانے کے لیے ابھی کافی معلومات نہیں';

  @override
  String get achievementsQuranicJourney => 'قرآنی سفر';

  @override
  String get achievementsPathOfHadith => 'حدیث کا راستہ';

  @override
  String get achievementsDhikrDevotion => 'ذکر و عبادت';

  @override
  String get achievementsConsistency => 'پابندی';

  @override
  String get achievementsUnlocked => 'حاصل شدہ';

  @override
  String get knowledgePublishedBy =>
      'اسلام ہاؤس کی شائع کردہ کتابیں، ضرورت پر ڈاؤن لوڈ ہوتی ہیں۔';

  @override
  String get knowledgeNoBooks => 'اس زبان میں ابھی کوئی کتاب نہیں۔';

  @override
  String get libraryQuranAudio => 'قرآن کی آڈیو';

  @override
  String get libraryRecitationDownloads => 'تلاوت کی آڈیو ڈاؤن لوڈ';

  @override
  String get libraryQuranTranslations => 'قرآن کے ترجمے';

  @override
  String get librarySearchLanguages => 'زبانوں کی تلاش';

  @override
  String get libraryHadithCollections => 'حدیث کے مجموعے';

  @override
  String get libraryDownloaded => 'ڈاؤن لوڈ ہو گیا';

  @override
  String get libraryDownloadFailed =>
      'ڈاؤن لوڈ ناکام — دوبارہ کوشش کے لیے دبائیں';

  @override
  String get libraryNotDownloaded => 'ڈاؤن لوڈ نہیں ہوا';

  @override
  String get almanhajComingSoon =>
      'اسلامی علوم کا ایک منظم پلیٹ فارم — جلد آ رہا ہے، ان شاء اللہ۔ اس میں سلف کے فہم کے مطابق قرآن و سنت پر مبنی ترتیب وار کورس ہوں گے: رہنمائی کے ساتھ مطالعے کے راستے، پرکھے ہوئے متون اور آڈیو، اور اساتذہ کی شرح — سب ورد ہی کی طرح غیر جانبدار اور عقیدے کے لحاظ سے محفوظ۔';

  @override
  String get almanhajOfflineNote =>
      'ورد خود ہمیشہ آف لائن اور بغیر اکاؤنٹ کے رہے گا — کبھی سائن ان نہیں۔';

  @override
  String get almanhajSupportTitle => 'اس منصوبے کی معاونت کریں';

  @override
  String get almanhajSupportBody =>
      'ورد میں نہ اکاؤنٹ ہے، نہ اشتہارات، نہ سرور — یہ مفت رہے گا۔ اگر یہ آپ کے لیے مفید رہا ہے تو یہاں اس کی تیاری میں مدد کر سکتے ہیں:';

  @override
  String knowledgeBooksCount(Object count) {
    return '$count کتابیں';
  }

  @override
  String get commonCopy => 'نقل کریں';

  @override
  String get commonShare => 'اشتراک';

  @override
  String get commonClear => 'صاف کریں';

  @override
  String get commonSurahWord => 'سورت';

  @override
  String get sessionNothingToDo => 'ابھی کرنے کو کچھ نہیں۔';

  @override
  String get flowReadOnceMore => 'ایک بار پھر پورا پڑھیں۔';

  @override
  String get flowFirstWord => 'اب ہر سطر کا صرف پہلا لفظ — باقی یاد سے پڑھیں۔';

  @override
  String get flowFullyHidden => 'مکمل چھپا ہوا — یاد سے پڑھیں۔';

  @override
  String get flowListenRepeatAudio =>
      'سنیں اور دہرائیں — تلاوت چلائیں یا خود پڑھیں، تیار ہوں تو «جاری رکھیں» دبائیں۔';

  @override
  String get flowListenRepeatText =>
      'سنیں اور دہرائیں — متن بلند آواز سے پڑھیں، پھر جاری رکھیں۔';

  @override
  String get flowPlayRecitation => 'تلاوت چلائیں';

  @override
  String get flowTapAfterRepeat => 'ہر بار دہرانے کے بعد دبائیں';

  @override
  String get flowMeaning => 'معنی';

  @override
  String get flowChainRecall =>
      'سلسلہ وار یاد — ہر سطر دیکھنے کے لیے اسے دبائیں، اور پچھلی سطر کے آخر سے اگلی کا آغاز یاد کریں۔';

  @override
  String get flowSelfTest =>
      'خود جانچ — پورا یاد سے پڑھیں، پھر جانچنے کے لیے دکھائیں۔';

  @override
  String get flowReveal => 'دکھائیں';

  @override
  String get flowNeedsWork => 'مزید مشق';

  @override
  String get downloadsWebNote =>
      'ویب ایپ آڈیو آن لائن چلاتی ہے — آف لائن تلاوت کے لیے اینڈرائیڈ ایپ انسٹال کریں۔';

  @override
  String get downloadsMyPlan => 'میرا منصوبہ';

  @override
  String get downloadsFullQuran => 'مکمل قرآن';

  @override
  String get downloadsWifiOnly => 'صرف وائی فائی';

  @override
  String get downloadsPaused => 'رکا ہوا';

  @override
  String get downloadsFailed => 'ناکام — دوبارہ کوشش کے لیے دبائیں';

  @override
  String get dataSourcesTitle => 'ڈیٹا کے ذرائع اور لائسنس';

  @override
  String get logsTitle => 'تشخیص اور نوشتہ جات';

  @override
  String get logsCopied => 'لاگ نقل ہو گئے';

  @override
  String get logsEmpty => 'ابھی کوئی لاگ نہیں۔';

  @override
  String get planEditTitle => 'قرآن کا منصوبہ بدلیں';

  @override
  String get planSelection => 'انتخاب';

  @override
  String get planWholeQuran => 'پورا قرآن';

  @override
  String get planSpecificJuz => 'مخصوص پارے';

  @override
  String get planSpecificSurahs => 'مخصوص سورتیں';

  @override
  String get planDirection => 'ترتیب';

  @override
  String get planNormalOrder => 'عام ترتیب (شروع سے آخر تک)';

  @override
  String get planReversedOrder => 'الٹی ترتیب (پہلے سورۃ الناس)';

  @override
  String get planDailyMinutes => 'روزانہ منٹ';

  @override
  String get planSaveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String commonMinutesShort(Object count) {
    return '$count منٹ';
  }

  @override
  String flowRepeatedCount(Object done, Object target) {
    return '$target میں سے $done بار دہرایا گیا';
  }

  @override
  String get commonStop => 'روکیں';

  @override
  String get flowGotIt => 'یاد ہو گیا';

  @override
  String get settingsResetSure => 'کیا آپ کو یقین ہے؟';

  @override
  String settingsResetBody(Object label) {
    return 'ایپ کے اندر سے اسے کالعدم نہیں کیا جا سکتا — آپ کو بیک اپ کو دستی طور پر بحال کرنا ہوگا۔ کیا اب $label کی پیشرفت ری سیٹ کریں؟';
  }

  @override
  String get settingsPlan => 'منصوبہ';

  @override
  String get settingsNoQuranSelection => 'موجودہ منصوبے میں قرآن شامل نہیں۔';

  @override
  String get settingsColour => 'رنگ';

  @override
  String get settingsPrayerTimes => 'نماز کے اوقات';

  @override
  String get settingsNotifications => 'اطلاعات';

  @override
  String get settingsWebNotifNote =>
      'ویب ایپ بند ہونے پر یاد دہانیاں قابلِ اعتماد طریقے سے نہیں بھیج سکتی — روزانہ اور اذکار کی یاد دہانیوں کے لیے اینڈرائیڈ ایپ انسٹال کریں۔ دعائیں والا حصہ پھر بھی بتاتا ہے کہ ابھی کون سے اذکار کا وقت ہے۔';

  @override
  String get settingsExportData => 'میرا ڈیٹا ایکسپورٹ کریں';

  @override
  String get settingsBackupsMonthly =>
      'اس آلے پر ہر ماہ خودکار بیک اپ بنتا ہے۔';

  @override
  String get settingsResetProgress => 'پیش رفت ری سیٹ کریں';

  @override
  String get settingsResetEverything => 'سب کچھ ری سیٹ کریں';

  @override
  String get settingsAboutDataSources => 'تعارف اور ڈیٹا کے ذرائع';

  @override
  String get settingsPrayerMethodAuto => 'خودکار (مقام کے مطابق)';

  @override
  String get settingsPrayerMethodOnline => 'آن لائن (AlAdhan کیلنڈر)';

  @override
  String get settingsPrayerMethodOffline => 'آف لائن (آلے پر حساب)';

  @override
  String get settingsDailyReminder => 'روزانہ یاد دہانی';

  @override
  String get settingsReminderTime => 'یاد دہانی کا وقت';

  @override
  String get settingsMorningReminder => 'صبح کے اذکار کی یاد دہانی';

  @override
  String get settingsMorningReminderDesc =>
      'ایک خاموش یاد دہانی، فجر سے لے کر مکمل ہونے تک';

  @override
  String get settingsEveningReminder => 'شام کے اذکار کی یاد دہانی';

  @override
  String get settingsEveningReminderDesc =>
      'ایک خاموش یاد دہانی، عصر سے لے کر مکمل ہونے تک';

  @override
  String get settingsStreakReminder => 'تسلسل ٹوٹنے کی یاد دہانی';

  @override
  String get settingsAdhanTone => 'اذان کی آواز';

  @override
  String get settingsChooseAdhanTone => 'اذان کی آواز منتخب کریں';

  @override
  String get settingsPreviewAdhan => 'اذان سنیں';

  @override
  String get settingsRemindAdhanFor =>
      'ان نمازوں کے لیے اذان سے یاد دلائیں (اوپر مقام مقرر ہونا ضروری ہے):';

  @override
  String settingsResetTitle(Object label) {
    return '$label کی پیش رفت ری سیٹ کریں؟';
  }

  @override
  String settingsResetFirstBody(Object label) {
    return 'یہ آپ کی $label حفظ کی پیشرفت کو مٹا دے گا اور اسے شروع سے دوبارہ شروع کرے گا۔ آپ کے موجودہ ڈیٹا کا بیک اپ پہلے ایکسپورٹ کیا جائے گا۔';
  }

  @override
  String settingsResetChip(Object label) {
    return '$label ری سیٹ کریں';
  }

  @override
  String settingsSource(Object source) {
    return 'ماخذ: $source';
  }

  @override
  String get settingsStreakReminderDesc =>
      'اگر آج کا حصہ باقی ہو تو یاد دہانی سے 2 گھنٹے پہلے اطلاع';

  @override
  String get obDisclaimerTitle => 'خوش آمدید — ایک مختصر بات';

  @override
  String get obDisclaimerBody =>
      'ورد مکمل طور پر آف لائن ہے۔ آپ کی پیش رفت اسی آلے پر رہتی ہے — ایپ کے کسی حصے کے لیے اکاؤنٹ کی ضرورت نہیں۔';

  @override
  String get commonGotIt => 'ٹھیک ہے';

  @override
  String get commonFinish => 'مکمل کریں';

  @override
  String get obLanguageTitle => 'زبان منتخب کریں';

  @override
  String get obLanguageSubtitle => 'ورد کے لیے اپنی زبان منتخب کریں۔';

  @override
  String get obWelcomeTitle => 'ورد میں خوش آمدید';

  @override
  String get obWelcomeBody =>
      'قرآن، اربعین نووی اور روزانہ کی دعائیں اپنی رفتار سے یاد کریں، مکمل طور پر آف لائن۔';

  @override
  String get obNameTitle => 'آپ کا نام کیا ہے؟';

  @override
  String get obName => 'نام';

  @override
  String get obPickIcon => 'آئکن منتخب کریں';

  @override
  String get obRestoreBackup => 'بیک اپ سے بحال کریں';

  @override
  String obRestoreFailed(Object error) {
    return 'بحالی ناکام: $error';
  }

  @override
  String obFinishError(Object error) {
    return 'سیٹ اپ مکمل نہیں ہو سکا: $error';
  }

  @override
  String get obScopeTitle => 'آپ کیا یاد کرنا چاہتے ہیں؟';

  @override
  String get obScopeHadith => 'اربعین نووی (40 احادیث)';

  @override
  String get obScopeAlsoDuas => 'صبح و شام کے اذکار بھی شامل کریں';

  @override
  String get obScopeAlsoDuasDesc =>
      'اذکار آپ کی یاد کرنے کی فہرست میں شامل ہو جاتے ہیں — دعائیں والے حصے سے آپ کوئی بھی دعا کبھی بھی شامل یا خارج کر سکتے ہیں۔';

  @override
  String get obScopeChooseOne => 'قرآن یا حدیث میں سے کم از کم ایک منتخب کریں۔';

  @override
  String get obQuranSelTitle => 'قرآن کا انتخاب';

  @override
  String get obQuranSkip => 'آپ نے قرآن حفظ نہ کرنے کا انتخاب کیا ہے۔';

  @override
  String get obQuranHowMuch => 'قرآن کا کتنا حصہ؟';

  @override
  String get obReversedNote =>
      'الٹی ترتیب روایتی \"پیچھے سے\" طریقہ ہے: پہلے تیسواں پارہ، پہلے چھوٹی سورتیں — شروع میں رفتار بنانے کے لیے بہت اچھا۔';

  @override
  String get obTimeTitle => 'دن میں کتنا وقت؟';

  @override
  String obPaceEstimate(Object duration) {
    return 'اس رفتار سے آپ کا منتخب قرآنی حصہ $duration میں مکمل ہو سکتا ہے۔';
  }

  @override
  String get obConsistentTitle => 'مستقل رہیں';

  @override
  String get obNotifWeb =>
      'ویب ایپ میں اطلاعات دستیاب نہیں — یاد دہانی کے لیے اینڈرائیڈ ایپ انسٹال کریں۔';

  @override
  String get obMorningReminderDesc => 'فجر کے 30 منٹ بعد';

  @override
  String get obEveningReminderDesc => 'عصر کے 30 منٹ بعد';

  @override
  String get obPrayerAdhan => 'نماز کے وقت اذان';

  @override
  String get obPrayerAdhanDesc =>
      'پانچوں نمازوں کے وقت اذان چلائیں (آپ کا مقام درکار ہے؛ ہر نماز کو ترتیبات میں الگ سے بدل سکتے ہیں)۔';

  @override
  String get obAllSet => 'سب تیار';

  @override
  String get obWebAudioNote =>
      'ویب ایپ تلاوت آن لائن چلاتی ہے، اس لیے یہاں کچھ ڈاؤن لوڈ نہیں ہوتا — مکمل آف لائن کے لیے اینڈرائیڈ ایپ انسٹال کریں۔';

  @override
  String get obDownloadTitle => 'آف لائن استعمال کے لیے ڈاؤن لوڈ کریں';

  @override
  String get obDownloadDesc =>
      'اپنے منصوبے کے لئے تلاوت کی آڈیو ابھی ڈاؤن لوڈ کریں ، تاکہ انٹرنیٹ کنکشن کے بغیر سب کچھ کام کرے۔ آپ اسے بعد میں ترتیبات → ڈاؤن لوڈ سے ہمیشہ کرسکتے ہیں۔';

  @override
  String get obDownloadNow => 'ابھی ڈاؤن لوڈ کریں';

  @override
  String get obSkipForNow => 'ابھی نہیں';

  @override
  String get obAddlTranslation => 'اضافی ترجمہ (اختیاری)';

  @override
  String get obAddlTranslationDesc =>
      'انگریزی ترجمہ کے ساتھ ڈاؤن لوڈ کرنے کے لیے ایک اور زبان منتخب کریں۔ آپ اسے بعد میں تبدیل کر سکتے ہیں۔';

  @override
  String obSelectTranslation(Object label) {
    return 'ترجمہ منتخب کریں… ($label)';
  }

  @override
  String get commonBack => 'واپس';

  @override
  String get commonNext => 'اگلا';

  @override
  String get commonNone => 'کوئی نہیں';

  @override
  String get obSelectJuz => 'پارے منتخب کریں…';

  @override
  String obSelectedJuz(Object count) {
    return 'منتخب پارے ($count/30) — بدلنے کے لیے دبائیں';
  }

  @override
  String get obSelectJuzTitle => 'پارے منتخب کریں';

  @override
  String commonJuzN(Object n) {
    return 'پارہ $n';
  }

  @override
  String commonSurahN(Object n) {
    return 'سورت $n';
  }

  @override
  String get commonSelectAll => 'تمام منتخب کریں';

  @override
  String get commonClearAll => 'صاف کریں';

  @override
  String obDoneCount(Object count) {
    return 'مکمل ($count)';
  }

  @override
  String get obSelectSurahs => 'سورتیں منتخب کریں…';

  @override
  String obSelectedSurahs(Object count) {
    return 'منتخب سورتیں ($count/114) — بدلنے کے لیے دبائیں';
  }

  @override
  String get obSelectSurahsTitle => 'سورتیں منتخب کریں';

  @override
  String get obSearchSurah => 'سورت کا نام یا نمبر تلاش کریں…';

  @override
  String obErrorSurahs(Object error) {
    return 'سورتیں لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get obSelectTranslationTitle => 'ترجمہ منتخب کریں';

  @override
  String get obHadithCollections => 'حدیث کے مجموعے (اختیاری)';

  @override
  String get obHadithCollectionsDesc =>
      'اربعین نووی ہمیشہ شامل ہے۔ ان میں سے کوئی بڑا مجموعہ ابھی ڈاؤن لوڈ کریں، یا بعد میں حدیث کے حصے سے۔';

  @override
  String obSelectHadith(Object count) {
    return 'حدیث کے مجموعے منتخب کریں… ($count)';
  }

  @override
  String get obSelectHadithTitle => 'حدیثوں کے مجموعے منتخب کریں';

  @override
  String get quranSearchHint => 'سورت کا نام یا نمبر تلاش کریں';

  @override
  String quranAyahsCount(Object count) {
    return '$count آیات';
  }

  @override
  String get quranMeccan => 'مکی';

  @override
  String get quranMedinan => 'مدنی';

  @override
  String get aboutIntro =>
      'ورد قرآن، اربعین نووی اور روزانہ کی دعائیں اپنی رفتار سے یاد کرنے کا آف لائن، اشتہار سے پاک ساتھی ہے — کسی اکاؤنٹ کی ضرورت نہیں۔';

  @override
  String get aboutFoundation => 'ہماری بنیاد';

  @override
  String get aboutFoundationBody =>
      'ورد اہل السنہ والجماعہ کے فہم اور سلف کے منہج کے مطابق مواد پیش کرتا ہے — فرقہ وارانہ تعصب سے پاک، صرف مستند اور حوالہ دار ذرائع سے۔';

  @override
  String get aboutLicense => 'لائسنس';

  @override
  String get aboutLicenseBody =>
      'ورد مفت اور اوپن سورس سافٹ ویئر ہے، GNU جنرل پبلک لائسنس v3 (GPL-3.0) کے تحت۔';

  @override
  String get aboutDataSourcesLink => 'ڈیٹا کے ذرائع اور مکمل لائسنس';

  @override
  String get aboutCredits => 'شکریہ اور حوالہ جات';

  @override
  String get searchHint => 'سورتیں اور دعائیں تلاش کریں';

  @override
  String get searchTypePrompt =>
      'آیات، احادیث اور دعائیں تلاش کرنے کے لیے لکھیں';

  @override
  String get searchSurahs => 'سورتیں';

  @override
  String get citySearchHint => 'شہر کی تلاش';

  @override
  String get cityCoordManually => 'دستی طور پر کوآرڈینیٹ درج کریں';

  @override
  String get cityEnterCoords => 'کوآرڈینیٹ درج کریں';

  @override
  String get cityLabelOptional => 'لیبل (اختیاری)';

  @override
  String get cityLatitude => 'عرض البلد';

  @override
  String get cityLongitude => 'طول بلد';

  @override
  String get cityCustomLocation => 'اپنی مرضی کے مطابق مقام';

  @override
  String get cityUseCoords => 'ان نقاط کا استعمال کریں';

  @override
  String get locationCouldNotDetect => 'آپ کا مقام معلوم نہیں ہو سکا۔';

  @override
  String get locationNoCity =>
      'کوئی شہر منتخب نہیں — یاد دہانی کے مقررہ اوقات 06:00/17:00 استعمال ہو رہے ہیں۔';

  @override
  String celebrationStreak(Object count) {
    return '$count دن کا سلسلہ';
  }

  @override
  String get zakahCatMonetary => 'نقدی اور بچت';

  @override
  String get zakahCatMonetaryBlurb =>
      'نقدی، بینک بیلنس اور وہ رقم جو آپ کو ملنی ہے';

  @override
  String get zakahCatMetals => 'سونا اور چاندی';

  @override
  String get zakahCatMetalsBlurb => 'وزن کے حساب سے، آپ کی درج کردہ قیمت پر';

  @override
  String get zakahCatBusiness => 'کاروباری اثاثے';

  @override
  String get zakahCatBusinessBlurb => 'فروخت کے لیے رکھا تجارتی مال';

  @override
  String get zakahCatInvestments => 'سرمایہ کاری اور حصص';

  @override
  String get zakahCatInvestmentsBlurb => 'تجارتی یا طویل مدتی سرمایہ';

  @override
  String get zakahCatAgriculture => 'زراعت';

  @override
  String get zakahCatAgricultureBlurb => 'فصلیں اور پھل (عشر، جنس کی صورت میں)';

  @override
  String get zakahCatLivestock => 'مویشی';

  @override
  String get zakahCatLivestockBlurb => 'چرنے والے اونٹ، گائیں، بھیڑ بکریاں';

  @override
  String get zakahCatRikaz => 'رکاز';

  @override
  String get zakahCatRikazBlurb => 'دفینہ / اچانک ملا ہوا خزانہ (20%)';

  @override
  String get zakahSetup => 'ترتیب';

  @override
  String get zakahCurrency => 'کرنسی';

  @override
  String get zakahNisabBasis => 'نصاب کی بنیاد';

  @override
  String get zakahSilverBasis => 'چاندی (595 گرام)';

  @override
  String get zakahGoldBasis => 'سونا (85 گرام)';

  @override
  String get zakahGoldPrice => 'سونے کی قیمت / گرام';

  @override
  String get zakahSilverPrice => 'چاندی کی قیمت / گرام';

  @override
  String get zakahWhichApply => 'آپ پر کیا لاگو ہوتا ہے؟';

  @override
  String get zakahReceivables => 'وصولی (آپ کو ملنے والی رقم)';

  @override
  String get zakahDebtsDue => 'فوری واجب قرض (منہا)';

  @override
  String get zakahGoldGrams => 'ملکیت میں سونا (گرام)';

  @override
  String get zakahSilverGrams => 'ملکیت میں چاندی (گرام)';

  @override
  String get zakahTradeGoods => 'تجارتی مال کی قیمت';

  @override
  String get zakahInvestmentValue => 'سرمایہ کاری کی قابلِ زکوٰۃ قیمت';

  @override
  String get zakahRainFed => 'بارانی (10%)';

  @override
  String get zakahIrrigated => 'نہری / آبپاشی (5%)';

  @override
  String get zakahHarvestWeight => 'فصل کا وزن (کلوگرام)';

  @override
  String get zakahNumberAnimals => 'جانوروں کی تعداد';

  @override
  String get zakahFindValue => 'ملے ہوئے مال کی قیمت';

  @override
  String get zakahCamels => 'اونٹ';

  @override
  String get zakahCattle => 'گائے بیل';

  @override
  String get zakahSheepGoats => 'بھیڑ/ بکریاں';

  @override
  String get zakahZakatableWealth => 'قابلِ زکوٰۃ مال';

  @override
  String get zakahNisabThreshold => 'نصاب کی حد';

  @override
  String get zakahMonetaryDue => 'مالی زکوٰۃ (2.5%)';

  @override
  String get zakahBelowNisabNothing => 'نصاب سے کم — کچھ واجب نہیں';

  @override
  String get zakahAgricultureBelowNisab => 'زراعت — نصاب سے کم';

  @override
  String get zakahLivestock => 'مویشی';

  @override
  String get zakahBelowNisab => 'نصاب سے کم';

  @override
  String get zakahLivestockDue => 'مویشیوں کی زکوٰۃ';

  @override
  String get zakahRikazDue => 'رکاز (20%)';

  @override
  String get zakahSummary => 'خلاصہ';

  @override
  String get zakahSelectCategories =>
      'اوپر سے قسمیں منتخب کریں اور رقم درج کریں۔';

  @override
  String get prayerFajr => 'فجر';

  @override
  String get prayerDhuhr => 'ظہر';

  @override
  String get prayerAsr => 'عصر';

  @override
  String get prayerMaghrib => 'مغرب';

  @override
  String get prayerIsha => 'عشاء';

  @override
  String settingsPreviewError(Object error) {
    return 'پیش منظر نہیں چلایا جا سکا: $error';
  }

  @override
  String settingsExportError(Object error) {
    return 'محفوظ کرنا ناکام: $error';
  }

  @override
  String settingsResetDone(Object label) {
    return '$label کی پیش رفت نئے سرے سے شروع کر دی گئی۔';
  }

  @override
  String settingsResetError(Object error) {
    return 'ری سیٹ ناکام: $error';
  }

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'ڈارک';

  @override
  String get themeAmoled => 'AMOLED';

  @override
  String get obPreparingPlan => 'آپ کا منصوبہ تیار ہو رہا ہے…';

  @override
  String get duaGroupDailyRoutine => 'روزمرہ کے معمولات';

  @override
  String get duaGroupPrayer => 'نماز اور مسجد';

  @override
  String get duaGroupMorningEveningSleep => 'صبح، شام اور نیند';

  @override
  String get duaGroupDistressProtection => 'مصیبت اور تحفظ';

  @override
  String get duaGroupFoodSocialFamily => 'کھانا، گھر والے اور میل جول';

  @override
  String get duaGroupIllnessDeath => 'بیماری اور غم';

  @override
  String get duaGroupTravelHajj => 'سفر، حج اور عمرہ';

  @override
  String get duaGroupRemembranceNature => 'ذکر اور قدرت';

  @override
  String duasOccasionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مواقع',
      one: '1 موقع',
    );
    return '$_temp0';
  }

  @override
  String duasDuaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دعائیں',
      one: '1 دعا',
    );
    return '$_temp0';
  }

  @override
  String get hadithCollectionNawawi => 'نووی';

  @override
  String hadithNumbered(int number) {
    return 'حدیث $number';
  }

  @override
  String get hadithNoteSahihayn =>
      'قرآن کے بعد سب سے مستند دو کتابوں میں سے ایک۔ اس کی احادیث صحیح مانی جاتی ہیں۔';

  @override
  String get hadithNoteMuwatta =>
      'امام مالک کی مؤطا — قدیم ترین مجموعوں میں سے ایک۔ دکھائے گئے درجے متعلقہ محقق کے ہیں۔';

  @override
  String get hadithNoteSunan =>
      'سنن کا مجموعہ جس میں مختلف درجے کی احادیث ہیں۔ ہر حدیث کا درجہ دکھایا گیا ہے — ضعیف روایات پر بھروسے سے پہلے تحقیق کریں۔';

  @override
  String get hadithNoteGeneric =>
      'جہاں ماخذ میں درجہ دیا گیا ہو، ہر حدیث کے ساتھ اس کا درجہ دکھایا جاتا ہے۔';

  @override
  String durationMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String durationHr(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گھنٹے',
      one: '1 گھنٹہ',
    );
    return '$_temp0';
  }

  @override
  String durationHrMin(int hours, int minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String get durationLessThanDay => 'ایک دن سے کم';

  @override
  String durationDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String durationWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتے',
      one: '1 ہفتہ',
    );
    return '$_temp0';
  }

  @override
  String durationAboutMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تقریباً $count ماہ',
      one: 'تقریباً ایک ماہ',
    );
    return '$_temp0';
  }

  @override
  String durationYearsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سال',
      one: '1 سال',
    );
    return '$_temp0';
  }

  @override
  String durationMonthsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مہینے',
      one: 'ایک مہینہ',
    );
    return '$_temp0';
  }

  @override
  String durationAbout(String value) {
    return 'تقریباً $value';
  }

  @override
  String durationAboutTwo(String first, String second) {
    return 'تقریباً $first، $second';
  }

  @override
  String get tourStep1Title => 'پانچ ٹیبز، اور ایک چھٹا';

  @override
  String get tourStep1Body =>
      'ہوم، قرآن، دریافت، دعائیں اور مزید نیچے بار پر ہیں۔ کنارے کے بالکل پیچھے المنہج دیکھنے کے لیے بار کو دبا کر سائیڈ میں سوائپ کریں۔';

  @override
  String get tourStep2Title => 'کہیں بھی سنتے رہیں';

  @override
  String get tourStep2Body =>
      'جب آپ قرآن کی تلاوت چلائیں تو ٹیبز کے اوپر ایک چھوٹا پلیئر آ جاتا ہے، تاکہ آپ دعائیں یا دریافت دیکھتے ہوئے بھی سنتے رہیں۔';

  @override
  String get tourStep3Title => 'چیزیں کہاں ہیں';

  @override
  String get tourStep3Body =>
      'قرآن، حدیث اور دعائیں «پڑھیں» ٹیب میں ہیں۔ قبلہ، زکوٰۃ، تسبیح اور علمی کتب خانہ «دریافت» میں ہیں۔';

  @override
  String get referenceLabel => 'حوالہ: ';

  @override
  String zakahMetalPriceLabel(String code) {
    return 'فی گرام دھات کی قیمت ($code)، خود درج کردہ';
  }

  @override
  String get zakahGeneralNote =>
      'زکوٰۃ اس مال پر واجب ہے جو نصاب تک پہنچے اور اس پر ایک قمری سال (حول) گزر جائے۔ یہاں کی رقمیں منصوبہ بندی کے لیے اندازہ ہیں — اپنی صورتِ حال کے لیے کسی قابلِ اعتماد عالم سے پوچھیں۔';

  @override
  String get sessionTapNextWord => 'اگلے لفظ پر دبائیں';

  @override
  String get sessionFillBlank => 'خالی جگہ کو بھریں';

  @override
  String get sessionRecallFirstLetters => 'ان پہلے حروف سے آیت یاد کریں';

  @override
  String get sessionShowFullText => 'مکمل متن دکھائیں';

  @override
  String get sessionDragOrder => 'آیتوں کو صحیح ترتیب میں گھسیٹیں';

  @override
  String get sessionNotQuite => 'ابھی نہیں — دوبارہ کوشش کریں';

  @override
  String get sessionCheckOrder => 'ترتیب چیک کریں';

  @override
  String sessionStepOf(int current, int total) {
    return 'مرحلہ $current از $total';
  }

  @override
  String get sessionReveal => 'دکھائیں';

  @override
  String get sessionRecallThenReveal =>
      'یاد سے پڑھیں، پھر جانچنے کے لیے دکھائیں۔';

  @override
  String get gradeAgain => 'پھر سے';

  @override
  String get gradeHard => 'مشکل';

  @override
  String get gradeGood => 'ٹھیک';

  @override
  String get gradeEasy => 'آسان';

  @override
  String sessionAchievementUnlocked(String names) {
    return 'اعزاز حاصل ہوا: $names';
  }

  @override
  String commonFailedToLoad(String error) {
    return 'لوڈ نہیں ہو سکا: $error';
  }

  @override
  String get updateCheck => 'اپ ڈیٹ دیکھیں';

  @override
  String get updateChecking => 'اپ ڈیٹ دیکھی جا رہی ہے…';

  @override
  String get updateAvailableTitle => 'اپ ڈیٹ دستیاب';

  @override
  String updateAvailableBanner(String version) {
    return 'ورد $version دستیاب ہے';
  }

  @override
  String get updateNow => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updateLater => 'بعد میں';

  @override
  String get updateUpToDate => 'آپ تازہ ترین ورژن پر ہیں';

  @override
  String get updateDownloading => 'اپ ڈیٹ ڈاؤن لوڈ ہو رہی ہے…';

  @override
  String get quranMarkMemorized => 'حفظ شدہ نشان لگائیں';

  @override
  String get quranMarkMemorizedBody =>
      'اس پوری سورت کو پہلے سے حفظ شدہ کے طور پر نشان زد کریں؟ اسے نئے کے بجائے طویل مدتی نظرِ ثانی کے لیے شیڈول کیا جائے گا۔';

  @override
  String get quranMarkMemorizedConfirm => 'حفظ شدہ نشان لگائیں';

  @override
  String get quranMarkedForRevision =>
      'طویل مدتی نظرِ ثانی میں شامل کر دیا گیا';

  @override
  String get planIncludeHadith => 'احادیث شامل کریں';

  @override
  String get planIncludeDuas => 'دعائیں اور اذکار شامل کریں';

  @override
  String get settingsUseManualTimes => 'نماز کے اوقات دستی طور پر مقرر کریں';

  @override
  String get settingsPlayingAdhan => 'اذان چل رہی ہے…';

  @override
  String get adhanCallTitle => 'نماز کا وقت';

  @override
  String adhanCallFor(String salah) {
    return '$salah کا وقت';
  }

  @override
  String get adhanTapToSilence => 'خاموش کرنے کے لیے کہیں بھی دبائیں';

  @override
  String get quranMarkJuzMemorized => 'کسی پارے کو حفظ شدہ نشان لگائیں';

  @override
  String get searchNoResults => 'کوئی نتیجہ نہیں';

  @override
  String get searchHintAll => 'آیات، احادیث اور دعائیں تلاش کریں…';

  @override
  String get searchNames => 'اسماء الحسنیٰ';

  @override
  String notifAdhanTitle(String salah) {
    return '$salah — نماز کا وقت';
  }

  @override
  String notifAdhanBody(String salah) {
    return '$salah کا وقت ہو گیا ہے۔';
  }

  @override
  String get notifDailyTitle => 'آج کا حفظ';

  @override
  String get notifDailyBody =>
      'اپنا سلسلہ جاری رکھیں — آج کے حصے کے لیے ورد کھولیں۔';

  @override
  String get notifMorningBody => 'دن کے آغاز میں چند منٹ ذکر۔';

  @override
  String get notifEveningBody => 'دن ختم ہونے سے پہلے چند منٹ ذکر۔';

  @override
  String get notifStreakTitle => 'سلسلہ خطرے میں ہے';

  @override
  String notifStreakBody(int days) {
    return 'اپنا $days دن کا سلسلہ بچانے کے لیے 2 گھنٹے باقی ہیں۔';
  }

  @override
  String get notifStreakBodyNone => 'آج کا حصہ نہ بھولیں۔';

  @override
  String get tasbihCustom => 'اپنی مرضی کا';

  @override
  String get tasbihRecent => 'حالیہ نشستیں';

  @override
  String get tasbihNoSessions => 'ابھی کوئی نشست نہیں';

  @override
  String get tasbihCustomTitle => 'اپنا ذکر اور ہدف';

  @override
  String get tasbihCustomName => 'ذکر (مثلاً درود، سبحان اللہ)';

  @override
  String get tasbihCustomTarget => 'ہدف کی تعداد';

  @override
  String get audioErrorOffline => 'آڈیو کے لیے انٹرنیٹ کنکشن دستیاب نہیں۔';

  @override
  String get audioErrorGeneric =>
      'آڈیو نہیں چل سکی۔ کنکشن چیک کریں یا کوئی اور قاری آزمائیں۔';

  @override
  String get notFoundTitle => 'یہ صفحہ موجود نہیں';

  @override
  String get notFoundBody => 'لنک پرانا یا غلط لکھا ہو سکتا ہے۔';

  @override
  String get notFoundHome => 'ہوم پر جائیں';

  @override
  String get backupMonthlySaved => 'ماہانہ بیک اپ اس آلے پر محفوظ ہو گیا';

  @override
  String downloadsCount(int done, int total) {
    return '$total میں سے $done سورتیں ڈاؤن لوڈ ہو گئیں';
  }

  @override
  String downloadsSize(String size) {
    return 'اندازاً حجم: $size';
  }

  @override
  String get progressJuz => 'پارہ';

  @override
  String storageTitle(String mb) {
    return 'تقریباً $mb MB ڈاؤن لوڈ کریں؟';
  }

  @override
  String get storageBodyUnknown =>
      'یہ براؤزر ٹیب ڈاؤن لوڈز اپنی جگہ میں رکھتا ہے، جسے جگہ کم ہونے پر براؤزر صاف کر سکتا ہے۔';

  @override
  String storageBody(String used, String quota) {
    return 'یہ ٹیب $quota MB میں سے $used MB استعمال کر رہا ہے۔ جگہ کم ہونے پر براؤزر اسے صاف کر سکتا ہے — جاری رکھیں؟';
  }

  @override
  String get a11yHiddenWord => 'چھپا ہوا لفظ۔ دکھانے کے لیے دبائیں۔';

  @override
  String get a11yTasbihCounter => 'گننے کے لیے دبائیں';

  @override
  String get hadithNameBukhari => 'صحیح بخاری';

  @override
  String get hadithNameMuslim => 'صحیح مسلم';

  @override
  String get hadithNameAbudawud => 'سنن ابو داود';

  @override
  String get hadithNameTirmidhi => 'جامع ترمذی';

  @override
  String get hadithNameNasai => 'سنن نسائی';

  @override
  String get hadithNameIbnmajah => 'سنن ابن ماجہ';

  @override
  String get hadithNameMalik => 'مؤطا امام مالک';

  @override
  String get hadithDescBukhari =>
      'قرآن کے بعد سب سے صحیح کتاب، جسے امام محمد بن اسماعیل بخاری نے جمع کیا۔';

  @override
  String get hadithDescMuslim =>
      'حدیث کا دوسرا سب سے صحیح مجموعہ، جسے امام مسلم بن حجاج نے جمع کیا۔';

  @override
  String get hadithDescAbudawud =>
      'زیادہ تر احکام (فقہ) کی احادیث پر مشتمل، جسے ابو داود سجستانی نے جمع کیا۔';

  @override
  String get hadithDescTirmidhi =>
      'ہر حدیث کا درجہ (صحیح، حسن، ضعیف) بیان کرنے کے لیے مشہور، جسے امام ترمذی نے جمع کیا۔';

  @override
  String get hadithDescNasai =>
      'صحت کی سخت شرائط کے لیے مشہور، جسے امام نسائی نے جمع کیا۔';

  @override
  String get hadithDescIbnmajah =>
      'صحاح ستہ کی چھٹی کتاب، جسے ابن ماجہ قزوینی نے جمع کیا۔';

  @override
  String get hadithDescMalik =>
      'حدیث اور احکام کے قدیم ترین مجموعوں میں سے ایک، امام مالک بن انس کی تصنیف۔';

  @override
  String get gradeSahih => 'صحیح';

  @override
  String get gradeHasan => 'حسن';

  @override
  String get gradeDaif => 'ضعیف';

  @override
  String get gradeMawdu => 'موضوع';

  @override
  String get gradeUngraded => 'درجہ درج نہیں';

  @override
  String get gradeCautionDaif =>
      'ضعیف روایت — احکام یا عقیدے میں اس پر اعتماد نہ کریں۔';

  @override
  String get gradeCautionMawdu =>
      'اسے من گھڑت قرار دیا گیا ہے — اسے نبی ﷺ کی طرف منسوب نہ کریں۔';

  @override
  String get gradeCautionUngraded =>
      'ماخذ میں درجہ درج نہیں — عمل سے پہلے تحقیق کر لیں۔';

  @override
  String get hadithOtherNarrations => 'دیگر روایات';

  @override
  String hadithNarratedBy(String name) {
    return 'راوی: $name';
  }

  @override
  String get hadithUnderstand => 'سمجھیں';

  @override
  String get commonBookmark => 'بُک مارک';

  @override
  String hadithGetLanguageText(String language) {
    return '$language متن حاصل کریں';
  }

  @override
  String get hadithEnglishOnlyNote =>
      'احادیث کا ترجمہ فی الحال انگریزی میں ہے — اس زبان میں ابھی کوئی مستند ترجمہ دستیاب نہیں۔';

  @override
  String get hadithDownloadFailed =>
      'ڈاؤن لوڈ ناکام ہوا۔ کنکشن چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get shareAsImage => 'تصویر شیئر کریں';

  @override
  String get shareAsText => 'متن شیئر کریں';

  @override
  String get hijriMonth1 => 'محرم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربیع الاول';

  @override
  String get hijriMonth4 => 'ربیع الثانی';

  @override
  String get hijriMonth5 => 'جمادی الاول';

  @override
  String get hijriMonth6 => 'جمادی الثانی';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوال';

  @override
  String get hijriMonth11 => 'ذوالقعدہ';

  @override
  String get hijriMonth12 => 'ذوالحجہ';

  @override
  String hijriDate(String day, String month, String year) {
    return '$day $month $year ھ';
  }

  @override
  String get settingsHijriDate => 'ہجری تاریخ دکھائیں';

  @override
  String settingsHijriAdjust(String days) {
    return 'ہجری تاریخ میں تبدیلی: $days دن';
  }

  @override
  String get settingsCrashReports => 'گمنام کریش رپورٹس بھیجیں';

  @override
  String get settingsCrashReportsDesc =>
      'صرف خرابی اور ایپ کا ورژن — آپ یا آپ کے پڑھنے کے بارے میں کچھ نہیں۔ جب تک آپ آن نہ کریں، بند رہے گا۔';

  @override
  String get khatmahTitle => 'ختم القرآن کا منصوبہ';

  @override
  String get khatmahDesc =>
      'اپنی چنی ہوئی تاریخ تک پورا قرآن پڑھیں، روزانہ ایک حصہ۔';

  @override
  String khatmahDays(int days) {
    return '$days دن';
  }

  @override
  String khatmahFinishBy(String date) {
    return '$date تک مکمل';
  }

  @override
  String get khatmahPickDate => 'ختم کی تاریخ چنیں';

  @override
  String get khatmahStart => 'منصوبہ شروع کریں';

  @override
  String khatmahDayOf(int day, int days) {
    return 'دن $day از $days';
  }

  @override
  String khatmahRange(String from, String to) {
    return '$from سے $to تک';
  }

  @override
  String get khatmahShare => 'منصوبے کا لنک شیئر کریں';

  @override
  String khatmahShareText(int days, String date) {
    return '$date سے شروع کر کے $days دن میں پورا قرآن پڑھنے میں میرے ساتھ شامل ہوں:';
  }

  @override
  String get khatmahJoinTitle => 'اس منصوبے میں شامل ہوں؟';

  @override
  String khatmahJoinBody(int days, String date) {
    return 'پورا قرآن $days دن میں، $date سے شروع۔';
  }

  @override
  String get khatmahJoin => 'شامل ہوں';

  @override
  String get khatmahStop => 'منصوبہ ختم کریں';

  @override
  String get khatmahMarkDone => 'پڑھ لیا';

  @override
  String khatmahStartsOn(String date) {
    return '$date کو شروع ہوگا';
  }

  @override
  String get khatmahFinished => 'منصوبہ مکمل — اللہ قبول فرمائے۔';

  @override
  String khatmahDayN(int day) {
    return 'دن $day';
  }

  @override
  String get libDiscAqeedah => 'عقیدہ';

  @override
  String get libDiscTafsir => 'تفسیر';

  @override
  String get libDiscHadith => 'حدیث';

  @override
  String get libDiscFiqh => 'فقہ';

  @override
  String get libDiscSeerah => 'سیرت';

  @override
  String get libDiscAdab => 'آداب و اخلاق';

  @override
  String get libDiscDawah => 'دعوت';

  @override
  String get libDiscArabic => 'عربی زبان';

  @override
  String hadithGradedBy(Object name) {
    return 'درجہ بندی: $name';
  }

  @override
  String hadithOtherGrades(Object list) {
    return 'دیگر علماء: $list';
  }

  @override
  String get bookmarksTitle => 'بُک مارکس';

  @override
  String get bookmarksDesc => 'آپ کی محفوظ کردہ آیات اور احادیث';

  @override
  String get bookmarksEmpty =>
      'ابھی کوئی بُک مارک نہیں۔ کسی آیت یا حدیث پر بُک مارک کا نشان دبائیں تاکہ وہ یہاں محفوظ ہو جائے۔';

  @override
  String get navRead => 'پڑھیں';

  @override
  String get readHubQuranDesc => '114 سورتیں، ریڈر اور تلاوت';

  @override
  String get readHubHadithDesc => 'اربعین نووی اور سات مجموعے';

  @override
  String get readHubDuasDesc => 'حصن المسلم، صبح و شام کے اذکار';

  @override
  String get sessionStageLearn => 'سیکھیں';

  @override
  String get sessionStageRecall => 'یاد کریں';

  @override
  String get sessionStageTest => 'جانچیں';

  @override
  String get flowGradeHint =>
      '«مزید مشق» اسے جلد واپس لاتا ہے، «یاد ہو گیا» وقفہ بڑھا دیتا ہے۔';

  @override
  String get brandTagline => 'سیکھیں · یاد کریں · بڑھیں';

  @override
  String get dataSourcesIntro =>
      'ورد قرآن، حدیث اور دعا کا متن صرف انہی ذرائع سے، بغیر تبدیلی کے دکھاتا ہے۔ کسی ذریعے کی سائٹ کھولنے کے لیے اسے دبائیں۔';

  @override
  String get dataSourcesRecitation => 'تلاوت کی آڈیو';

  @override
  String get dataSourcesFonts => 'فونٹس اور آوازیں';

  @override
  String get paletteEvergreen => 'سدا بہار سبز اور ہاتھی دانت';

  @override
  String get paletteClassic => 'کلاسیکی زمرد اور سونا';

  @override
  String get paletteForest => 'گہرا جنگل اور پیتل';

  @override
  String get paletteJade => 'یشب اور شیمپین';

  @override
  String get paletteMidnightEmerald => 'آدھی رات کا زمرد';

  @override
  String get paletteSage => 'سیج اور کاغذ';

  @override
  String get paletteTeal => 'سمندری فیروزی';

  @override
  String get paletteSapphire => 'شاہی نیلم اور سونا';

  @override
  String get paletteSand => 'صحرائی ریت';

  @override
  String get paletteRuby => 'عثمانی یاقوت اور گلابی سونا';

  @override
  String get palettePlum => 'شام کا آلو بخارا';

  @override
  String get readerLineSpacing => 'سطروں کا فاصلہ';

  @override
  String get dataSourcesYourContent => 'اس آلے پر';

  @override
  String get dataSourcesAppVersion => 'ایپ ورژن';

  @override
  String get dataSourcesNoChange =>
      'ہر ایڈیشن بالکل ویسا ہی دکھایا جاتا ہے جیسا شائع ہوا۔ احادیث کے درجے ماخذ میں مذکور علماء کے ہیں۔';

  @override
  String get commonUndo => 'واپس لیں';

  @override
  String adhkarCounterLabel(Object count, Object total) {
    return '$total میں سے $count گنے گئے۔ گننے کے لیے دبائیں۔';
  }

  @override
  String get commonPause => 'موقوف کریں';

  @override
  String get commonPlay => 'چلائیں';

  @override
  String get commonPrevious => 'پچھلا';

  @override
  String get achFirstAyah => 'پہلے قدم';

  @override
  String get achFirstSurah => 'ایک مکمل سورت';

  @override
  String achJuz(Object n) {
    return 'پارہ $n مکمل';
  }

  @override
  String achHadith(Object n) {
    return '$n احادیث';
  }

  @override
  String achDuas(Object n) {
    return '$n دعائیں';
  }

  @override
  String achStreak(Object n) {
    return '$n دن کا تسلسل';
  }

  @override
  String get achEarlyBird => 'سحر خیز';

  @override
  String get achNightOwl => 'شب بیدار';

  @override
  String get achAdhkar7 => 'اذکار کی پابندی';

  @override
  String get achPlanComplete => 'منصوبہ مکمل';

  @override
  String get hadithArabicMissing => 'اس روایت کا عربی متن ماخذ میں موجود نہیں۔';

  @override
  String get hadithTranslationMissing =>
      'ماخذ میں اس روایت کا ترجمہ موجود نہیں۔';

  @override
  String get hadithShownInEnglish =>
      'ماخذ میں آپ کی زبان میں موجود نہیں — انگریزی میں دکھایا گیا ہے۔';

  @override
  String get bookNotDownloaded =>
      'یہ کتاب ڈاؤن لوڈ نہیں ہوئی۔ پہلے لائبریری سے ڈاؤن لوڈ کریں، پھر یہاں کھولیں۔';

  @override
  String get epubNoChapters => 'اس کتاب میں کوئی باب نہیں۔';

  @override
  String get epubContents => 'فہرست';

  @override
  String planSaveError(Object error) {
    return 'منصوبہ محفوظ نہیں ہو سکا: $error';
  }

  @override
  String locationSetTo(Object name) {
    return 'مقام مقرر ہو گیا: $name۔';
  }

  @override
  String hadithCitedAs(Object n) {
    return 'حوالہ نمبر: $n';
  }

  @override
  String get achDescFirstAyah => 'آیات کا پہلا حصہ یاد کریں۔';

  @override
  String get achDescFirstSurah => 'ایک پوری سورت یاد کریں۔';

  @override
  String achDescJuz(Object n) {
    return 'پارہ $n پورا یاد کریں۔';
  }

  @override
  String achDescHadith(Object n) {
    return 'اربعین نووی میں سے $n احادیث یاد کریں۔';
  }

  @override
  String achDescDuas(Object n) {
    return '$n دعائیں یاد کریں۔';
  }

  @override
  String achDescStreak(Object n) {
    return '$n دن کا تسلسل قائم رکھیں۔';
  }

  @override
  String get achDescEarlyBird => 'فجر سے پہلے ایک ورد مکمل کریں۔';

  @override
  String get achDescNightOwl => 'رات گئے ایک ورد مکمل کریں۔';

  @override
  String get achDescAdhkar7 => 'مسلسل 7 دن صبح کے اذکار مکمل کریں۔';

  @override
  String get achDescPlanComplete => 'اپنے منصوبے کا سب کچھ یاد کریں۔';

  @override
  String epubChapterN(Object n) {
    return 'باب $n';
  }

  @override
  String get todayDoMore => 'تھوڑا اور یاد کریں';

  @override
  String get toneDefaultSound => 'عام آواز';

  @override
  String get toneAdhan => 'اذان';

  @override
  String get qiblaAligned => 'آپ کا رخ قبلہ کی طرف ہے';

  @override
  String get qiblaCalibrate =>
      'کمپاس کو کیلیبریشن کی ضرورت ہے: فون کو چند بار 8 کی شکل میں گھمائیں، دھات اور مقناطیس سے دور۔';

  @override
  String get qiblaBasicCompass =>
      'سادہ کمپاس موڈ: فون کو سیدھا لٹا کر رکھیں۔ سمت میں چند ڈگری کا فرق ہو سکتا ہے۔';

  @override
  String get gradeAgainHint => 'یاد نہیں آیا';

  @override
  String get gradeHardHint => 'مشکل سے یاد آیا';

  @override
  String get gradeGoodHint => 'ٹھیک یاد آیا';

  @override
  String get gradeEasyHint => 'بالکل آسانی سے';

  @override
  String get gradeNextToday => 'آج دوبارہ';

  @override
  String gradeNextDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دن بعد',
      one: '1 دن بعد',
    );
    return '$_temp0';
  }

  @override
  String tasbihSource(Object ref) {
    return 'ماخذ: $ref';
  }

  @override
  String get tasbihPersonalTarget => 'ذاتی ہدف، سنت میں وارد تعداد نہیں';

  @override
  String get settingsHaptics => 'چھونے پر ہلکی تھرتھراہٹ';

  @override
  String get settingsSounds => 'ہلکی آوازیں';

  @override
  String get settingsSoundsDesc =>
      'تسبیح پر ہلکی ٹک اور مکمل ہونے پر مختصر آواز۔ قرآن کی تلاوت کے دوران کبھی نہیں چلتی۔';

  @override
  String commonShowAll(int count) {
    return 'سب دیکھیں ($count)';
  }

  @override
  String get commonShowLess => 'کم دکھائیں';

  @override
  String get commonJuzWord => 'پارہ';

  @override
  String get tasbihGenericDhikr => 'ذکر';

  @override
  String get bookOpenTabFailed =>
      'کتاب نہیں کھل سکی۔ ممکن ہے براؤزر نے نیا ٹیب روک دیا ہو۔';

  @override
  String nowPlayingSurahAyah(int surah, int ayah) {
    return 'سورہ $surah · آیت $ayah';
  }

  @override
  String get shababTitle => 'شباب السنہ';

  @override
  String get shababSubtitle => 'اسباق اور سلسلے';

  @override
  String get shababSeries => 'سلسلے';

  @override
  String get shababLatest => 'مزید دروس';

  @override
  String get shababWatch => 'یوٹیوب پر دیکھیں';

  @override
  String get shababOpenChannel => 'چینل کھولیں';

  @override
  String get shababDraft => 'ابتدائی فہرست۔ شباب السنہ سے تصدیق جاری ہے۔';

  @override
  String shababLessonCount(int count) {
    return '$count دروس';
  }

  @override
  String get shababTopicPrayer => 'نماز';

  @override
  String get shababTopicAqeedah => 'عقیدہ';

  @override
  String get shababTopicQuran => 'قرآن';

  @override
  String get shababTopicHadith => 'حدیث';

  @override
  String get shababTopicCharacter => 'دل اور اخلاق';

  @override
  String get shababTopicRamadan => 'رمضان اور زکوٰۃ';

  @override
  String get shababTopicGeneral => 'عمومی';

  @override
  String get recitationTitle => 'میری تلاوت چیک کریں (بیٹا)';

  @override
  String get recitationIntro =>
      'یاد سے تلاوت کریں۔ ورد آپ کے فون پر سنتا ہے اور چھوٹے یا زائد الفاظ نشان زد کرتا ہے۔ یہ تجوید چیک نہیں کرتا، اور ریکارڈنگ آپ کے فون سے باہر نہیں جاتی۔';

  @override
  String get recitationDownload => 'اسپیچ ماڈل ڈاؤن لوڈ کریں (78 MB)';

  @override
  String get recitationStart => 'تلاوت شروع کریں';

  @override
  String get recitationStop => 'مکمل';

  @override
  String get recitationListening => 'سن رہا ہے…';

  @override
  String get recitationWorking => 'چیک ہو رہا ہے…';

  @override
  String recitationScore(int percent) {
    return '$percent% الفاظ سنے گئے';
  }

  @override
  String get recitationLegend => 'سرمئی: چھوٹ گیا۔ سرخ: متن میں نہیں۔';

  @override
  String get recitationNoMic => 'اس کے لیے ورد کو مائیکروفون درکار ہے۔';

  @override
  String get recitationFailed => 'چیک نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get commonTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get updateFailedNetwork =>
      'ڈاؤن لوڈ رک گیا۔ کنکشن چیک کر کے دوبارہ کوشش کریں؛ یہ وہیں سے جاری ہوگا جہاں رکا تھا۔';

  @override
  String get updateFailedCorrupt =>
      'ڈاؤن لوڈ کی گئی اپ ڈیٹ خراب تھی اور حذف کر دی گئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get updateFailedIdentity =>
      'یہ اپ ڈیٹ فائل انسٹال شدہ ایپ سے میل نہیں کھاتی، اس لیے انسٹال نہیں کی گئی۔ آپ کا ڈیٹا محفوظ ہے۔';

  @override
  String get recitationPrivacy =>
      'اسی فون پر رہتا ہے۔ کچھ محفوظ یا بھیجا نہیں جاتا۔';

  @override
  String get recitationWaiting => 'سن رہا ہے… جب تیار ہوں شروع کریں';

  @override
  String get recitationPausedHint => 'آرام سے — جب چاہیں جاری رکھیں';

  @override
  String get recitationPause => 'روکیں';

  @override
  String get recitationResume => 'جاری رکھیں';

  @override
  String get recitationFinish => 'ختم کریں';

  @override
  String get recitationRetry => 'دوبارہ کوشش';

  @override
  String get recitationHearCorrect => 'تلاوت سنیں';

  @override
  String get recitationWaitLabel => 'اتنے وقفے کے بعد ختم';

  @override
  String recitationSeconds(String s) {
    return '$s سیکنڈ';
  }

  @override
  String recitationResult(int correct, int total) {
    return '$total میں سے $correct الفاظ لکھے کے مطابق';
  }

  @override
  String recitationUncertain(int n) {
    return '$n کا درست اندازہ نہیں ہو سکا';
  }

  @override
  String get recitationNothingHeard =>
      'کوئی تلاوت سنائی نہیں دی۔ مائیک چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get recitationKeyMissed => 'سنائی نہیں دیا';

  @override
  String get recitationKeyPossible => 'ممکنہ غلطی — سنیں اور دہرائیں';

  @override
  String get recitationKeyUnsure => 'اندازہ نہیں ہو سکا';

  @override
  String get recitationKeyExtra => 'اضافی یا دہرایا گیا';

  @override
  String get recitationTeacherNote =>
      'یہ مشق کی مدد ہے۔ تجوید کی درستی کے لیے کسی مستند استاد کو سنائیں۔';

  @override
  String get tajweedSheetTitle => 'اس آیت میں تجوید';

  @override
  String get tajweedPendingReview =>
      'احکام کی وضاحت ابھی مستند استاد کی نظرِ ثانی کی منتظر ہے۔ رنگ متن کے احکام دکھاتے ہیں، آپ کی تلاوت نہیں جانچتے۔';

  @override
  String get shababContinueWatching => 'دیکھنا جاری رکھیں';

  @override
  String get shababSaved => 'محفوظ';

  @override
  String get shababSave => 'محفوظ کریں';

  @override
  String get shababUnsave => 'محفوظ ✓';

  @override
  String get shababNotes => 'میرے نوٹس';

  @override
  String get shababNoteHint =>
      'نوٹ لکھیں۔ موجودہ وقت شامل کرنے کے لیے گھڑی دبائیں۔';

  @override
  String get shababAddTime => 'موجودہ وقت شامل کریں';

  @override
  String get shababUnavailable =>
      'یہ ویڈیو ابھی نہیں چل سکتی۔ کنکشن چیک کریں یا بعد میں کوشش کریں۔';

  @override
  String get shababRestricted =>
      'یہ ویڈیو ورد کے اندر دستیاب نہیں۔ آپ اسے یوٹیوب پر دیکھ سکتے ہیں۔';

  @override
  String get shababSearchHint => 'اسباق تلاش کریں';

  @override
  String get shababNext => 'اگلا سبق';

  @override
  String get planNewPerDay => 'روزانہ نئے حصے';

  @override
  String get planNewPerDayHint =>
      'ہر حصہ الگ طے کریں۔ «خودکار» آپ کے روزانہ وقت کے مطابق ہے۔ «روکیں» سے اس حصے میں نیا سبق رک جاتا ہے، دہرائی جاری رہتی ہے۔';

  @override
  String get planCapAuto => 'خودکار';

  @override
  String get planCapPaused => 'روکیں';

  @override
  String get trackSection => 'حصہ وار';

  @override
  String get trackMastered => 'محفوظ';

  @override
  String get trackLearning => 'زیرِ حفظ';

  @override
  String get trackNotStarted => 'ابھی شروع نہیں';

  @override
  String get trackDueToday => 'آج کی دہرائی';

  @override
  String trackRetention(int percent) {
    return 'ایک ہفتے یا زیادہ بعد یاد: $percent%';
  }

  @override
  String get trackRetentionNone => 'طویل مدتی یادداشت: ابھی ناپی نہیں گئی';

  @override
  String get trackNext7 => 'اگلے 7 دن کی دہرائی';

  @override
  String get adviceRevisionFirst =>
      'آج پہلے دہرائی: وقت سے زیادہ دہرائی باقی ہے۔';

  @override
  String get adviceConsolidate =>
      'حالیہ یادداشت کمزور رہی، اس لیے پختہ ہونے تک نیا کم۔';

  @override
  String get adviceWelcomeBack =>
      'خوش آمدید۔ آج ہلکا آغاز تاکہ آسانی سے دوبارہ شروع ہو۔';

  @override
  String get adviceReadyForNew =>
      'یادداشت مضبوط رہی — نیا سبق لینے کا اچھا دن۔';

  @override
  String get adviceTargeted =>
      'ایک حصہ مشکل رہا؛ یہ جلد اور چھوٹے حصوں میں واپس آئے گا۔';

  @override
  String get adviceMaintenance =>
      'سب مکمل۔ حفظ کو تازہ رکھیں یا کچھ نیا شامل کریں۔';

  @override
  String get adviceWhy => 'یہ منصوبہ کیوں';

  @override
  String get curTitle => 'تیار منصوبے سے شروع کریں';

  @override
  String get curHint =>
      'نیچے کے انتخاب بھر دیتا ہے۔ محفوظ کرنے سے پہلے کچھ بھی بدل سکتے ہیں؛ آپ کا ریکارڈ محفوظ رہتا ہے۔';

  @override
  String get curJuzAmma => 'پارہ عمّ';

  @override
  String get curShortSurahs => 'الفاتحہ اور چھوٹی سورتیں';

  @override
  String get curQuranHadith => 'پارہ عمّ + چالیس حدیث';

  @override
  String get curDailyDuas => 'روزمرہ دعائیں پہلے';

  @override
  String get curWholeQuran => 'پورا قرآن، مستقل رفتار';

  @override
  String get planChooseHadith => 'احادیث منتخب کریں';

  @override
  String get planChooseDuas => 'دعائیں منتخب کریں';

  @override
  String get planChooseClear => 'صاف کریں';

  @override
  String get planChooseDone => 'ہو گیا';

  @override
  String get planChooseSearch => 'تلاش';

  @override
  String get planChooseAllHint => 'کچھ منتخب نہیں: سب، کتاب کی ترتیب سے';

  @override
  String planChosenCount(int count) {
    return '$count منتخب';
  }

  @override
  String achRecall(String n, String track) {
    return '$track: $n یاد';
  }

  @override
  String achDescRecall(String n, String track) {
    return 'تین ہفتے بعد بھی $track میں سے $n یاد ہیں۔';
  }

  @override
  String get planDoneTitle => 'آپ کا پلان یاد ہو گیا';

  @override
  String get planDoneBody =>
      'آپ کے پلان کا سب کچھ یاد ہو گیا۔ اب صرف دہرائی ہوگی تاکہ بھول نہ جائیں۔ جب چاہیں نیا پلان شروع کریں، کچھ ضائع نہیں ہوگا۔';

  @override
  String get planDoneSummary => 'پیش رفت دیکھیں';

  @override
  String get planDoneNew => 'نیا پلان';

  @override
  String get settingsQuietHours => 'خاموش اوقات';

  @override
  String get settingsQuietHoursDesc =>
      'یاد دہانیاں خاموش اوقات ختم ہونے تک رکیں گی۔ اذان کا وقت نہیں بدلتا۔';

  @override
  String get settingsQuietFrom => 'سے';

  @override
  String get settingsQuietTo => 'تک';

  @override
  String get lookFeelTitle => 'شکل و احساس';

  @override
  String get lookFeelSubtitle =>
      'صفحوں کا انداز، ارتعاش، دھندلاہٹ، حرکت، آوازیں';

  @override
  String get lookFeelPageStyle => 'صفحوں کا انداز';

  @override
  String get lookFeelPageStyleDesc =>
      '«رواں» صفحوں کو آئی فون کی طرح سلائیڈ کرتا ہے اور واپس جاتے وقت انگلی کے ساتھ چلتا ہے۔ «کلاسک» اینڈرائیڈ کا اپنا انداز ہے۔';

  @override
  String get lookFeelHaptics => 'ارتعاش';

  @override
  String get lookFeelHapticsDesc =>
      'ٹیپ، گنتی، سیٹ مکمل ہونے اور غلطی کے لیے الگ احساس۔ فون کی اپنی ٹچ وائبریشن سیٹنگ بھی لاگو رہتی ہے۔';

  @override
  String get lookFeelBlur => 'دھندلاہٹ';

  @override
  String get lookFeelBlurDesc =>
      'دھندلا ٹیب بار، اور شیٹس و پیش نظارہ کے پیچھے ہلکی دھندلاہٹ۔ «خودکار» فون کے کم حرکت یا زیادہ کنٹراسٹ کی صورت میں بند کر دیتا ہے۔';

  @override
  String get lookFeelMotion => 'حرکت';

  @override
  String get lookFeelMotionDesc =>
      '«کم» اسکرینیں فوراً بدلتا ہے، بغیر سلائیڈ یا اچھال کے۔ یہ فون کی «اینیمیشن ہٹائیں» سیٹنگ کی بھی پیروی کرتا ہے۔';

  @override
  String get lookFeelAuto => 'خودکار';

  @override
  String get lookFeelFluid => 'رواں';

  @override
  String get lookFeelClassic => 'کلاسک';

  @override
  String get lookFeelOff => 'بند';

  @override
  String get lookFeelOn => 'چالو';

  @override
  String get lookFeelLight => 'ہلکا';

  @override
  String get lookFeelNormal => 'عام';

  @override
  String get lookFeelFull => 'مکمل';

  @override
  String get lookFeelReduced => 'کم';

  @override
  String get lookFeelTextHint =>
      'متن کا سائز ہر ریڈر کے اندر (Aa) سے بدلیں۔ قرآن ریڈر میں سطروں کا فاصلہ بھی ہے۔';

  @override
  String get itemMoreActions => 'مزید اختیارات';

  @override
  String get itemAddToPlan => 'میرے پلان میں شامل کریں';

  @override
  String get itemAddedToPlan => 'آپ کے پلان میں شامل ہو گیا';

  @override
  String get itemAlreadyInPlan => 'پہلے سے آپ کے پلان میں ہے';

  @override
  String get itemCopied => 'کاپی ہو گیا';

  @override
  String get quranPackPromptTitle => 'قرآن کا ترجمہ ڈاؤن لوڈ کریں؟';

  @override
  String quranPackPromptBody(String language) {
    return 'کیا آپ $language میں قرآن کا ترجمہ ڈاؤن لوڈ کرنا چاہتے ہیں؟ یہ تقریباً 1 MB ہے اور آف لائن کام کرتا ہے۔';
  }

  @override
  String get quranPackDownloading => 'قرآن کا ترجمہ ڈاؤن لوڈ ہو رہا ہے…';

  @override
  String get hadithNameHadeethenc => 'ترجمہ شدہ احادیث نبویہ کا انسائیکلوپیڈیا';

  @override
  String get hadithDescHadeethenc =>
      'صحیح احادیث نبویہ کا واضح ترجمہ اور آسان شرح۔ HadeethEnc سے۔';

  @override
  String get downloadsNoPlan =>
      'ابھی کوئی منصوبہ نہیں۔ منصوبہ بنائیں یا پورا قرآن چنیں۔';

  @override
  String get qiblaNoCity => 'ابھی کوئی شہر منتخب نہیں کیا گیا۔';

  @override
  String get backupReminderTitle => 'اپنی پیش رفت کا بیک اپ بنائیں';

  @override
  String get backupReminderBody =>
      'آپ کی پیش رفت صرف اسی فون پر ہے۔ بیک اپ فائل Drive، Files یا کسی چیٹ میں محفوظ کریں تاکہ فون گم ہونے پر یہ ضائع نہ ہو۔';

  @override
  String get backupReminderAction => 'بیک اپ محفوظ کریں';

  @override
  String get backupReminderLater => 'بعد میں';

  @override
  String get prayerTodayTitle => 'آج کے اوقاتِ نماز';

  @override
  String get iosInstallTitle => 'وِرد کو ہوم اسکرین پر شامل کریں';

  @override
  String get iosInstallBody =>
      'سفاری میں شیئر بٹن دبائیں، پھر \"Add to Home Screen\"۔ اس کے بعد وِرد پوری اسکرین پر کھلے گا، آف لائن چلے گا، اور کچھ عرصہ استعمال نہ کرنے پر سفاری آپ کی پیش رفت نہیں مٹائے گا۔';

  @override
  String get iosInstallDismiss => 'سمجھ گیا';
}
