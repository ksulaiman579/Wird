// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'وِرد';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonStart => 'البدء';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonDone => 'تم';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonSettings => 'الإعدادات';

  @override
  String get navToday => 'اليوم';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navHadith => 'الحديث';

  @override
  String get readerContinueReading => 'متابعة القراءة';

  @override
  String get readerStartReading => 'بدء القراءة';

  @override
  String progressStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String achievementProgress(int current, int target) {
    return '⁦$current / $target⁩';
  }

  @override
  String backupLastAuto(String date) {
    return 'آخر نسخة احتياطية تلقائية: $date';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsBackup => 'النسخ الاحتياطي';

  @override
  String get settingsMonthlyBackupNotice =>
      'تم حفظ النسخة الاحتياطية الشهرية على هذا الجهاز';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navExplore => 'الاستكشاف';

  @override
  String get navDuas => 'الأدعية';

  @override
  String get navMore => 'المزيد';

  @override
  String get navAlManhaj => 'المنهج';

  @override
  String get headerProfileTooltip => 'الملف الشخصي والإعدادات';

  @override
  String get headerRemindersTooltip => 'التذكيرات';

  @override
  String get locationTitle => 'الموقع الجغرافي';

  @override
  String get locationLoading => 'جارٍ التحميل…';

  @override
  String get locationUseMyLocation => 'استخدام موقعي الجغرافي';

  @override
  String get locationChooseCity => 'اختر المدينة';

  @override
  String get locationDetecting => 'جارٍ التحديد…';

  @override
  String get todayMyProgress => 'مستوى تقدمي';

  @override
  String get todayGreeting => 'السلام عليكم';

  @override
  String get todayAllDone => 'تم إنجاز كل أوراد اليوم';

  @override
  String get todayStartSession => 'بدء الورد';

  @override
  String get todayContinueReading => 'مواصلة القراءة';

  @override
  String get todayKeyInsights => 'الإحصائيات الرئيسية';

  @override
  String get exploreTitle => 'استكشف';

  @override
  String get exploreSectionDuasAdhkar => 'الأدعية والأذكار';

  @override
  String get exploreDailyAdhkarTitle => 'الأذكار اليومية';

  @override
  String get exploreDailyAdhkarDesc => 'أذكار الصباح والمساء';

  @override
  String get exploreDuaCollectionsTitle => 'مجموعات الأدعية';

  @override
  String get exploreDuaCollectionsDesc => 'أدعية منوعة لكل الأحوال';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get moreYourJourney => 'مسيرتك';

  @override
  String get moreProgressTitle => 'التقدم';

  @override
  String get moreProgressDesc => 'خارطة النشاط والتفاصيل والإحصائيات';

  @override
  String get moreAchievementsTitle => 'الإنجازات';

  @override
  String get moreAchievementsDesc => 'المعالم والأوسمة المكتسبة في مسيرتك';

  @override
  String get qiblaTitle => 'القبلة';

  @override
  String get zakahTitle => 'حاسبة الزكاة';

  @override
  String get tasbihTitle => 'المسبحة';

  @override
  String get quranTitle => 'القرآن';

  @override
  String get quranHubTitle => 'القرآن الكريم';

  @override
  String get progressTitle => 'التقدم';

  @override
  String get knowledgeLibraryTitle => 'المكتبة العلمية';

  @override
  String get hadithCollectionsTitle => 'موسوعة الحديث';

  @override
  String get searchTitle => 'البحث';

  @override
  String get hadithNawawiTitle => 'الأربعون النووية';

  @override
  String get duasTitle => 'الأدعية';

  @override
  String get namesOfAllahTitle => 'أسماء الله الحسنى';

  @override
  String get libraryTitle => 'المكتبة';

  @override
  String get alManhajTitle => 'المنهج';

  @override
  String get achievementsTitle => 'الإنجازات';

  @override
  String get sessionTitle => 'الورد';

  @override
  String get aboutTitle => 'حول التطبيق';

  @override
  String get downloadsTitle => 'التنزيلات';

  @override
  String get celebrationPortionComplete => 'تم إنجاز ورد اليوم بنجاح!';

  @override
  String get exploreSectionStudy => 'الدراسة والمراجع';

  @override
  String get readingSurahCollections => 'مجموعات السور';

  @override
  String get readingBeginFatiha => 'ابدأ بالفاتحة';

  @override
  String get readingResume => 'متابعة';

  @override
  String get readingSurahIndex => 'فهرس السور';

  @override
  String get readingBrowseAll => 'تصفّح كل 114 سورة';

  @override
  String get readingIndexList => 'قائمة الفهرس';

  @override
  String get readingMemorization => 'الحفظ';

  @override
  String get readingMemorizationDesc => 'جلسة المراجعة المتباعدة';

  @override
  String get commonOpen => 'فتح';

  @override
  String get commonBrowse => 'تصفّح';

  @override
  String get commonExplore => 'استكشاف';

  @override
  String get commonReview => 'مراجعة';

  @override
  String get commonView => 'عرض';

  @override
  String get exploreSearchHint => 'ابحث في السور والأدعية والأحاديث';

  @override
  String get exploreSectionCalcNavigate => 'احسب ووجّه';

  @override
  String get exploreSectionReminders => 'تذكيرات حسب الوقت';

  @override
  String get exploreSectionDhikr => 'الذكر والعبادة';

  @override
  String get exploreHadithDesc => 'صحيح البخاري ومسلم وغيرها';

  @override
  String get exploreKnowledgeDesc => 'كتب في العقيدة والفقه والتفسير وغيرها';

  @override
  String get exploreZakahDesc => 'احسب زكاتك الواجبة';

  @override
  String get exploreCalculate => 'احسب';

  @override
  String get exploreQiblaDesc => 'حدّد اتجاه الكعبة';

  @override
  String get exploreFindQibla => 'تحديد القبلة';

  @override
  String get exploreMorningAdhkarTitle => 'أذكار الصباح';

  @override
  String get exploreMorningAdhkarDesc => 'أذكار الصباح من حصن المسلم';

  @override
  String get exploreEveningAdhkarTitle => 'أذكار المساء';

  @override
  String get exploreEveningAdhkarDesc => 'أذكار المساء من حصن المسلم';

  @override
  String get exploreRecite => 'اقرأ';

  @override
  String get exploreTasbihTitle => 'عدّاد التسبيح';

  @override
  String get exploreTasbihDesc => 'عدّاد رقمي للذكر اليومي';

  @override
  String get exploreOpenTasbih => 'فتح التسبيح';

  @override
  String get exploreNamesDesc => 'الأسماء الحسنى مع معانيها';

  @override
  String get exploreOpenNames => 'فتح الأسماء';

  @override
  String get moreLibraryDownloads => 'المكتبة والتنزيلات';

  @override
  String get moreContentLibraryTitle => 'مكتبة المحتوى';

  @override
  String get moreContentLibraryDesc => 'إدارة الترجمات والمجموعات';

  @override
  String get moreKnowledgeDesc => 'كتب إسلامية للقراءة دون اتصال';

  @override
  String get moreAlManhajDesc => 'تعلّم موجّه — قريبًا';

  @override
  String get moreDiscover => 'اكتشف';

  @override
  String get moreSettingsAbout => 'الإعدادات وحول التطبيق';

  @override
  String get moreSettingsSubtitle => 'الخطة والقارئ والمظهر والتنبيهات';

  @override
  String get moreAboutSubtitle => 'المنهج والترخيص والشكر';

  @override
  String todayGreetingNamed(Object name) {
    return 'السلام عليكم، $name';
  }

  @override
  String get todayGoalDone => 'أنجزت أوراد اليوم';

  @override
  String todayGoalProgress(Object done, Object planned) {
    return 'أُنجز $done من $planned من أوراد اليوم';
  }

  @override
  String todayBreakdown(Object newCount, Object reviews, Object minutes) {
    return '$newCount جديدة · $reviews مراجعة · ~$minutes دقيقة';
  }

  @override
  String todayStreakWeek(Object streak, Object completed, Object goal) {
    return '$streak يوم متتابع · $completed/$goal هذا الأسبوع';
  }

  @override
  String get todaySabaq => 'السبق (جديد)';

  @override
  String get todaySabqi => 'السبقي (مراجعة قريبة)';

  @override
  String get todayManzil => 'المنزل (مراجعة بعيدة)';

  @override
  String get todaySectionContinue => 'متابعة';

  @override
  String get todaySectionRecent => 'النشاط الأخير';

  @override
  String get todaySectionStreak => 'المواظبة والإحصاءات';

  @override
  String get todaySectionRemembrance => 'الأذكار';

  @override
  String get todaySectionTools => 'الأدوات';

  @override
  String get todaySessionInProgress => 'ورد اليوم قيد التنفيذ';

  @override
  String get todaySessionCompleted => 'اكتمل ورد اليوم';

  @override
  String todayUnlocked(Object title) {
    return 'تم الفتح: $title';
  }

  @override
  String get todayCurrentStreak => 'المواظبة الحالية';

  @override
  String get todayReadingStreak => 'مواظبة القراءة';

  @override
  String todayStreakDays(int streak) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak يومًا',
      few: '$streak أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get todayInsightsEmpty => 'أكمل جلسة لبدء\nمخطط نشاطك لسبعة أيام';

  @override
  String get todayWelcomeBack =>
      'أهلًا بعودتك! خُفِّضت مادة اليوم الجديدة إلى النصف لتسهيل عودتك.';

  @override
  String get todayAlManhajTeaser => 'اكتشف المنهج — قريبًا';

  @override
  String get zakahShort => 'الزكاة';

  @override
  String get readerOptions => 'خيارات القارئ';

  @override
  String get readerMushafMode => 'وضع المصحف التقليدي';

  @override
  String get readerMushafModeDesc => 'تخطيط صفحات متصل للمصحف';

  @override
  String get readerTajweed => 'تلوين التجويد';

  @override
  String get readerTajweedDesc => 'تلوين أحكام التجويد';

  @override
  String get readerTranslation => 'الترجمة';

  @override
  String get readerTranslationLabel => 'الترجمة:';

  @override
  String get readerTransliteration => 'النقحرة';

  @override
  String get readerTranslationLanguage => 'لغة الترجمة';

  @override
  String get readerMoreTranslations => 'مزيد من الترجمات في المكتبة';

  @override
  String get readerFontSize => 'حجم الخط';

  @override
  String get readerReciter => 'القارئ';

  @override
  String get readerAutoPlaySwipe => 'تشغيل تلقائي عند التمرير';

  @override
  String get readerAutoPlaySwipeDesc =>
      'الانتقال إلى آية أخرى يشغّلها تلقائيًا';

  @override
  String readerLangNotDownloaded(Object language) {
    return '$language لم تُنزَّل بعد — احصل عليها من المكتبة.';
  }

  @override
  String get readerPlaySample => 'تشغيل عيّنة';

  @override
  String get commonDownload => 'تنزيل';

  @override
  String get commonRead => 'قراءة';

  @override
  String get bookReaderTitle => 'قراءة';

  @override
  String get bookSearchHint => 'ابحث في العناوين والمؤلفين';

  @override
  String get bookNoMatch => 'لا توجد كتب مطابقة';

  @override
  String get bookDownloadConfirmTitle => 'تنزيل الكتاب؟';

  @override
  String bookDownloadConfirmBody(Object title, Object size) {
    return '«$title» حجمه $size. سيُحفظ على هذا الجهاز للقراءة دون اتصال.';
  }

  @override
  String get surahOpenInReader => 'فتح في القارئ';

  @override
  String get duaUnknownGroup => 'مجموعة غير معروفة';

  @override
  String get hadithSearchHint => 'ابحث برقم الحديث أو بكلمة';

  @override
  String get hadithNoMatch => 'لا يوجد حديث مطابق';

  @override
  String get duasDailyAdhkar => 'أذكار اليوم';

  @override
  String get duasSearchHint => 'ابحث عن المناسبات (مثل: السفر، النوم)';

  @override
  String get duasEssential => 'الأساسية';

  @override
  String get duasByCircumstance => 'حسب الحال';

  @override
  String get duasNoMatch => 'لا توجد مناسبات مطابقة';

  @override
  String get duasCompletedToday => 'اكتمل اليوم';

  @override
  String get duasNotDoneToday => 'لم يُنجز بعد اليوم';

  @override
  String get duasViewMorning => 'عرض أذكار الصباح';

  @override
  String get duasViewEvening => 'عرض أذكار المساء';

  @override
  String get hadithSearchCollections => 'ابحث في المجموعات بالكتاب أو العنوان';

  @override
  String hadithCount(Object count) {
    return '$count حديث';
  }

  @override
  String get hadithNawawiDesc => 'مجموعة أساسية تغطّي أصول الإسلام';

  @override
  String get hadithStatusDownloaded => 'تم التنزيل — اضغط للفتح';

  @override
  String get hadithStatusFailed => 'فشل التنزيل — اضغط لإعادة المحاولة';

  @override
  String get hadithStatusNotDownloaded => 'غير مُنزّل';

  @override
  String get hadithCollectionDetails => 'تفاصيل المجموعة';

  @override
  String get hadithListSearch => 'ابحث في الأحاديث';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonBookmarked => 'المحفوظة';

  @override
  String get hadithListNoMatch => 'لا يوجد حديث مطابق';

  @override
  String get tasbihMultiStage => 'ذكر متعدّد المراحل';

  @override
  String get tasbihIndividualPresets => 'أذكار مفردة';

  @override
  String get tasbihTapAnywhere => 'انقر في أي مكان';

  @override
  String get tasbihChooseAnother => 'اختر إعدادًا آخر';

  @override
  String tasbihComplete(Object done, Object total) {
    return 'اكتمل — ⁦$done / $total⁩';
  }

  @override
  String get qiblaSetCity =>
      'حدّد مدينتك لحساب اتجاه القبلة — نفس الموقع المستخدَم لأوقات الصلاة.';

  @override
  String qiblaBasedOn(Object city) {
    return 'بناءً على $city — تقدير على مستوى المدينة، وليس تحديدًا دقيقًا عبر GPS.';
  }

  @override
  String qiblaFromNorth(Object degrees) {
    return '$degrees° من الشمال';
  }

  @override
  String get qiblaReadingCompass => 'جارٍ قراءة البوصلة…';

  @override
  String qiblaFacing(Object heading, Object qibla) {
    return 'تواجه $heading° — القبلة عند $qibla°';
  }

  @override
  String get qiblaNorth => 'ش';

  @override
  String get asmaSearchHint => 'ابحث بالاسم أو المعنى';

  @override
  String get asmaNoMatch => 'لا يوجد اسم مطابق';

  @override
  String get adhkarAllDone => 'تمّ كل شيء!';

  @override
  String get adhkarMarkCompleted => 'وضع علامة كمكتمل';

  @override
  String get adhkarReadAgain => 'اقرأ مرة أخرى';

  @override
  String get adhkarCompletedMorning => 'لقد أتممت أذكار الصباح لهذا اليوم.';

  @override
  String get adhkarCompletedEvening => 'لقد أتممت أذكار المساء لهذا اليوم.';

  @override
  String adhkarAchievementUnlocked(String names) {
    return 'تم فتح إنجاز: $names';
  }

  @override
  String get progressCurrentStreak => 'التتابع الحالي';

  @override
  String get progressLongestStreak => 'أطول مواظبة';

  @override
  String get progressDaysConsistent => 'أيام الانتظام';

  @override
  String get progressAyahs => 'الآيات';

  @override
  String get progressHadith => 'الأحاديث';

  @override
  String get progressDuas => 'الأدعية';

  @override
  String get progressReviewAccuracy => 'دقة المراجعة';

  @override
  String get progressNoReviews => 'لا مراجعات بعد';

  @override
  String get progressEstimatedCompletion => 'الإكمال المتوقّع';

  @override
  String get progressNoPaceData => 'لا توجد بيانات كافية عن الوتيرة بعد';

  @override
  String get achievementsQuranicJourney => 'رحلة القرآن';

  @override
  String get achievementsPathOfHadith => 'طريق الحديث';

  @override
  String get achievementsDhikrDevotion => 'الذكر والعبادة';

  @override
  String get achievementsConsistency => 'المواظبة';

  @override
  String get achievementsUnlocked => 'المفتوحة';

  @override
  String get knowledgePublishedBy => 'كتب من دار الإسلام، تُنزَّل عند الحاجة.';

  @override
  String get knowledgeNoBooks => 'لا توجد كتب بهذه اللغة بعد.';

  @override
  String get libraryQuranAudio => 'صوت القرآن';

  @override
  String get libraryRecitationDownloads => 'تنزيلات صوت التلاوة';

  @override
  String get libraryQuranTranslations => 'ترجمات القرآن';

  @override
  String get librarySearchLanguages => 'ابحث في اللغات';

  @override
  String get libraryHadithCollections => 'مجموعات الحديث';

  @override
  String get libraryDownloaded => 'تم التنزيل';

  @override
  String get libraryDownloadFailed => 'فشل التنزيل — اضغط لإعادة المحاولة';

  @override
  String get libraryNotDownloaded => 'غير مُنزّل';

  @override
  String get almanhajComingSoon =>
      'منصّة دراسات إسلامية منظّمة — قريبًا إن شاء الله. ستقدّم دورات متسلسلة مبنيّة على القرآن والسنة بفهم السلف: مسارات دراسية موجّهة، ونصوص ومواد صوتية موثّقة، وشرح المعلّمين — بالروح نفسها المحايدة والسليمة عقديًّا كتطبيق وِرد.';

  @override
  String get almanhajOfflineNote =>
      'يبقى تطبيق وِرد بالكامل دون اتصال ودون حساب — لا تسجيل دخول أبدًا.';

  @override
  String get almanhajSupportTitle => 'ادعم هذا المشروع';

  @override
  String get almanhajSupportBody =>
      'وِرد بلا حساب ولا إعلانات ولا خادم — ويبقى مجانيًّا. إن كان قد نفعك، يمكنك دعم تطويره هنا:';

  @override
  String knowledgeBooksCount(Object count) {
    return '$count كتاب';
  }

  @override
  String get commonCopy => 'نسخ';

  @override
  String get commonShare => 'مشاركة';

  @override
  String get commonClear => 'مسح';

  @override
  String get commonSurahWord => 'سورة';

  @override
  String get sessionNothingToDo => 'لا شيء لتفعله الآن.';

  @override
  String get flowReadOnceMore => 'اقرأها مرة أخرى كاملة.';

  @override
  String get flowFirstWord =>
      'الكلمة الأولى فقط من كل سطر الآن — تذكّر الباقي.';

  @override
  String get flowFullyHidden => 'مخفيّة تمامًا — استرجعها من الذاكرة.';

  @override
  String get flowListenRepeatAudio =>
      'استمع وكرّر — شغّل التلاوة أو اقرأها بنفسك ثم اضغط متابعة عند الاستعداد.';

  @override
  String get flowListenRepeatText =>
      'استمع وكرّر — اقرأ النص بصوت عالٍ ثم تابع.';

  @override
  String get flowPlayRecitation => 'تشغيل التلاوة';

  @override
  String get flowTapAfterRepeat => 'انقر بعد كل تكرار';

  @override
  String get flowMeaning => 'المعنى';

  @override
  String get flowChainRecall =>
      'الاسترجاع المتسلسل — انقر كل سطر لكشفه، وتذكّر بداية التالي من نهاية السابق.';

  @override
  String get flowSelfTest =>
      'اختبار ذاتي — اقرأها كاملة من الذاكرة ثم اكشف للتحقق.';

  @override
  String get flowReveal => 'اكشف';

  @override
  String get flowNeedsWork => 'يحتاج مراجعة';

  @override
  String get downloadsWebNote =>
      'يبثّ تطبيق الويب الصوت — ثبّت تطبيق أندرويد للتلاوة دون اتصال.';

  @override
  String get downloadsMyPlan => 'خطتي';

  @override
  String get downloadsFullQuran => 'القرآن كاملًا';

  @override
  String get downloadsWifiOnly => 'واي فاي فقط';

  @override
  String get downloadsPaused => 'متوقّف مؤقتًا';

  @override
  String get downloadsFailed => 'فشل — اضغط لإعادة المحاولة';

  @override
  String get dataSourcesTitle => 'المصادر والتراخيص';

  @override
  String get logsTitle => 'التشخيص والسجلات';

  @override
  String get logsCopied => 'تم نسخ السجلات';

  @override
  String get logsEmpty => 'لا سجلات بعد.';

  @override
  String get planEditTitle => 'تعديل خطة القرآن';

  @override
  String get planSelection => 'الاختيار';

  @override
  String get planWholeQuran => 'القرآن كاملًا';

  @override
  String get planSpecificJuz => 'أجزاء محددة';

  @override
  String get planSpecificSurahs => 'سور محددة';

  @override
  String get planDirection => 'الترتيب';

  @override
  String get planNormalOrder => 'الترتيب العادي (من البداية إلى النهاية)';

  @override
  String get planReversedOrder => 'الترتيب المعكوس (الناس أولًا)';

  @override
  String get planDailyMinutes => 'الدقائق اليومية';

  @override
  String get planSaveChanges => 'حفظ التغييرات';

  @override
  String commonMinutesShort(Object count) {
    return '$count دقيقة';
  }

  @override
  String flowRepeatedCount(Object done, Object target) {
    return 'كُرِّرت $done من $target مرات';
  }

  @override
  String get commonStop => 'إيقاف';

  @override
  String get flowGotIt => 'حفظته';

  @override
  String get settingsResetSure => 'هل أنت متأكد؟';

  @override
  String settingsResetBody(Object label) {
    return 'لا يمكن التراجع عن هذا من داخل التطبيق — ستحتاج إلى استعادة النسخة الاحتياطية يدويًّا. هل تريد إعادة تعيين تقدّم $label الآن؟';
  }

  @override
  String get settingsPlan => 'الخطة';

  @override
  String get settingsNoQuranSelection =>
      'لا يوجد اختيار قرآني في خطتك الحالية.';

  @override
  String get settingsColour => 'اللون';

  @override
  String get settingsPrayerTimes => 'أوقات الصلاة';

  @override
  String get settingsNotifications => 'التنبيهات';

  @override
  String get settingsWebNotifNote =>
      'لا يستطيع تطبيق الويب إرسال التنبيهات بشكل موثوق وهو غير مفتوح — ثبّت تطبيق أندرويد للتذكيرات اليومية وتذكيرات الأذكار. ولا تزال صفحة الأدعية تعرض فترة الأذكار الحالية.';

  @override
  String get settingsExportData => 'تصدير بياناتي';

  @override
  String get settingsBackupsMonthly =>
      'تُجرى النسخ الاحتياطية تلقائيًّا شهريًّا على هذا الجهاز.';

  @override
  String get settingsResetProgress => 'إعادة تعيين التقدّم';

  @override
  String get settingsResetEverything => 'إعادة تعيين كل شيء';

  @override
  String get settingsAboutDataSources => 'حول التطبيق والمصادر';

  @override
  String get settingsPrayerMethodAuto => 'تلقائي (حسب الموقع)';

  @override
  String get settingsPrayerMethodOnline => 'عبر الإنترنت (تقويم AlAdhan)';

  @override
  String get settingsPrayerMethodOffline => 'دون اتصال (يُحسب على الجهاز)';

  @override
  String get settingsDailyReminder => 'تذكير يومي';

  @override
  String get settingsReminderTime => 'وقت التذكير';

  @override
  String get settingsMorningReminder => 'تذكير أذكار الصباح';

  @override
  String get settingsMorningReminderDesc =>
      'تذكير صامت مستمر من الفجر حتى إتمامه';

  @override
  String get settingsEveningReminder => 'تذكير أذكار المساء';

  @override
  String get settingsEveningReminderDesc =>
      'تذكير صامت مستمر من العصر حتى إتمامه';

  @override
  String get settingsStreakReminder => 'تذكير عند خطر انقطاع المواظبة';

  @override
  String get settingsAdhanTone => 'نغمة الأذان';

  @override
  String get settingsChooseAdhanTone => 'اختر نغمة الأذان';

  @override
  String get settingsPreviewAdhan => 'معاينة الأذان';

  @override
  String get settingsRemindAdhanFor =>
      'ذكّرني بالأذان لِـ (يتطلّب تعيين موقع أعلاه):';

  @override
  String settingsResetTitle(Object label) {
    return 'إعادة تعيين تقدّم $label؟';
  }

  @override
  String settingsResetFirstBody(Object label) {
    return 'سيمحو هذا تقدّم حفظك لـ$label ويبدأه من جديد. وستُصدَّر نسخة احتياطية من بياناتك الحالية أولًا.';
  }

  @override
  String settingsResetChip(Object label) {
    return 'إعادة تعيين $label';
  }

  @override
  String settingsSource(Object source) {
    return 'المصدر: $source';
  }

  @override
  String get settingsStreakReminderDesc =>
      'تنبيه قبل ساعتين من موعد تذكيرك إذا لم تُكمل ورد اليوم بعد';

  @override
  String get obDisclaimerTitle => 'أهلًا — ملاحظة سريعة';

  @override
  String get obDisclaimerBody =>
      'وِرد يعمل بالكامل دون اتصال. تقدّمك محفوظ على هذا الجهاز — ولا تحتاج إلى حساب لاستخدام أي جزء من التطبيق.';

  @override
  String get commonGotIt => 'فهمت';

  @override
  String get commonFinish => 'إنهاء';

  @override
  String get obLanguageTitle => 'اختر اللغة';

  @override
  String get obLanguageSubtitle => 'اختر لغة العرض المفضّلة لديك في وِرد.';

  @override
  String get obWelcomeTitle => 'أهلًا بك في وِرد';

  @override
  String get obWelcomeBody =>
      'احفظ القرآن، والأربعين النووية، والأدعية اليومية — على وتيرتك، ودون اتصال بالكامل.';

  @override
  String get obNameTitle => 'ما اسمك؟';

  @override
  String get obName => 'الاسم';

  @override
  String get obPickIcon => 'اختر أيقونة';

  @override
  String get obRestoreBackup => 'استعادة من نسخة احتياطية';

  @override
  String obRestoreFailed(Object error) {
    return 'فشلت الاستعادة: $error';
  }

  @override
  String obFinishError(Object error) {
    return 'تعذّر إكمال الإعداد: $error';
  }

  @override
  String get obScopeTitle => 'ماذا تريد أن تحفظ؟';

  @override
  String get obScopeHadith => 'الأربعون النووية';

  @override
  String get obScopeAlsoDuas => 'ابدأ أيضًا بأذكار الصباح والمساء';

  @override
  String get obScopeAlsoDuasDesc =>
      'يضيف مجموعة الأذكار إلى قائمة الحفظ — ويمكنك إضافة أو إزالة أدعية فردية في أي وقت من صفحة الأدعية.';

  @override
  String get obScopeChooseOne => 'اختر القرآن أو الحديث على الأقل.';

  @override
  String get obQuranSelTitle => 'اختيار القرآن';

  @override
  String get obQuranSkip => 'لقد اخترت تخطّي حفظ القرآن.';

  @override
  String get obQuranHowMuch => 'كم من القرآن؟';

  @override
  String get obReversedNote =>
      'الترتيب المعكوس يتبع الطريقة التقليدية «من الخلف»: جزء عمّ أولًا، أقصر السور أولًا — ممتاز لبناء الزخم مبكرًا.';

  @override
  String get obTimeTitle => 'كم من الوقت يوميًّا؟';

  @override
  String obPaceEstimate(Object duration) {
    return 'بهذه الوتيرة، يمكنك إتمام اختيارك القرآني في $duration.';
  }

  @override
  String get obConsistentTitle => 'حافظ على المواظبة';

  @override
  String get obNotifWeb =>
      'التنبيهات غير متاحة في تطبيق الويب — ثبّت تطبيق أندرويد للتذكيرات.';

  @override
  String get obMorningReminderDesc => 'بعد الفجر بثلاثين دقيقة';

  @override
  String get obEveningReminderDesc => 'بعد العصر بثلاثين دقيقة';

  @override
  String get obPrayerAdhan => 'أذان أوقات الصلاة';

  @override
  String get obPrayerAdhanDesc =>
      'تشغيل الأذان عند كل صلاة من الصلوات الخمس (يتطلّب موقعك؛ اضبطه لكل صلاة في الإعدادات)';

  @override
  String get obAllSet => 'كل شيء جاهز';

  @override
  String get obWebAudioNote =>
      'يبثّ تطبيق الويب صوت التلاوة، فلا شيء لتنزيله هنا — ثبّت تطبيق أندرويد إن أردته دون اتصال بالكامل.';

  @override
  String get obDownloadTitle => 'التنزيل للاستخدام دون اتصال';

  @override
  String get obDownloadDesc =>
      'نزّل صوت التلاوة لخطتك الآن ليعمل كل شيء دون اتصال بالإنترنت. ويمكنك فعل ذلك لاحقًا من الإعدادات ← التنزيلات.';

  @override
  String get obDownloadNow => 'نزّل الآن';

  @override
  String get obSkipForNow => 'تخطّ الآن';

  @override
  String get obAddlTranslation => 'ترجمة إضافية (اختياري)';

  @override
  String get obAddlTranslationDesc =>
      'اختر لغة إضافية لتنزيلها مع الترجمة الإنجليزية المضمّنة. يمكنك تغيير ذلك لاحقًا.';

  @override
  String obSelectTranslation(Object label) {
    return 'اختر ترجمة… ($label)';
  }

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonNone => 'لا شيء';

  @override
  String get obSelectJuz => 'اختر الأجزاء…';

  @override
  String obSelectedJuz(Object count) {
    return 'الأجزاء المحددة ($count/30) — اضغط للتعديل';
  }

  @override
  String get obSelectJuzTitle => 'اختر الأجزاء';

  @override
  String commonJuzN(Object n) {
    return 'جزء $n';
  }

  @override
  String commonSurahN(Object n) {
    return 'سورة $n';
  }

  @override
  String get commonSelectAll => 'تحديد الكل';

  @override
  String get commonClearAll => 'مسح الكل';

  @override
  String obDoneCount(Object count) {
    return 'تم ($count)';
  }

  @override
  String get obSelectSurahs => 'اختر السور…';

  @override
  String obSelectedSurahs(Object count) {
    return 'السور المحددة ($count/114) — اضغط للتعديل';
  }

  @override
  String get obSelectSurahsTitle => 'اختر السور';

  @override
  String get obSearchSurah => 'ابحث باسم السورة أو رقمها…';

  @override
  String obErrorSurahs(Object error) {
    return 'خطأ في تحميل السور: $error';
  }

  @override
  String get obSelectTranslationTitle => 'اختر ترجمة';

  @override
  String get obHadithCollections => 'مجموعات الحديث (اختياري)';

  @override
  String get obHadithCollectionsDesc =>
      'الأربعون النووية مضمّنة دائمًا. نزّل أيًّا من هذه المجموعات الأكبر الآن، أو لاحقًا من صفحة الحديث.';

  @override
  String obSelectHadith(Object count) {
    return 'اختر مجموعات الحديث… ($count)';
  }

  @override
  String get obSelectHadithTitle => 'اختر مجموعات الحديث';

  @override
  String get quranSearchHint => 'ابحث باسم السورة أو رقمها';

  @override
  String quranAyahsCount(Object count) {
    return '$count آية';
  }

  @override
  String get quranMeccan => 'مكية';

  @override
  String get quranMedinan => 'مدنية';

  @override
  String get aboutIntro =>
      'وِرد رفيق يعمل دون اتصال أولًا وبلا إعلانات لحفظ القرآن، والأربعين النووية، والأدعية اليومية — على وتيرتك، دون الحاجة إلى حساب.';

  @override
  String get aboutFoundation => 'منهجنا';

  @override
  String get aboutFoundationBody =>
      'يقدّم وِرد محتواه وفق فهم أهل السنة والجماعة، على منهج السلف — دون تحيّز طائفي، معتمدًا فقط على مصادر صحيحة موثّقة.';

  @override
  String get aboutLicense => 'الترخيص';

  @override
  String get aboutLicenseBody =>
      'وِرد برنامج حر ومفتوح المصدر، مرخّص بموجب رخصة جنو العمومية العامة الإصدار 3 (GPL-3.0).';

  @override
  String get aboutDataSourcesLink => 'المصادر والتراخيص الكاملة';

  @override
  String get aboutCredits => 'الشكر والتقدير';

  @override
  String get searchHint => 'ابحث في السور والأدعية';

  @override
  String get searchTypePrompt => 'اكتب للبحث في الآيات والأحاديث والأدعية';

  @override
  String get searchSurahs => 'السور';

  @override
  String get citySearchHint => 'ابحث عن مدينة';

  @override
  String get cityCoordManually => 'أدخل الإحداثيات يدويًّا';

  @override
  String get cityEnterCoords => 'إدخال الإحداثيات';

  @override
  String get cityLabelOptional => 'التسمية (اختياري)';

  @override
  String get cityLatitude => 'خط العرض';

  @override
  String get cityLongitude => 'خط الطول';

  @override
  String get cityCustomLocation => 'موقع مخصص';

  @override
  String get cityUseCoords => 'استخدم هذه الإحداثيات';

  @override
  String get locationCouldNotDetect => 'تعذّر تحديد موقعك.';

  @override
  String get locationNoCity =>
      'لم تُحدَّد مدينة — يُستخدم وقتا تذكير ثابتان 06:00/17:00.';

  @override
  String celebrationStreak(Object count) {
    return 'تتابع $count يوم';
  }

  @override
  String get zakahCatMonetary => 'النقد والمدّخرات';

  @override
  String get zakahCatMonetaryBlurb =>
      'النقد وأرصدة البنوك والأموال المستحقة لك';

  @override
  String get zakahCatMetals => 'الذهب والفضة';

  @override
  String get zakahCatMetalsBlurb => 'بالوزن، مقوّمة بالسعر الذي تُدخله';

  @override
  String get zakahCatBusiness => 'أصول تجارية';

  @override
  String get zakahCatBusinessBlurb => 'عروض التجارة / البضائع المُعدّة للبيع';

  @override
  String get zakahCatInvestments => 'الاستثمارات والأسهم';

  @override
  String get zakahCatInvestmentsBlurb => 'تداول أو حيازات طويلة الأجل';

  @override
  String get zakahCatAgriculture => 'الزراعة';

  @override
  String get zakahCatAgricultureBlurb => 'الزروع والثمار (العشر، عينًا)';

  @override
  String get zakahCatLivestock => 'الأنعام';

  @override
  String get zakahCatLivestockBlurb => 'الإبل والبقر والغنم السائمة';

  @override
  String get zakahCatRikaz => 'الركاز';

  @override
  String get zakahCatRikazBlurb => 'الكنز المدفون / ما يُعثر عليه (20%)';

  @override
  String get zakahSetup => 'الإعداد';

  @override
  String get zakahCurrency => 'العملة';

  @override
  String get zakahNisabBasis => 'أساس النصاب';

  @override
  String get zakahSilverBasis => 'الفضة (595غ)';

  @override
  String get zakahGoldBasis => 'الذهب (85غ)';

  @override
  String get zakahGoldPrice => 'سعر الذهب / غرام';

  @override
  String get zakahSilverPrice => 'سعر الفضة / غرام';

  @override
  String get zakahWhichApply => 'أيّها ينطبق عليك؟';

  @override
  String get zakahReceivables => 'المستحقات (أموال لك عند الغير)';

  @override
  String get zakahDebtsDue => 'الديون المستحقة الآن (تُخصم)';

  @override
  String get zakahGoldGrams => 'الذهب المملوك (غرام)';

  @override
  String get zakahSilverGrams => 'الفضة المملوكة (غرام)';

  @override
  String get zakahTradeGoods => 'قيمة عروض التجارة';

  @override
  String get zakahInvestmentValue => 'قيمة الاستثمار الخاضعة للزكاة';

  @override
  String get zakahRainFed => 'بعليّ يسقى بالمطر (10%)';

  @override
  String get zakahIrrigated => 'يُسقى بمؤونة أو آلة (5%)';

  @override
  String get zakahHarvestWeight => 'وزن المحصول (كغ)';

  @override
  String get zakahNumberAnimals => 'عدد الحيوانات';

  @override
  String get zakahFindValue => 'قيمة الركاز';

  @override
  String get zakahCamels => 'الإبل';

  @override
  String get zakahCattle => 'البقر';

  @override
  String get zakahSheepGoats => 'الغنم';

  @override
  String get zakahZakatableWealth => 'المال الخاضع للزكاة';

  @override
  String get zakahNisabThreshold => 'حدّ النصاب';

  @override
  String get zakahMonetaryDue => 'زكاة المال (2.5%)';

  @override
  String get zakahBelowNisabNothing => 'دون النصاب — لا شيء واجب';

  @override
  String get zakahAgricultureBelowNisab => 'الزراعة — دون النصاب';

  @override
  String get zakahLivestock => 'الأنعام';

  @override
  String get zakahBelowNisab => 'دون النصاب';

  @override
  String get zakahLivestockDue => 'زكاة الأنعام المستحقة';

  @override
  String get zakahRikazDue => 'الركاز (20%)';

  @override
  String get zakahSummary => 'الملخّص';

  @override
  String get zakahSelectCategories => 'اختر الفئات أعلاه وأدخل قيمك.';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String settingsPreviewError(Object error) {
    return 'تعذّر تشغيل المعاينة: $error';
  }

  @override
  String settingsExportError(Object error) {
    return 'فشل التصدير: $error';
  }

  @override
  String settingsResetDone(Object label) {
    return 'تمت إعادة تعيين تقدّم $label.';
  }

  @override
  String settingsResetError(Object error) {
    return 'فشلت إعادة التعيين: $error';
  }

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeAmoled => 'أموليد';

  @override
  String get obPreparingPlan => 'جارٍ إعداد خطتك…';

  @override
  String get duaGroupDailyRoutine => 'الروتين اليومي';

  @override
  String get duaGroupPrayer => 'الصلاة والمسجد';

  @override
  String get duaGroupMorningEveningSleep => 'الصباح والمساء والنوم';

  @override
  String get duaGroupDistressProtection => 'الكرب والحماية';

  @override
  String get duaGroupFoodSocialFamily => 'الطعام والأسرة والحياة الاجتماعية';

  @override
  String get duaGroupIllnessDeath => 'المرض والوفاة';

  @override
  String get duaGroupTravelHajj => 'السفر والحج والعمرة';

  @override
  String get duaGroupRemembranceNature => 'الذكر والطبيعة';

  @override
  String duasOccasionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مناسبة',
      few: '$count مناسبات',
      two: 'مناسبتان',
      one: 'مناسبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String duasDuaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دعاءً',
      few: '$count أدعية',
      two: 'دعاءان',
      one: 'دعاء واحد',
    );
    return '$_temp0';
  }

  @override
  String get hadithCollectionNawawi => 'النووية';

  @override
  String hadithNumbered(int number) {
    return 'الحديث $number';
  }

  @override
  String get hadithNoteSahihayn =>
      'أحد أصح الكتب بعد القرآن الكريم؛ أحاديثه مقبولة صحيحة.';

  @override
  String get hadithNoteMuwatta =>
      'موطأ الإمام مالك — من أوائل المجموعات. الدرجات المعروضة من المحقق المذكور.';

  @override
  String get hadithNoteSunan =>
      'مجموعة سنن تحتوي أحاديث متفاوتة الصحة. يعرض كل حديث درجته — تحقّق من الأحاديث الضعيفة قبل الاعتماد عليها.';

  @override
  String get hadithNoteGeneric => 'يعرض كل حديث درجة صحته حيثما وفّرها المصدر.';

  @override
  String durationMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String durationHr(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String durationHrMin(int hours, int minutes) {
    return '$hours ساعة و$minutes دقيقة';
  }

  @override
  String get durationLessThanDay => 'أقل من يوم';

  @override
  String durationDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String durationWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String durationAboutMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حوالي $count شهرًا',
      few: 'حوالي $count أشهر',
      two: 'حوالي شهرين',
      one: 'حوالي شهر',
    );
    return '$_temp0';
  }

  @override
  String durationYearsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String durationMonthsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String durationAbout(String value) {
    return 'حوالي $value';
  }

  @override
  String durationAboutTwo(String first, String second) {
    return 'حوالي $first و$second';
  }

  @override
  String get tourStep1Title => 'خمسة تبويبات، وسادس';

  @override
  String get tourStep1Body =>
      'الرئيسية والقرآن والاستكشاف والأدعية والمزيد في الشريط بالأسفل. اضغط واسحب الشريط جانبًا لإظهار المنهج خلف الحافة.';

  @override
  String get tourStep2Title => 'واصل الاستماع في أي مكان';

  @override
  String get tourStep2Body =>
      'عند تشغيل تلاوة القرآن، يظهر مشغّل مصغّر فوق التبويبات لتواصل الاستماع أثناء تصفح الأدعية أو الاستكشاف أو أي مكان آخر.';

  @override
  String get tourStep3Title => 'أين تجد ما تحتاج';

  @override
  String get tourStep3Body =>
      'القرآن والحديث والأدعية في تبويب «اقرأ». والقبلة والزكاة والتسبيح والمكتبة العلمية في «الاستكشاف».';

  @override
  String get referenceLabel => 'المرجع: ';

  @override
  String zakahMetalPriceLabel(String code) {
    return 'سعر المعدن للغرام ($code)، يُدخل يدويًا';
  }

  @override
  String get zakahGeneralNote =>
      'تجب الزكاة في المال الذي بلغ النصاب وحال عليه الحول. والمبالغ هنا تقديرية تساعدك على التخطيط — استشر عالمًا موثوقًا في حالتك الخاصة.';

  @override
  String get sessionTapNextWord => 'اضغط على الكلمة التالية';

  @override
  String get sessionFillBlank => 'املأ الفراغ';

  @override
  String get sessionRecallFirstLetters => 'تذكّر الآية من هذه الحروف الأولى';

  @override
  String get sessionShowFullText => 'إظهار النص كاملًا';

  @override
  String get sessionDragOrder => 'رتّب الآيات بالترتيب الصحيح';

  @override
  String get sessionNotQuite => 'ليس تمامًا — حاول مجددًا';

  @override
  String get sessionCheckOrder => 'تحقّق من الترتيب';

  @override
  String sessionStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get sessionReveal => 'اكشف';

  @override
  String get sessionRecallThenReveal => 'استرجعها من ذاكرتك ثم اكشف للتحقق.';

  @override
  String get gradeAgain => 'من جديد';

  @override
  String get gradeHard => 'صعب';

  @override
  String get gradeGood => 'جيد';

  @override
  String get gradeEasy => 'سهل';

  @override
  String sessionAchievementUnlocked(String names) {
    return 'إنجاز جديد: $names';
  }

  @override
  String commonFailedToLoad(String error) {
    return 'تعذّر التحميل: $error';
  }

  @override
  String get updateCheck => 'التحقق من التحديثات';

  @override
  String get updateChecking => 'جارٍ التحقق من التحديثات…';

  @override
  String get updateAvailableTitle => 'يتوفر تحديث';

  @override
  String updateAvailableBanner(String version) {
    return 'الإصدار $version من وِرد متاح';
  }

  @override
  String get updateNow => 'حدّث الآن';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get updateUpToDate => 'أنت على أحدث إصدار';

  @override
  String get updateDownloading => 'جارٍ تنزيل التحديث…';

  @override
  String get quranMarkMemorized => 'تحديد كمحفوظ';

  @override
  String get quranMarkMemorizedBody =>
      'تحديد هذه السورة كاملةً كمحفوظة مسبقًا؟ ستُجدوَل للمراجعة طويلة المدى بدلًا من عرضها كجديدة.';

  @override
  String get quranMarkMemorizedConfirm => 'تحديد كمحفوظ';

  @override
  String get quranMarkedForRevision => 'أُضيفت إلى المراجعة طويلة المدى';

  @override
  String get planIncludeHadith => 'تضمين الأحاديث';

  @override
  String get planIncludeDuas => 'تضمين الأدعية والأذكار';

  @override
  String get settingsUseManualTimes => 'ضبط أوقات الصلاة يدويًا';

  @override
  String get settingsPlayingAdhan => 'جارٍ تشغيل الأذان…';

  @override
  String get adhanCallTitle => 'حان وقت الصلاة';

  @override
  String adhanCallFor(String salah) {
    return 'حان وقت $salah';
  }

  @override
  String get adhanTapToSilence => 'انقر في أي مكان للإسكات';

  @override
  String get quranMarkJuzMemorized => 'تحديد جزء كمحفوظ';

  @override
  String get searchNoResults => 'لا توجد نتائج';

  @override
  String get searchHintAll => 'ابحث في الآيات والأحاديث والأدعية…';

  @override
  String get searchNames => 'الأسماء الحسنى';

  @override
  String notifAdhanTitle(String salah) {
    return '$salah — حان وقت الصلاة';
  }

  @override
  String notifAdhanBody(String salah) {
    return 'حان وقت صلاة $salah.';
  }

  @override
  String get notifDailyTitle => 'حفظ اليوم';

  @override
  String get notifDailyBody => 'حافظ على سلسلتك — افتح وِرد لوِرد اليوم.';

  @override
  String get notifMorningBody => 'دقائق من الذكر لبداية يومك.';

  @override
  String get notifEveningBody => 'دقائق من الذكر قبل نهاية يومك.';

  @override
  String get notifStreakTitle => 'مواظبتك في خطر';

  @override
  String notifStreakBody(int days) {
    return 'بقيت ساعتان للحفاظ على مواظبة $days يومًا.';
  }

  @override
  String get notifStreakBodyNone => 'لا تنسَ وِرد اليوم.';

  @override
  String get tasbihCustom => 'مخصص';

  @override
  String get tasbihRecent => 'الجلسات الأخيرة';

  @override
  String get tasbihNoSessions => 'لا توجد جلسات بعد';

  @override
  String get tasbihCustomTitle => 'ذكر مخصص وعدد';

  @override
  String get tasbihCustomName => 'الذكر (مثل الصلاة على النبي، سبحان الله)';

  @override
  String get tasbihCustomTarget => 'العدد المطلوب';

  @override
  String get audioErrorOffline => 'لا يوجد اتصال بالإنترنت لتشغيل الصوت.';

  @override
  String get audioErrorGeneric =>
      'تعذّر تشغيل الصوت. تحقق من الاتصال أو جرّب قارئًا آخر.';

  @override
  String get notFoundTitle => 'هذه الصفحة غير موجودة';

  @override
  String get notFoundBody => 'قد يكون الرابط قديمًا أو مكتوبًا بشكل خاطئ.';

  @override
  String get notFoundHome => 'العودة إلى الرئيسية';

  @override
  String get backupMonthlySaved =>
      'حُفظت النسخة الاحتياطية الشهرية على هذا الجهاز';

  @override
  String downloadsCount(int done, int total) {
    return 'تم تنزيل $done من $total سورة';
  }

  @override
  String downloadsSize(String size) {
    return 'الحجم التقريبي: $size';
  }

  @override
  String get progressJuz => 'الجزء';

  @override
  String storageTitle(String mb) {
    return 'تنزيل نحو $mb ميغابايت؟';
  }

  @override
  String get storageBodyUnknown =>
      'يحفظ هذا التبويب التنزيلات في مساحته الخاصة، وقد يمسحها المتصفح عند امتلاء التخزين.';

  @override
  String storageBody(String used, String quota) {
    return 'يستخدم هذا التبويب $used ميغابايت من أصل $quota ميغابايت. قد يمسح المتصفح هذه المساحة عند امتلاء التخزين — هل تريد المتابعة؟';
  }

  @override
  String get a11yHiddenWord => 'كلمة مخفية. انقر لإظهارها.';

  @override
  String get a11yTasbihCounter => 'انقر للعدّ';

  @override
  String get hadithNameBukhari => 'صحيح البخاري';

  @override
  String get hadithNameMuslim => 'صحيح مسلم';

  @override
  String get hadithNameAbudawud => 'سنن أبي داود';

  @override
  String get hadithNameTirmidhi => 'جامع الترمذي';

  @override
  String get hadithNameNasai => 'سنن النسائي';

  @override
  String get hadithNameIbnmajah => 'سنن ابن ماجه';

  @override
  String get hadithNameMalik => 'موطأ مالك';

  @override
  String get hadithDescBukhari =>
      'أصح كتاب بعد القرآن، جمعه الإمام محمد بن إسماعيل البخاري.';

  @override
  String get hadithDescMuslim =>
      'ثاني أصح كتب الحديث، جمعه الإمام مسلم بن الحجاج.';

  @override
  String get hadithDescAbudawud =>
      'يُعنى أساسًا بأحاديث الأحكام، جمعه أبو داود السجستاني.';

  @override
  String get hadithDescTirmidhi =>
      'يُعرف ببيان درجة كل حديث (صحيح، حسن، ضعيف)، جمعه الإمام الترمذي.';

  @override
  String get hadithDescNasai =>
      'يُعرف بشروطه الصارمة في الصحة، جمعه الإمام النسائي.';

  @override
  String get hadithDescIbnmajah => 'سادس الكتب الستة، جمعه ابن ماجه القزويني.';

  @override
  String get hadithDescMalik =>
      'من أقدم مصنفات الحديث والفقه، للإمام مالك بن أنس.';

  @override
  String get gradeSahih => 'صحيح';

  @override
  String get gradeHasan => 'حسن';

  @override
  String get gradeDaif => 'ضعيف';

  @override
  String get gradeMawdu => 'موضوع';

  @override
  String get gradeUngraded => 'بلا حكم';

  @override
  String get gradeCautionDaif =>
      'رواية ضعيفة — لا يُعتمد عليها في الأحكام ولا العقيدة.';

  @override
  String get gradeCautionMawdu =>
      'حُكم عليه بالوضع — لا تجوز نسبته إلى النبي ﷺ.';

  @override
  String get gradeCautionUngraded =>
      'لا يذكر المصدر حكمًا — تحقّق قبل العمل به.';

  @override
  String get hadithOtherNarrations => 'روايات أخرى';

  @override
  String hadithNarratedBy(String name) {
    return 'رواه $name';
  }

  @override
  String get hadithUnderstand => 'الشرح';

  @override
  String get commonBookmark => 'حفظ في المفضلة';

  @override
  String hadithGetLanguageText(String language) {
    return 'تنزيل نص $language';
  }

  @override
  String get hadithEnglishOnlyNote =>
      'ترجمة الأحاديث بالإنجليزية حاليًا — لا توجد بعد ترجمة موثوقة بهذه اللغة.';

  @override
  String get hadithDownloadFailed =>
      'فشل التنزيل. تحقّق من الاتصال وحاول مرة أخرى.';

  @override
  String get shareAsImage => 'مشاركة كصورة';

  @override
  String get shareAsText => 'مشاركة كنص';

  @override
  String get hijriMonth1 => 'محرم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربيع الأول';

  @override
  String get hijriMonth4 => 'ربيع الآخر';

  @override
  String get hijriMonth5 => 'جمادى الأولى';

  @override
  String get hijriMonth6 => 'جمادى الآخرة';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوال';

  @override
  String get hijriMonth11 => 'ذو القعدة';

  @override
  String get hijriMonth12 => 'ذو الحجة';

  @override
  String hijriDate(String day, String month, String year) {
    return '$day $month $year هـ';
  }

  @override
  String get settingsHijriDate => 'إظهار التاريخ الهجري';

  @override
  String settingsHijriAdjust(String days) {
    return 'تعديل التاريخ الهجري: $days يوم';
  }

  @override
  String get settingsCrashReports => 'إرسال تقارير أعطال مجهولة';

  @override
  String get settingsCrashReportsDesc =>
      'الخطأ ورقم الإصدار فقط — لا شيء عنك أو عمّا تقرأ. مغلق ما لم تفعّله.';

  @override
  String get khatmahTitle => 'خطة الختمة';

  @override
  String get khatmahDesc => 'اقرأ القرآن كاملًا حتى تاريخ تختاره، بمقدار يومي.';

  @override
  String khatmahDays(int days) {
    return '$days يوم';
  }

  @override
  String khatmahFinishBy(String date) {
    return 'الختم بحلول $date';
  }

  @override
  String get khatmahPickDate => 'اختر تاريخ الختم';

  @override
  String get khatmahStart => 'ابدأ الخطة';

  @override
  String khatmahDayOf(int day, int days) {
    return 'اليوم $day من $days';
  }

  @override
  String khatmahRange(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String get khatmahShare => 'مشاركة رابط الخطة';

  @override
  String khatmahShareText(int days, String date) {
    return 'شاركني ختم القرآن في $days يومًا، بدءًا من $date:';
  }

  @override
  String get khatmahJoinTitle => 'الانضمام إلى هذه الخطة؟';

  @override
  String khatmahJoinBody(int days, String date) {
    return 'القرآن كاملًا في $days يومًا، بدءًا من $date.';
  }

  @override
  String get khatmahJoin => 'انضمام';

  @override
  String get khatmahStop => 'إيقاف الخطة';

  @override
  String get khatmahMarkDone => 'تمّت القراءة';

  @override
  String khatmahStartsOn(String date) {
    return 'تبدأ في $date';
  }

  @override
  String get khatmahFinished => 'اكتملت الخطة — تقبّل الله منك.';

  @override
  String khatmahDayN(int day) {
    return 'اليوم $day';
  }

  @override
  String get libDiscAqeedah => 'العقيدة';

  @override
  String get libDiscTafsir => 'التفسير';

  @override
  String get libDiscHadith => 'الحديث';

  @override
  String get libDiscFiqh => 'الفقه';

  @override
  String get libDiscSeerah => 'السيرة النبوية';

  @override
  String get libDiscAdab => 'الآداب والأخلاق';

  @override
  String get libDiscDawah => 'الدعوة';

  @override
  String get libDiscArabic => 'اللغة العربية';

  @override
  String hadithGradedBy(Object name) {
    return 'حكم $name';
  }

  @override
  String hadithOtherGrades(Object list) {
    return 'علماء آخرون: $list';
  }

  @override
  String get bookmarksTitle => 'العلامات المرجعية';

  @override
  String get bookmarksDesc => 'الآيات والأحاديث التي حفظتها';

  @override
  String get bookmarksEmpty =>
      'لا توجد علامات بعد. اضغط على أيقونة العلامة في آية أو حديث لحفظه هنا.';

  @override
  String get navRead => 'اقرأ';

  @override
  String get readHubQuranDesc => '114 سورة، القارئ والتلاوة';

  @override
  String get readHubHadithDesc => 'الأربعون النووية وسبعة كتب';

  @override
  String get readHubDuasDesc => 'حصن المسلم وأذكار الصباح والمساء';

  @override
  String get sessionStageLearn => 'تعلّم';

  @override
  String get sessionStageRecall => 'استذكر';

  @override
  String get sessionStageTest => 'اختبر';

  @override
  String get flowGradeHint =>
      '«يحتاج مراجعة» يعيده قريبًا، و«حفظته» يباعد بين مراجعاته.';

  @override
  String get brandTagline => 'تعلّم · احفظ · انمُ';

  @override
  String get dataSourcesIntro =>
      'يعرض وِرد نصوص القرآن والحديث والأدعية من هذه المصادر فقط ودون تغيير. اضغط على مصدر لفتح موقعه.';

  @override
  String get dataSourcesRecitation => 'التلاوات الصوتية';

  @override
  String get dataSourcesFonts => 'الخطوط والأصوات';

  @override
  String get paletteEvergreen => 'أخضر دائم وعاجي';

  @override
  String get paletteClassic => 'زمردي وذهبي كلاسيكي';

  @override
  String get paletteForest => 'غابة داكنة ونحاسي';

  @override
  String get paletteJade => 'يشمي وشمبانيا';

  @override
  String get paletteMidnightEmerald => 'زمردي ليلي';

  @override
  String get paletteSage => 'مرمري وورق';

  @override
  String get paletteTeal => 'أزرق مخضر محيطي';

  @override
  String get paletteSapphire => 'ياقوت أزرق ملكي وذهبي';

  @override
  String get paletteSand => 'رمال الصحراء';

  @override
  String get paletteRuby => 'ياقوت عثماني وذهب وردي';

  @override
  String get palettePlum => 'برقوقي الغسق';

  @override
  String get readerLineSpacing => 'تباعد الأسطر';

  @override
  String get dataSourcesYourContent => 'على هذا الجهاز';

  @override
  String get dataSourcesAppVersion => 'إصدار التطبيق';

  @override
  String get dataSourcesNoChange =>
      'تُعرض كل طبعة كما نُشرت تمامًا. وأحكام الأحاديث من العلماء المذكورين في المصدر.';

  @override
  String get commonUndo => 'تراجع';

  @override
  String adhkarCounterLabel(Object count, Object total) {
    return 'العدد $count من $total. اضغط للعدّ.';
  }

  @override
  String get commonPause => 'إيقاف مؤقت';

  @override
  String get commonPlay => 'تشغيل';

  @override
  String get commonPrevious => 'السابق';

  @override
  String get achFirstAyah => 'الخطوات الأولى';

  @override
  String get achFirstSurah => 'سورة كاملة';

  @override
  String achJuz(Object n) {
    return 'إتمام الجزء $n';
  }

  @override
  String achHadith(Object n) {
    return '$n حديثًا';
  }

  @override
  String achDuas(Object n) {
    return '$n دعاءً';
  }

  @override
  String achStreak(Object n) {
    return 'مواظبة $n يومًا';
  }

  @override
  String get achEarlyBird => 'المبكِّر';

  @override
  String get achNightOwl => 'قيام الليل';

  @override
  String get achAdhkar7 => 'المداومة على الأذكار';

  @override
  String get achPlanComplete => 'إتمام الخطة';

  @override
  String get hadithArabicMissing =>
      'نص هذه الرواية بالعربية غير موجود في المصدر.';

  @override
  String get hadithTranslationMissing =>
      'لا توجد ترجمة لهذه الرواية في المصدر.';

  @override
  String get hadithShownInEnglish =>
      'غير متوفر بلغتك في المصدر — معروض بالإنجليزية.';

  @override
  String get bookNotDownloaded =>
      'هذا الكتاب غير محمّل. حمّله من المكتبة أولًا ثم افتحه هنا.';

  @override
  String get epubNoChapters => 'لا توجد فصول في هذا الكتاب.';

  @override
  String get epubContents => 'المحتويات';

  @override
  String planSaveError(Object error) {
    return 'تعذّر حفظ الخطة: $error';
  }

  @override
  String locationSetTo(Object name) {
    return 'تم تعيين الموقع: $name.';
  }

  @override
  String hadithCitedAs(Object n) {
    return 'يُعزى برقم $n';
  }

  @override
  String get achDescFirstAyah => 'احفظ أول مجموعة من الآيات.';

  @override
  String get achDescFirstSurah => 'احفظ سورة كاملة.';

  @override
  String achDescJuz(Object n) {
    return 'احفظ الجزء $n كاملًا.';
  }

  @override
  String achDescHadith(Object n) {
    return 'احفظ $n من الأربعين النووية.';
  }

  @override
  String achDescDuas(Object n) {
    return 'احفظ $n من الأدعية.';
  }

  @override
  String achDescStreak(Object n) {
    return 'حافظ على مواظبة $n يومًا.';
  }

  @override
  String get achDescEarlyBird => 'أكمل وردًا قبل الفجر.';

  @override
  String get achDescNightOwl => 'أكمل وردًا في آخر الليل.';

  @override
  String get achDescAdhkar7 => 'أكمل أذكار الصباح سبعة أيام متتالية.';

  @override
  String get achDescPlanComplete => 'احفظ كل ما في خطتك.';

  @override
  String epubChapterN(Object n) {
    return 'الفصل $n';
  }

  @override
  String get todayDoMore => 'تعلّم المزيد قليلًا';

  @override
  String get toneDefaultSound => 'الصوت الافتراضي';

  @override
  String get toneAdhan => 'الأذان';

  @override
  String get qiblaAligned => 'أنت تتجه نحو القبلة';

  @override
  String get qiblaCalibrate =>
      'البوصلة تحتاج إلى معايرة: حرّك هاتفك على شكل الرقم 8 عدة مرات بعيدًا عن المعادن والمغناطيس.';

  @override
  String get qiblaBasicCompass =>
      'وضع البوصلة الأساسي: أبقِ هاتفك مسطحًا. قد يختلف الاتجاه بضع درجات.';

  @override
  String get gradeAgainHint => 'لم أتذكّره';

  @override
  String get gradeHardHint => 'تذكّرته بصعوبة';

  @override
  String get gradeGoodHint => 'تذكّرته جيدًا';

  @override
  String get gradeEasyHint => 'بلا جهد';

  @override
  String get gradeNextToday => 'مرة أخرى اليوم';

  @override
  String gradeNextDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بعد $n يومًا',
      few: 'بعد $n أيام',
      two: 'بعد يومين',
      one: 'بعد يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String tasbihSource(Object ref) {
    return 'المصدر: $ref';
  }

  @override
  String get tasbihPersonalTarget => 'هدف شخصي، وليس عددًا واردًا في السنة';

  @override
  String get settingsHaptics => 'الاهتزاز عند اللمس';

  @override
  String get settingsSounds => 'أصوات خفيفة';

  @override
  String get settingsSoundsDesc =>
      'نقرة للتسبيح ونغمة قصيرة عند الإنهاء. لا تُشغَّل أثناء تلاوة القرآن.';

  @override
  String commonShowAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get commonShowLess => 'عرض أقل';

  @override
  String get commonJuzWord => 'جزء';

  @override
  String get tasbihGenericDhikr => 'ذكر';

  @override
  String get bookOpenTabFailed =>
      'تعذّر فتح الكتاب. ربما منع المتصفح فتح علامة تبويب جديدة.';

  @override
  String nowPlayingSurahAyah(int surah, int ayah) {
    return 'سورة $surah · آية $ayah';
  }

  @override
  String get shababTitle => 'شباب السنة';

  @override
  String get shababSubtitle => 'دروس وسلاسل';

  @override
  String get shababSeries => 'السلاسل';

  @override
  String get shababLatest => 'دروس أخرى';

  @override
  String get shababWatch => 'شاهد على يوتيوب';

  @override
  String get shababOpenChannel => 'افتح القناة';

  @override
  String get shababDraft => 'قائمة مبدئية، قيد التأكيد مع شباب السنة.';

  @override
  String shababLessonCount(int count) {
    return '$count دروس';
  }

  @override
  String get shababTopicPrayer => 'الصلاة';

  @override
  String get shababTopicAqeedah => 'العقيدة';

  @override
  String get shababTopicQuran => 'القرآن';

  @override
  String get shababTopicHadith => 'الحديث';

  @override
  String get shababTopicCharacter => 'القلب والأخلاق';

  @override
  String get shababTopicRamadan => 'رمضان والزكاة';

  @override
  String get shababTopicGeneral => 'عام';

  @override
  String get recitationTitle => 'افحص تلاوتي (تجريبي)';

  @override
  String get recitationIntro =>
      'اقرأ من حفظك. يستمع وِرد على هاتفك ويعلّم الكلمات الناقصة أو الزائدة. لا يفحص التجويد، والتسجيل لا يغادر هاتفك.';

  @override
  String get recitationDownload => 'نزّل نموذج الكلام (78 ميجابايت)';

  @override
  String get recitationStart => 'ابدأ التلاوة';

  @override
  String get recitationStop => 'انتهيت';

  @override
  String get recitationListening => 'يستمع…';

  @override
  String get recitationWorking => 'جارٍ الفحص…';

  @override
  String recitationScore(int percent) {
    return 'سُمع $percent% من الكلمات';
  }

  @override
  String get recitationLegend => 'الرمادي: ناقص. الأحمر: ليس في النص.';

  @override
  String get recitationNoMic => 'يحتاج وِرد إلى الميكروفون لهذا.';

  @override
  String get recitationFailed => 'تعذّر الفحص. حاول مرة أخرى.';

  @override
  String get commonTryAgain => 'حاول مرة أخرى';

  @override
  String get updateFailedNetwork =>
      'توقّف التنزيل. تحقّق من الاتصال وحاول مجددًا؛ سيُكمل من حيث توقّف.';

  @override
  String get updateFailedCorrupt =>
      'التحديث الذي تم تنزيله تالف وقد حُذف. يُرجى المحاولة مجددًا.';

  @override
  String get updateFailedIdentity =>
      'ملف التحديث هذا لا يطابق التطبيق المثبّت، لذا لم يُثبَّت. بياناتك بأمان.';

  @override
  String get recitationPrivacy =>
      'يبقى على هذا الهاتف. لا يُحفظ شيء ولا يُرسل.';

  @override
  String get recitationWaiting => 'يستمع… ابدأ متى كنت مستعدًا';

  @override
  String get recitationPausedHint => 'خذ وقتك — تابع متى شئت';

  @override
  String get recitationPause => 'إيقاف مؤقت';

  @override
  String get recitationResume => 'استئناف';

  @override
  String get recitationFinish => 'إنهاء';

  @override
  String get recitationRetry => 'حاول مجددًا';

  @override
  String get recitationHearCorrect => 'استمع إلى التلاوة';

  @override
  String get recitationWaitLabel => 'الإنهاء بعد توقف مدته';

  @override
  String recitationSeconds(String s) {
    return '$s ث';
  }

  @override
  String recitationResult(int correct, int total) {
    return '$correct من $total كلمة كما هي مكتوبة';
  }

  @override
  String recitationUncertain(int n) {
    return '$n تعذّر تقييمها بدقة';
  }

  @override
  String get recitationNothingHeard =>
      'لم تُسمع تلاوة. تحقّق من الميكروفون وحاول مجددًا.';

  @override
  String get recitationKeyMissed => 'لم تُسمع';

  @override
  String get recitationKeyPossible => 'قد يكون فيها خطأ — استمع وأعد';

  @override
  String get recitationKeyUnsure => 'تعذّر التقييم';

  @override
  String get recitationKeyExtra => 'زائدة أو مكررة';

  @override
  String get recitationTeacherNote =>
      'هذه أداة مساعدة للتدريب. اقرأ على معلّم متقن لتصحيح التجويد.';

  @override
  String get tajweedSheetTitle => 'التجويد في هذه الآية';

  @override
  String get tajweedPendingReview =>
      'شروح الأحكام بانتظار مراجعة معلّم متقن. الألوان تبيّن أحكام النص، ولا تقيّم تلاوتك.';

  @override
  String get shababContinueWatching => 'تابع المشاهدة';

  @override
  String get shababSaved => 'المحفوظة';

  @override
  String get shababSave => 'حفظ';

  @override
  String get shababUnsave => 'محفوظ ✓';

  @override
  String get shababNotes => 'ملاحظاتي';

  @override
  String get shababNoteHint => 'اكتب ملاحظة. اضغط الساعة لإضافة الوقت الحالي.';

  @override
  String get shababAddTime => 'أضف الوقت الحالي';

  @override
  String get shababUnavailable =>
      'لا يمكن تشغيل هذا المقطع الآن. تحقّق من الاتصال أو حاول لاحقًا.';

  @override
  String get shababRestricted =>
      'هذا المقطع غير متاح داخل وِرد. يمكنك مشاهدته على يوتيوب.';

  @override
  String get shababSearchHint => 'ابحث في الدروس';

  @override
  String get shababNext => 'الدرس التالي';

  @override
  String get planNewPerDay => 'عناصر جديدة يوميًا';

  @override
  String get planNewPerDayHint =>
      'اضبط كل مسار وحده. «تلقائي» يناسب وقتك اليومي. «إيقاف» يوقف الجديد في ذلك المسار وتستمر مراجعته.';

  @override
  String get planCapAuto => 'تلقائي';

  @override
  String get planCapPaused => 'إيقاف';

  @override
  String get trackSection => 'حسب المسار';

  @override
  String get trackMastered => 'محفوظ';

  @override
  String get trackLearning => 'قيد الحفظ';

  @override
  String get trackNotStarted => 'لم يبدأ';

  @override
  String get trackDueToday => 'مراجعة اليوم';

  @override
  String trackRetention(int percent) {
    return 'تذكّر بعد أسبوع أو أكثر: $percent%';
  }

  @override
  String get trackRetentionNone => 'التذكّر بعيد المدى: لم يُقس بعد';

  @override
  String get trackNext7 => 'المراجعة للأيام السبعة القادمة';

  @override
  String get adviceRevisionFirst =>
      'المراجعة أولًا اليوم: المستحق أكثر من وقتك.';

  @override
  String get adviceConsolidate =>
      'التذكّر مؤخرًا ضعيف، فلنقلّل الجديد حتى يثبت.';

  @override
  String get adviceWelcomeBack =>
      'مرحبًا بعودتك. نبدأ اليوم بخفة لتعود بسهولة.';

  @override
  String get adviceReadyForNew => 'التذكّر قوي — يوم مناسب للجديد.';

  @override
  String get adviceTargeted => 'مقطع واحد كان صعبًا؛ سيعود أسرع وبأجزاء أصغر.';

  @override
  String get adviceMaintenance =>
      'أنجزت كل شيء. حافظ على محفوظك أو أضف جديدًا.';

  @override
  String get adviceWhy => 'لماذا هذه الخطة';

  @override
  String get curTitle => 'ابدأ بخطة جاهزة';

  @override
  String get curHint =>
      'تملأ الخيارات أدناه. يمكنك تغيير أي شيء قبل الحفظ، ويبقى سجلك محفوظًا.';

  @override
  String get curJuzAmma => 'جزء عمّ';

  @override
  String get curShortSurahs => 'الفاتحة والسور القصيرة';

  @override
  String get curQuranHadith => 'جزء عمّ + الأربعون النووية';

  @override
  String get curDailyDuas => 'أدعية اليوم أولًا';

  @override
  String get curWholeQuran => 'القرآن كاملًا بخطى ثابتة';

  @override
  String get planChooseHadith => 'اختر الأحاديث';

  @override
  String get planChooseDuas => 'اختر الأدعية';

  @override
  String get planChooseClear => 'مسح';

  @override
  String get planChooseDone => 'تم';

  @override
  String get planChooseSearch => 'بحث';

  @override
  String get planChooseAllHint => 'لم تختر شيئًا: الكل بترتيب الكتاب';

  @override
  String planChosenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $count',
      one: 'تم اختيار 1',
    );
    return '$_temp0';
  }

  @override
  String achRecall(String n, String track) {
    return '$track: $n محفوظة';
  }

  @override
  String achDescRecall(String n, String track) {
    return 'ما زلت تتذكر $n من $track بعد ثلاثة أسابيع.';
  }

  @override
  String get planDoneTitle => 'أتممت حفظ خطتك';

  @override
  String get planDoneBody =>
      'حفظت كل ما في خطتك. تعمل الآن في وضع التثبيت: مراجعات فقط حتى لا تنسى. ابدأ خطة جديدة متى شئت، ولن يضيع شيء.';

  @override
  String get planDoneSummary => 'عرض التقدم';

  @override
  String get planDoneNew => 'خطة جديدة';

  @override
  String get settingsQuietHours => 'ساعات الهدوء';

  @override
  String get settingsQuietHoursDesc =>
      'تنتظر التذكيرات حتى تنتهي ساعات الهدوء. لا يتغير وقت الأذان.';

  @override
  String get settingsQuietFrom => 'من';

  @override
  String get settingsQuietTo => 'إلى';

  @override
  String get lookFeelTitle => 'المظهر والإحساس';

  @override
  String get lookFeelSubtitle =>
      'نمط الصفحات، الاهتزاز، الضبابية، الحركة، الأصوات';

  @override
  String get lookFeelPageStyle => 'نمط الصفحات';

  @override
  String get lookFeelPageStyleDesc =>
      '«سلس» ينقل الصفحات انزلاقًا مثل الآيفون ويتبع إصبعك عند الرجوع. «كلاسيكي» يستخدم أسلوب أندرويد.';

  @override
  String get lookFeelHaptics => 'الاهتزاز';

  @override
  String get lookFeelHapticsDesc =>
      'إحساس مختلف للنقر والعدّ وإتمام المجموعة والأخطاء. يبقى إعداد اهتزاز اللمس في هاتفك ساريًا.';

  @override
  String get lookFeelBlur => 'الضبابية';

  @override
  String get lookFeelBlurDesc =>
      'شريط تبويب شفاف مغبّش، وضبابية خفيفة خلف النوافذ والمعاينات. «تلقائي» يوقفها إذا طلب هاتفك حركة أقل أو تباينًا أعلى.';

  @override
  String get lookFeelMotion => 'الحركة';

  @override
  String get lookFeelMotionDesc =>
      '«مخفّض» يغيّر الشاشات فورًا دون انزلاق أو ارتداد، ويتبع إعداد «إزالة الحركات» في هاتفك.';

  @override
  String get lookFeelAuto => 'تلقائي';

  @override
  String get lookFeelFluid => 'سلس';

  @override
  String get lookFeelClassic => 'كلاسيكي';

  @override
  String get lookFeelOff => 'إيقاف';

  @override
  String get lookFeelOn => 'تشغيل';

  @override
  String get lookFeelLight => 'خفيف';

  @override
  String get lookFeelNormal => 'عادي';

  @override
  String get lookFeelFull => 'كاملة';

  @override
  String get lookFeelReduced => 'مخفّضة';

  @override
  String get lookFeelTextHint =>
      'يُضبط حجم النص داخل كل قارئ (Aa)، وفي قارئ القرآن أيضًا تباعد الأسطر.';

  @override
  String get itemMoreActions => 'إجراءات أخرى';

  @override
  String get itemAddToPlan => 'أضف إلى خطتي';

  @override
  String get itemAddedToPlan => 'أُضيف إلى خطتك';

  @override
  String get itemAlreadyInPlan => 'موجود في خطتك بالفعل';

  @override
  String get itemCopied => 'تم النسخ';

  @override
  String get quranPackPromptTitle => 'تنزيل ترجمة القرآن؟';

  @override
  String quranPackPromptBody(String language) {
    return 'هل تريد تنزيل ترجمة القرآن باللغة $language؟ حجمها نحو 1 ميغابايت وتعمل دون اتصال.';
  }

  @override
  String get quranPackDownloading => 'جارٍ تنزيل ترجمة القرآن…';

  @override
  String get hadithNameHadeethenc => 'موسوعة الأحاديث النبوية';

  @override
  String get hadithDescHadeethenc =>
      'شروحات مبسطة وترجمات واضحة للأحاديث النبوية الصحيحة. من موقع HadeethEnc.';

  @override
  String get downloadsNoPlan =>
      'لا توجد خطة بعد. أنشئ خطة أو اختر القرآن كاملًا.';

  @override
  String get qiblaNoCity => 'لم يتم اختيار مدينة بعد.';

  @override
  String get backupReminderTitle => 'احفظ نسخة من تقدّمك';

  @override
  String get backupReminderBody =>
      'تقدّمك محفوظ على هذا الهاتف فقط. احفظ ملف نسخة احتياطية في Drive أو الملفات أو محادثة، حتى لا تفقده إن ضاع الهاتف.';

  @override
  String get backupReminderAction => 'احفظ النسخة';

  @override
  String get backupReminderLater => 'لاحقًا';

  @override
  String get prayerTodayTitle => 'مواقيت الصلاة اليوم';

  @override
  String get iosInstallTitle => 'أضف «ورد» إلى الشاشة الرئيسية';

  @override
  String get iosInstallBody =>
      'اضغط زر المشاركة في سفاري، ثم «إضافة إلى الشاشة الرئيسية». سيفتح التطبيق بملء الشاشة ويعمل دون اتصال، ولن يمسح سفاري تقدّمك إذا لم تستخدمه مدة.';

  @override
  String get iosInstallDismiss => 'فهمت';
}
