// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'विर्द';

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get commonStart => 'आरंभ करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonDelete => 'हटाएं';

  @override
  String get commonDone => 'हो गया';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonSettings => 'सेटिंग्स';

  @override
  String get navToday => 'आज';

  @override
  String get navQuran => 'क़ुरआन';

  @override
  String get navHadith => 'हदीस';

  @override
  String get readerContinueReading => 'पढ़ना जारी रखें';

  @override
  String get readerStartReading => 'पढ़ना शुरू करें';

  @override
  String progressStepOf(int current, int total) {
    return 'चरण $current / $total';
  }

  @override
  String achievementProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String backupLastAuto(String date) {
    return 'अंतिम स्वचालित बैकअप: $date';
  }

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsBackup => 'बैकअप';

  @override
  String get settingsMonthlyBackupNotice =>
      'मासिक बैकअप इस डिवाइस पर सहेजा गया';

  @override
  String get navHome => 'होम';

  @override
  String get navExplore => 'एक्सप्लोर';

  @override
  String get navDuas => 'दुआएँ';

  @override
  String get navMore => 'और';

  @override
  String get navAlManhaj => 'अल-मन्हज';

  @override
  String get headerProfileTooltip => 'प्रोफ़ाइल और सेटिंग्स';

  @override
  String get headerRemindersTooltip => 'अनुस्मारक';

  @override
  String get locationTitle => 'स्थान';

  @override
  String get locationLoading => 'लोड हो रहा है…';

  @override
  String get locationUseMyLocation => 'मेरा स्थान उपयोग करें';

  @override
  String get locationChooseCity => 'शहर चुनें';

  @override
  String get locationDetecting => 'पता लगाया जा रहा है…';

  @override
  String get todayMyProgress => 'मेरी प्रगति';

  @override
  String get todayGreeting => 'अस्सलामु अलैकुम';

  @override
  String get todayAllDone => 'आज का सब काम पूरा हुआ';

  @override
  String get todayStartSession => 'विर्द शुरू करें';

  @override
  String get todayContinueReading => 'पढ़ना जारी रखें';

  @override
  String get todayKeyInsights => 'मुख्य जानकारी';

  @override
  String get exploreTitle => 'खोजें';

  @override
  String get exploreSectionDuasAdhkar => 'दुआएँ और अज़कार';

  @override
  String get exploreDailyAdhkarTitle => 'दैनिक अज़कार';

  @override
  String get exploreDailyAdhkarDesc => 'सुबह और शाम के अज़कार';

  @override
  String get exploreDuaCollectionsTitle => 'दुआ संग्रह';

  @override
  String get exploreDuaCollectionsDesc => 'परिस्थिति अनुसार दुआएँ';

  @override
  String get moreTitle => 'और';

  @override
  String get moreYourJourney => 'आपकी यात्रा';

  @override
  String get moreProgressTitle => 'प्रगति';

  @override
  String get moreProgressDesc => 'आपकी गतिविधि और आँकड़े';

  @override
  String get moreAchievementsTitle => 'उपलब्धियाँ';

  @override
  String get moreAchievementsDesc => 'आपकी यात्रा में अर्जित मील के पत्थर';

  @override
  String get qiblaTitle => 'क़िबला';

  @override
  String get zakahTitle => 'ज़कात कैलकुलेटर';

  @override
  String get tasbihTitle => 'तस्बीह';

  @override
  String get quranTitle => 'क़ुरआन';

  @override
  String get quranHubTitle => 'पवित्र क़ुरआन';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get knowledgeLibraryTitle => 'ज्ञान पुस्तकालय';

  @override
  String get hadithCollectionsTitle => 'हदीस संग्रह';

  @override
  String get searchTitle => 'खोजें';

  @override
  String get hadithNawawiTitle => 'इमाम नववी की 40 हदीस';

  @override
  String get duasTitle => 'दुआएँ';

  @override
  String get namesOfAllahTitle => 'अल्लाह के 99 नाम';

  @override
  String get libraryTitle => 'पुस्तकालय';

  @override
  String get alManhajTitle => 'अल-मन्हज';

  @override
  String get achievementsTitle => 'उपलब्धियाँ';

  @override
  String get sessionTitle => 'आज का विर्द';

  @override
  String get aboutTitle => 'परिचय';

  @override
  String get downloadsTitle => 'डाउनलोड';

  @override
  String get celebrationPortionComplete => 'आज का हिस्सा पूरा हुआ!';

  @override
  String get exploreSectionStudy => 'अध्ययन और संदर्भ';

  @override
  String get readingSurahCollections => 'सूरह संग्रह';

  @override
  String get readingBeginFatiha => 'अल-फातिहा से शुरू करें';

  @override
  String get readingResume => 'जारी रखें';

  @override
  String get readingSurahIndex => 'सूरह सूची';

  @override
  String get readingBrowseAll => 'सभी 114 सूरहों को ब्राउज़ करें';

  @override
  String get readingIndexList => 'सूची';

  @override
  String get readingMemorization => 'हिफ़्ज़';

  @override
  String get readingMemorizationDesc => 'आपका अंतर-पुनरावृत्ति सत्र';

  @override
  String get commonOpen => 'खोलें';

  @override
  String get commonBrowse => 'ब्राउज़ करें';

  @override
  String get commonExplore => 'खोजें';

  @override
  String get commonReview => 'समीक्षा';

  @override
  String get commonView => 'देखें';

  @override
  String get exploreSearchHint => 'सूरह, दुआएँ और हदीसें खोजें';

  @override
  String get exploreSectionCalcNavigate => 'हिसाब और दिशा';

  @override
  String get exploreSectionReminders => 'समय के अनुसार याद-दिहानियाँ';

  @override
  String get exploreSectionDhikr => 'ज़िक्र और भक्ति';

  @override
  String get exploreHadithDesc => 'सहीह बुख़ारी, मुस्लिम और अन्य';

  @override
  String get exploreKnowledgeDesc =>
      'अक़ीदा, फ़िक़्ह, तफ़सीर और अन्य पर किताबें';

  @override
  String get exploreZakahDesc => 'अपनी फ़र्ज़ ज़कात का हिसाब लगाएँ';

  @override
  String get exploreCalculate => 'हिसाब लगाएँ';

  @override
  String get exploreQiblaDesc => 'काबा की दिशा ज्ञात कीजिए';

  @override
  String get exploreFindQibla => 'क़िबला खोजें';

  @override
  String get exploreMorningAdhkarTitle => 'सुबह के अज़कार';

  @override
  String get exploreMorningAdhkarDesc => 'हिस्नुल मुस्लिम के सुबह के अज़कार';

  @override
  String get exploreEveningAdhkarTitle => 'शाम के अज़कार';

  @override
  String get exploreEveningAdhkarDesc => 'हिस्नुल मुस्लिम के शाम के अज़कार';

  @override
  String get exploreRecite => 'पढ़ें';

  @override
  String get exploreTasbihTitle => 'तस्बीह काउंटर';

  @override
  String get exploreTasbihDesc => 'दैनिक ज़िक्र के लिए डिजिटल काउंटर';

  @override
  String get exploreOpenTasbih => 'तस्बीह खोलें';

  @override
  String get exploreNamesDesc => 'अर्थों के साथ असमा उल-हुस्ना';

  @override
  String get exploreOpenNames => 'नाम खोलें';

  @override
  String get moreLibraryDownloads => 'पुस्तकालय और डाउनलोड';

  @override
  String get moreContentLibraryTitle => 'सामग्री पुस्तकालय';

  @override
  String get moreContentLibraryDesc => 'अनुवाद और संग्रह प्रबंधित करें';

  @override
  String get moreKnowledgeDesc => 'ऑफ़लाइन पढ़ने के लिए इस्लामी पुस्तकें';

  @override
  String get moreAlManhajDesc => 'मार्गदर्शित शिक्षा — जल्द आ रही है';

  @override
  String get moreDiscover => 'खोजें';

  @override
  String get moreSettingsAbout => 'सेटिंग्स और परिचय';

  @override
  String get moreSettingsSubtitle => 'योजना, क़ारी, रंग, सूचनाएँ';

  @override
  String get moreAboutSubtitle => 'संस्था, लाइसेंस और क्रेडिट';

  @override
  String todayGreetingNamed(Object name) {
    return 'अस्सलामु अलैकुम, $name';
  }

  @override
  String get todayGoalDone => 'आज के हिस्से पूरे हो गए';

  @override
  String todayGoalProgress(Object done, Object planned) {
    return 'आज के $planned में से $done हिस्से पूरे';
  }

  @override
  String todayBreakdown(Object newCount, Object reviews, Object minutes) {
    return '$newCount नया · $reviews दोहराव · ~$minutes मिनट';
  }

  @override
  String todayStreakWeek(Object streak, Object completed, Object goal) {
    return '$streak दिन का सिलसिला · इस हफ़्ते $completed/$goal';
  }

  @override
  String get todaySabaq => 'सबक़ (नया)';

  @override
  String get todaySabqi => 'सबक़ी (हाल का दोहराव)';

  @override
  String get todayManzil => 'मंज़िल (पुराना दोहराव)';

  @override
  String get todaySectionContinue => 'जारी रखें';

  @override
  String get todaySectionRecent => 'हालिया गतिविधि';

  @override
  String get todaySectionStreak => 'सिलसिला और झलकियाँ';

  @override
  String get todaySectionRemembrance => 'अज़कार';

  @override
  String get todaySectionTools => 'उपकरण';

  @override
  String get todaySessionInProgress => 'आज का विर्द जारी है';

  @override
  String get todaySessionCompleted => 'आज का विर्द पूरा';

  @override
  String todayUnlocked(Object title) {
    return 'मिला: $title';
  }

  @override
  String get todayCurrentStreak => 'हिफ़्ज़ का सिलसिला';

  @override
  String get todayReadingStreak => 'तिलावत का सिलसिला';

  @override
  String todayStreakDays(int streak) {
    String _temp0 = intl.Intl.pluralLogic(
      streak,
      locale: localeName,
      other: '$streak दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get todayInsightsEmpty =>
      'अपना 7 दिन का गतिविधि चार्ट शुरू करने के लिए\nएक सत्र पूरा करें';

  @override
  String get todayWelcomeBack =>
      'वापसी पर स्वागत है! आसानी से लौटने के लिए आज का नया हिस्सा आधा कर दिया गया है।';

  @override
  String get todayAlManhajTeaser => 'अल-मनहज — जल्द आ रहा है';

  @override
  String get zakahShort => 'ज़कात';

  @override
  String get readerOptions => 'पढ़ने के विकल्प';

  @override
  String get readerMushafMode => 'क्लासिक मुसहफ़ मोड';

  @override
  String get readerMushafModeDesc => 'निरंतर अरबी पृष्ठ लेआउट';

  @override
  String get readerTajweed => 'तजवीद के रंग';

  @override
  String get readerTajweedDesc => 'तजवीद के नियम रंगों में';

  @override
  String get readerTranslation => 'अनुवाद';

  @override
  String get readerTranslationLabel => 'अनुवादः';

  @override
  String get readerTransliteration => 'उच्चारण (लिप्यंतरण)';

  @override
  String get readerTranslationLanguage => 'अनुवाद भाषा';

  @override
  String get readerMoreTranslations => 'पुस्तकालय में अधिक अनुवाद';

  @override
  String get readerFontSize => 'फ़ॉन्ट का आकार';

  @override
  String get readerReciter => 'क़ारी';

  @override
  String get readerAutoPlaySwipe => 'स्वाइप पर ऑटो-प्ले';

  @override
  String get readerAutoPlaySwipeDesc =>
      'अगली आयत पर जाने से उसकी तिलावत अपने-आप चलती है';

  @override
  String readerLangNotDownloaded(Object language) {
    return '$language अभी डाउनलोड नहीं हुई है — इसे लाइब्रेरी से लें।';
  }

  @override
  String get readerPlaySample => 'नमूना सुनें';

  @override
  String get commonDownload => 'डाउनलोड करें';

  @override
  String get commonRead => 'पढ़ना';

  @override
  String get bookReaderTitle => 'पढ़ना';

  @override
  String get bookSearchHint => 'शीर्षक और लेखकों की खोज करें';

  @override
  String get bookNoMatch => 'कोई किताब मेल नहीं खाती';

  @override
  String get bookDownloadConfirmTitle => 'किताब डाउनलोड करें?';

  @override
  String bookDownloadConfirmBody(Object title, Object size) {
    return '\"$title\" $size की है। इसे ऑफ़लाइन पढ़ने के लिए इस डिवाइस में सहेजा जाएगा।';
  }

  @override
  String get surahOpenInReader => 'रीडर में खोलें';

  @override
  String get duaUnknownGroup => 'अज्ञात समूह';

  @override
  String get hadithSearchHint => 'हदीस संख्या या कीवर्ड द्वारा खोजें';

  @override
  String get hadithNoMatch => 'कोई हदीस नहीं मिली';

  @override
  String get duasDailyAdhkar => 'रोज़ के अज़कार';

  @override
  String get duasSearchHint => 'मौक़ा खोजें (जैसे \"सफ़र\", \"नींद\")';

  @override
  String get duasEssential => 'आवश्यक';

  @override
  String get duasByCircumstance => 'परिस्थितियों के अनुसार';

  @override
  String get duasNoMatch => 'कोई मौक़ा नहीं मिला';

  @override
  String get duasCompletedToday => 'आज पूरा';

  @override
  String get duasNotDoneToday => 'आज अभी नहीं किया';

  @override
  String get duasViewMorning => 'सुबह के अज़कार देखें';

  @override
  String get duasViewEvening => 'शाम के अज़कार देखें';

  @override
  String get hadithSearchCollections =>
      'पुस्तक या शीर्षक के अनुसार संग्रह खोजें';

  @override
  String hadithCount(Object count) {
    return '$count हदीसें';
  }

  @override
  String get hadithNawawiDesc =>
      'इस्लाम के मूल सिद्धांतों को कवर करने वाला आवश्यक संकलन';

  @override
  String get hadithStatusDownloaded => 'डाउनलोड हो गया — खोलने के लिए दबाएँ';

  @override
  String get hadithStatusFailed => 'डाउनलोड नहीं हुआ — फिर कोशिश के लिए दबाएँ';

  @override
  String get hadithStatusNotDownloaded => 'डाउनलोड नहीं हुआ';

  @override
  String get hadithCollectionDetails => 'संग्रह का विवरण';

  @override
  String get hadithListSearch => 'हदीस खोजें';

  @override
  String get commonAll => 'सब';

  @override
  String get commonBookmarked => 'बुकमार्क';

  @override
  String get hadithListNoMatch => 'कोई हदीस नहीं मिली';

  @override
  String get tasbihMultiStage => 'चरणबद्ध ज़िक्र';

  @override
  String get tasbihIndividualPresets => 'अलग-अलग अज़कार';

  @override
  String get tasbihTapAnywhere => 'कहीं भी दबाएँ';

  @override
  String get tasbihChooseAnother => 'कोई अन्य पूर्वनिर्धारित चुनें';

  @override
  String tasbihComplete(Object done, Object total) {
    return 'पूर्ण — $done / $total';
  }

  @override
  String get qiblaSetCity =>
      'क़िबला की दिशा जानने के लिए अपना शहर सेट करें — नमाज़ के समय के लिए भी यही स्थान इस्तेमाल होता है।';

  @override
  String qiblaBasedOn(Object city) {
    return '$city पर आधारित — शहर-स्तर का अनुमान, सटीक GPS नहीं।';
  }

  @override
  String qiblaFromNorth(Object degrees) {
    return 'उत्तर से $degrees°';
  }

  @override
  String get qiblaReadingCompass => 'कम्पास पढ़ा जा रहा है…';

  @override
  String qiblaFacing(Object heading, Object qibla) {
    return 'दिशा $heading° — क़िबला $qibla° पर है';
  }

  @override
  String get qiblaNorth => 'उ';

  @override
  String get asmaSearchHint => 'नाम या अर्थ द्वारा खोजें';

  @override
  String get asmaNoMatch => 'कोई मेल नहीं खाता नाम';

  @override
  String get adhkarAllDone => 'सब पूरा हो गया!';

  @override
  String get adhkarMarkCompleted => 'पूरा हुआ चिह्नित करें';

  @override
  String get adhkarReadAgain => 'फिर से पढ़ें';

  @override
  String get adhkarCompletedMorning => 'आपने आज के सुबह के अज़कार पूरे कर लिए।';

  @override
  String get adhkarCompletedEvening => 'आपने आज के शाम के अज़कार पूरे कर लिए।';

  @override
  String adhkarAchievementUnlocked(String names) {
    return 'उपलब्धि प्राप्त हुई: $names';
  }

  @override
  String get progressCurrentStreak => 'मौजूदा सिलसिला';

  @override
  String get progressLongestStreak => 'सबसे लंबा सिलसिला';

  @override
  String get progressDaysConsistent => 'दिन लगातार';

  @override
  String get progressAyahs => 'आयतें';

  @override
  String get progressHadith => 'हदीस';

  @override
  String get progressDuas => 'दुआएँ';

  @override
  String get progressReviewAccuracy => 'दोहराव की सटीकता';

  @override
  String get progressNoReviews => 'अभी कोई दोहराव नहीं';

  @override
  String get progressEstimatedCompletion => 'अनुमानित पूरा होना';

  @override
  String get progressNoPaceData => 'अभी तक पर्याप्त गति डेटा नहीं';

  @override
  String get achievementsQuranicJourney => 'क़ुरआनी सफ़र';

  @override
  String get achievementsPathOfHadith => 'हदीस का मार्ग';

  @override
  String get achievementsDhikrDevotion => 'ज़िक्र और भक्ति';

  @override
  String get achievementsConsistency => 'स्थिरता';

  @override
  String get achievementsUnlocked => 'मिले हुए';

  @override
  String get knowledgePublishedBy =>
      'इस्लामहाउस द्वारा प्रकाशित पुस्तकें, मांग पर डाउनलोड की जा सकती हैं।';

  @override
  String get knowledgeNoBooks => 'अभी तक इस भाषा की कोई किताब नहीं है।';

  @override
  String get libraryQuranAudio => 'कुरान का ऑडियो';

  @override
  String get libraryRecitationDownloads => 'तिलावत ऑडियो डाउनलोड';

  @override
  String get libraryQuranTranslations => 'कुरान के अनुवाद';

  @override
  String get librarySearchLanguages => 'भाषाएँ खोजें';

  @override
  String get libraryHadithCollections => 'हदीस संग्रह';

  @override
  String get libraryDownloaded => 'डाउनलोड किया गया';

  @override
  String get libraryDownloadFailed =>
      'डाउनलोड नहीं हुआ — फिर कोशिश के लिए दबाएँ';

  @override
  String get libraryNotDownloaded => 'डाउनलोड नहीं किया गया';

  @override
  String get almanhajComingSoon =>
      'इस्लामी पढ़ाई का एक व्यवस्थित प्लेटफ़ॉर्म — जल्द आ रहा है, इन्शा अल्लाह। यह सलफ़ की समझ के अनुसार क़ुरआन और सुन्नह पर आधारित क्रमवार कोर्स देगा: मार्गदर्शित स्टडी ट्रैक, जाँचे हुए टेक्स्ट और ऑडियो, और उस्तादों की व्याख्या — सब विर्द की ही तरह संतुलित और अक़ीदा-सुरक्षित अंदाज़ में।';

  @override
  String get almanhajOfflineNote =>
      'विर्द ख़ुद हमेशा ऑफ़लाइन और बिना खाते के रहेगा — कभी साइन-इन नहीं।';

  @override
  String get almanhajSupportTitle => 'इस परियोजना का समर्थन करें';

  @override
  String get almanhajSupportBody =>
      'विर्द में न खाता है, न विज्ञापन, न सर्वर — यह मुफ़्त रहेगा। अगर यह आपके काम आया हो तो यहाँ इसके विकास में मदद कर सकते हैं:';

  @override
  String knowledgeBooksCount(Object count) {
    return '$count किताबें';
  }

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonShare => 'शेयर करें';

  @override
  String get commonClear => 'साफ़ करें';

  @override
  String get commonSurahWord => 'सूरह';

  @override
  String get sessionNothingToDo => 'अभी कुछ नहीं करना है।';

  @override
  String get flowReadOnceMore => 'इसे एक बार फिर से पढ़ें, पूरी तरह से।';

  @override
  String get flowFirstWord =>
      'अब हर पंक्ति का सिर्फ़ पहला शब्द — बाक़ी याद से पढ़ें।';

  @override
  String get flowFullyHidden => 'पूरा छिपा हुआ — याद से पढ़ें।';

  @override
  String get flowListenRepeatAudio =>
      'सुनें और दोहराएँ — तिलावत चलाएँ या ख़ुद पढ़ें, तैयार हों तो «जारी रखें» दबाएँ।';

  @override
  String get flowListenRepeatText =>
      'सुनें और दोहराएँ — पाठ ज़ोर से पढ़ें, फिर जारी रखें।';

  @override
  String get flowPlayRecitation => 'तिलावत चलाएँ';

  @override
  String get flowTapAfterRepeat => 'हर बार दोहराने के बाद दबाएँ';

  @override
  String get flowMeaning => 'अर्थ';

  @override
  String get flowChainRecall =>
      'सिलसिलेवार याद — हर पंक्ति देखने के लिए उसे दबाएँ, और पिछली पंक्ति के आख़िर से अगली की शुरुआत याद करें।';

  @override
  String get flowSelfTest =>
      'ख़ुद जाँचें — पूरा याद से पढ़ें, फिर जाँचने के लिए दिखाएँ।';

  @override
  String get flowReveal => 'दिखाएँ';

  @override
  String get flowNeedsWork => 'और अभ्यास';

  @override
  String get downloadsWebNote =>
      'वेब ऐप ऑडियो स्ट्रीम करता है — ऑफ़लाइन तिलावत के लिए एंड्रॉइड ऐप इंस्टॉल करें।';

  @override
  String get downloadsMyPlan => 'मेरी योजना';

  @override
  String get downloadsFullQuran => 'पूर्ण कुरान';

  @override
  String get downloadsWifiOnly => 'केवल वाई-फाई';

  @override
  String get downloadsPaused => 'रुका हुआ';

  @override
  String get downloadsFailed => 'विफल — दोबारा कोशिश के लिए दबाएँ';

  @override
  String get dataSourcesTitle => 'डेटा स्रोत और लाइसेंस';

  @override
  String get logsTitle => 'निदान और लॉग';

  @override
  String get logsCopied => 'लॉग कॉपी हो गए';

  @override
  String get logsEmpty => 'अभी कोई लॉग दर्ज नहीं हुआ है।';

  @override
  String get planEditTitle => 'कुरान योजना संपादित करें';

  @override
  String get planSelection => 'चयन';

  @override
  String get planWholeQuran => 'पूरा क़ुरआन';

  @override
  String get planSpecificJuz => 'खास पारा';

  @override
  String get planSpecificSurahs => 'खास सूरहें';

  @override
  String get planDirection => 'दिशा';

  @override
  String get planNormalOrder => 'सामान्य क्रम (शुरू से अंत तक)';

  @override
  String get planReversedOrder => 'उलटा क्रम (पहले अन-नस)';

  @override
  String get planDailyMinutes => 'दैनिक मिनट';

  @override
  String get planSaveChanges => 'परिवर्तन सहेजें';

  @override
  String commonMinutesShort(Object count) {
    return '$count मिनट';
  }

  @override
  String flowRepeatedCount(Object done, Object target) {
    return '$target बार में से $done बार दोहराया गया';
  }

  @override
  String get commonStop => 'रोकें';

  @override
  String get flowGotIt => 'याद हो गया';

  @override
  String get settingsResetSure => 'क्या आप पक्का हैं?';

  @override
  String settingsResetBody(Object label) {
    return 'इसे ऐप के भीतर से पूर्ववत नहीं किया जा सकता — आपको मैन्युअल रूप से बैकअप पुनर्स्थापित करना होगा। क्या अब $label प्रगति रीसेट करें?';
  }

  @override
  String get settingsPlan => 'योजना';

  @override
  String get settingsNoQuranSelection =>
      'आपकी वर्तमान योजना में कोई कुरान चयन नहीं है।';

  @override
  String get settingsColour => 'रंग';

  @override
  String get settingsPrayerTimes => 'नमाज़ के समय';

  @override
  String get settingsNotifications => 'सूचनाएँ';

  @override
  String get settingsWebNotifNote =>
      'वेब ऐप बंद होने पर याद-दिहानियाँ भरोसे से नहीं भेज सकता — रोज़ाना और अज़कार की याद-दिहानियों के लिए एंड्रॉइड ऐप इंस्टॉल करें। दुआएँ वाला हिस्सा फिर भी बताता है कि अभी किन अज़कार का समय है।';

  @override
  String get settingsExportData => 'अपना डेटा सहेजें';

  @override
  String get settingsBackupsMonthly =>
      'इस उपकरण पर स्वचालित बैकअप मासिक चलाया जाता है।';

  @override
  String get settingsResetProgress => 'प्रगति रीसेट करें';

  @override
  String get settingsResetEverything => 'सब कुछ रीसेट करें';

  @override
  String get settingsAboutDataSources => 'परिचय और डेटा स्रोत';

  @override
  String get settingsPrayerMethodAuto => 'ऑटो (स्थान के आधार पर)';

  @override
  String get settingsPrayerMethodOnline => 'ऑनलाइन (AlAdhan कैलेंडर)';

  @override
  String get settingsPrayerMethodOffline => 'ऑफ़लाइन (उपकरण पर गणना)';

  @override
  String get settingsDailyReminder => 'दैनिक अनुस्मारक';

  @override
  String get settingsReminderTime => 'याद दिलाने का समय';

  @override
  String get settingsMorningReminder => 'सुबह के अज़कार की याद-दिहानी';

  @override
  String get settingsMorningReminderDesc =>
      'एक शांत याद-दिहानी, फ़ज्र से पूरा होने तक';

  @override
  String get settingsEveningReminder => 'शाम के अज़कार की याद-दिहानी';

  @override
  String get settingsEveningReminderDesc =>
      'एक शांत याद-दिहानी, अस्र से पूरा होने तक';

  @override
  String get settingsStreakReminder => 'सिलसिला टूटने की याद-दिहानी';

  @override
  String get settingsAdhanTone => 'अज़ान की आवाज़';

  @override
  String get settingsChooseAdhanTone => 'अज़ान की आवाज़ चुनें';

  @override
  String get settingsPreviewAdhan => 'अज़ान सुनें';

  @override
  String get settingsRemindAdhanFor =>
      'इन नमाज़ों के लिए अज़ान से याद दिलाएँ (ऊपर स्थान सेट होना ज़रूरी):';

  @override
  String settingsResetTitle(Object label) {
    return '$label प्रगति रीसेट करें?';
  }

  @override
  String settingsResetFirstBody(Object label) {
    return 'यह आपकी $label याद करने की प्रगति को मिटा देगा और इसे सिरे से शुरू करेगा। आपके वर्तमान डेटा का एक बैकअप पहले निर्यात किया जाएगा।';
  }

  @override
  String settingsResetChip(Object label) {
    return '$label रीसेट करें';
  }

  @override
  String settingsSource(Object source) {
    return 'स्रोत: $source';
  }

  @override
  String get settingsStreakReminderDesc =>
      'अगर आज का हिस्सा अभी पूरा नहीं हुआ है, तो आपके रिमाइंडर से 2 घंटे पहले सूचना';

  @override
  String get obDisclaimerTitle => 'स्वागत है — एक छोटी सी बात';

  @override
  String get obDisclaimerBody =>
      'विर्द पूरी तरह ऑफ़लाइन है। आपकी प्रगति इसी डिवाइस पर रहती है — ऐप के किसी भी हिस्से के लिए खाते की ज़रूरत नहीं।';

  @override
  String get commonGotIt => 'ठीक है';

  @override
  String get commonFinish => 'पूरा करें';

  @override
  String get obLanguageTitle => 'भाषा चुनें';

  @override
  String get obLanguageSubtitle => 'विर्द के लिए अपनी भाषा चुनें।';

  @override
  String get obWelcomeTitle => 'विर्द में आपका स्वागत है';

  @override
  String get obWelcomeBody =>
      'क़ुरआन, इमाम नववी की 40 हदीस और रोज़ की दुआएँ अपनी रफ़्तार से याद करें — पूरी तरह ऑफ़लाइन।';

  @override
  String get obNameTitle => 'आपका नाम क्या है?';

  @override
  String get obName => 'नाम';

  @override
  String get obPickIcon => 'आइकन चुनें';

  @override
  String get obRestoreBackup => 'बैकअप से पुनर्स्थापित करें';

  @override
  String obRestoreFailed(Object error) {
    return 'पुनर्स्थापना विफल: $error';
  }

  @override
  String obFinishError(Object error) {
    return 'सेटअप पूरा नहीं हो सका: $error';
  }

  @override
  String get obScopeTitle => 'आप क्या याद करना चाहते हैं?';

  @override
  String get obScopeHadith => 'इमाम नववी की 40 हदीस';

  @override
  String get obScopeAlsoDuas => 'सुबह-शाम के अज़कार भी शामिल करें';

  @override
  String get obScopeAlsoDuasDesc =>
      'सुबह-शाम के अज़कार आपकी याद करने की सूची में जुड़ जाते हैं — दुआएँ टैब से आप कभी भी कोई दुआ जोड़ या हटा सकते हैं।';

  @override
  String get obScopeChooseOne => 'क़ुरआन या हदीस में से कम से कम एक चुनें।';

  @override
  String get obQuranSelTitle => 'कुरान का चयन';

  @override
  String get obQuranSkip => 'आपने क़ुरआन हिफ़्ज़ न करने का चुनाव किया है।';

  @override
  String get obQuranHowMuch => 'कुरान का कितना हिस्सा?';

  @override
  String get obReversedNote =>
      'उल्टा क्रम पारंपरिक \"पीछे से\" तरीका है: पहले तीसवाँ पारा, पहले छोटी सूरहें — शुरुआत में गति बनाने के लिए बढ़िया।';

  @override
  String get obTimeTitle => 'प्रति दिन कितना समय?';

  @override
  String obPaceEstimate(Object duration) {
    return 'इस रफ़्तार से आपका चुना हुआ क़ुरआनी हिस्सा $duration में पूरा हो सकता है।';
  }

  @override
  String get obConsistentTitle => 'नियमित रहें';

  @override
  String get obNotifWeb =>
      'वेब ऐप में सूचनाएँ उपलब्ध नहीं हैं — रिमाइंडर के लिए एंड्रॉइड ऐप इंस्टॉल करें।';

  @override
  String get obMorningReminderDesc => 'फ़ज्र के 30 मिनट बाद';

  @override
  String get obEveningReminderDesc => 'अस्र के 30 मिनट बाद';

  @override
  String get obPrayerAdhan => 'नमाज़ के समय अज़ान';

  @override
  String get obPrayerAdhanDesc =>
      'पाँचों नमाज़ों के समय अज़ान चलाएँ (आपका स्थान ज़रूरी है; हर नमाज़ को सेटिंग्स में अलग से बदल सकते हैं)।';

  @override
  String get obAllSet => 'सब तैयार है';

  @override
  String get obWebAudioNote =>
      'वेब ऐप तिलावत ऑडियो स्ट्रीम करता है, इसलिए यहाँ कुछ डाउनलोड नहीं होगा — पूरी तरह ऑफ़लाइन के लिए एंड्रॉइड ऐप इंस्टॉल करें।';

  @override
  String get obDownloadTitle => 'ऑफ़लाइन उपयोग के लिए डाउनलोड करें';

  @override
  String get obDownloadDesc =>
      'अपनी योजना के लिए तिलावत ऑडियो अभी डाउनलोड करें, ताकि बिना इंटरनेट कनेक्शन के सब चले। आप यह बाद में सेटिंग्स → डाउनलोड से भी कर सकते हैं।';

  @override
  String get obDownloadNow => 'अभी डाउनलोड करें';

  @override
  String get obSkipForNow => 'अभी नहीं';

  @override
  String get obAddlTranslation => 'अतिरिक्त अनुवाद (वैकल्पिक)';

  @override
  String get obAddlTranslationDesc =>
      'साथ दिए गए अंग्रेज़ी अनुवाद के अलावा डाउनलोड करने के लिए एक और भाषा चुनें। आप इसे बाद में बदल सकते हैं।';

  @override
  String obSelectTranslation(Object label) {
    return 'अनुवाद चुनें… ($label)';
  }

  @override
  String get commonBack => 'वापस';

  @override
  String get commonNext => 'अगला';

  @override
  String get commonNone => 'कोई नहीं';

  @override
  String get obSelectJuz => 'पारे चुनें…';

  @override
  String obSelectedJuz(Object count) {
    return 'चुने गए पारे ($count/30) — बदलने के लिए दबाएँ';
  }

  @override
  String get obSelectJuzTitle => 'पारे चुनें';

  @override
  String commonJuzN(Object n) {
    return 'पारा $n';
  }

  @override
  String commonSurahN(Object n) {
    return 'सूरह $n';
  }

  @override
  String get commonSelectAll => 'सभी का चयन करें';

  @override
  String get commonClearAll => 'सब साफ़ करें';

  @override
  String obDoneCount(Object count) {
    return 'पूरा हुआ ($count)';
  }

  @override
  String get obSelectSurahs => 'सूरहें चुनें…';

  @override
  String obSelectedSurahs(Object count) {
    return 'चुनी गई सूरहें ($count/114) — बदलने के लिए दबाएँ';
  }

  @override
  String get obSelectSurahsTitle => 'सूरहें चुनें';

  @override
  String get obSearchSurah => 'सूरह का नाम या नंबर खोजें…';

  @override
  String obErrorSurahs(Object error) {
    return 'सूरहें लोड करने में त्रुटि: $error';
  }

  @override
  String get obSelectTranslationTitle => 'अनुवाद चुनें';

  @override
  String get obHadithCollections => 'हदीस संग्रह (वैकल्पिक)';

  @override
  String get obHadithCollectionsDesc =>
      'इमाम नववी की 40 हदीस हमेशा शामिल हैं। इनमें से कोई बड़ा संग्रह अभी डाउनलोड करें, या बाद में हदीस वाले हिस्से से।';

  @override
  String obSelectHadith(Object count) {
    return 'हदीस संग्रह चुनें… ($count)';
  }

  @override
  String get obSelectHadithTitle => 'हदीस संग्रह चुनें';

  @override
  String get quranSearchHint => 'सूरह का नाम या नंबर खोजें';

  @override
  String quranAyahsCount(Object count) {
    return '$count आयतें';
  }

  @override
  String get quranMeccan => 'मक्की';

  @override
  String get quranMedinan => 'मदनी';

  @override
  String get aboutIntro =>
      'विर्द क़ुरआन, इमाम नववी की 40 हदीस और रोज़ की दुआएँ अपनी रफ़्तार से याद करने का ऑफ़लाइन, विज्ञापन-मुक्त साथी है — किसी खाते की ज़रूरत नहीं।';

  @override
  String get aboutFoundation => 'हमारी बुनियाद';

  @override
  String get aboutFoundationBody =>
      'विर्द अहलुस्सुन्नह वल-जमाअह की समझ और सलफ़ के मनहज के अनुसार सामग्री पेश करता है — फ़िरक़ापरस्ती से दूर, सिर्फ़ प्रामाणिक और हवाले वाले स्रोतों से।';

  @override
  String get aboutLicense => 'लाइसेंस';

  @override
  String get aboutLicenseBody =>
      'विर्द मुफ़्त और ओपन-सोर्स सॉफ़्टवेयर है, GNU जनरल पब्लिक लाइसेंस v3 (GPL-3.0) के तहत।';

  @override
  String get aboutDataSourcesLink => 'डेटा स्रोत और पूर्ण लाइसेंस';

  @override
  String get aboutCredits => 'क्रेडिट और आभार';

  @override
  String get searchHint => 'सूरहों और दुआओं की खोज';

  @override
  String get searchTypePrompt => 'आयतें, हदीस और दुआएँ खोजने के लिए टाइप करें';

  @override
  String get searchSurahs => 'सूरहें';

  @override
  String get citySearchHint => 'शहर की खोज';

  @override
  String get cityCoordManually => 'निर्देशांक मैन्युअल रूप से दर्ज करें';

  @override
  String get cityEnterCoords => 'निर्देशांक दर्ज करें';

  @override
  String get cityLabelOptional => 'लेबल (वैकल्पिक)';

  @override
  String get cityLatitude => 'अक्षांश';

  @override
  String get cityLongitude => 'देशांतर';

  @override
  String get cityCustomLocation => 'कस्टम स्थान';

  @override
  String get cityUseCoords => 'इन निर्देशांक का प्रयोग करें';

  @override
  String get locationCouldNotDetect => 'आपका स्थान पता नहीं लगा सका।';

  @override
  String get locationNoCity =>
      'कोई शहर नहीं चुना गया — 06:00/17:00 के तय याद-दिहानी समय इस्तेमाल हो रहे हैं।';

  @override
  String celebrationStreak(Object count) {
    return '$count-दिन की लकीर';
  }

  @override
  String get zakahCatMonetary => 'नकदी और बचत';

  @override
  String get zakahCatMonetaryBlurb =>
      'नकदी, बैंक बैलेंस और वह रकम जो आपको मिलनी है';

  @override
  String get zakahCatMetals => 'सोना और चांदी';

  @override
  String get zakahCatMetalsBlurb => 'आपके द्वारा दर्ज मूल्य पर वजन के अनुसार';

  @override
  String get zakahCatBusiness => 'व्यवसायिक संपत्ति';

  @override
  String get zakahCatBusinessBlurb =>
      'बिक्री के लिए रखे गए व्यापारिक सामान/सामग्री';

  @override
  String get zakahCatInvestments => 'निवेश और शेयर';

  @override
  String get zakahCatInvestmentsBlurb => 'व्यापार या दीर्घकालिक हिस्सेदारी';

  @override
  String get zakahCatAgriculture => 'कृषि';

  @override
  String get zakahCatAgricultureBlurb => 'फ़सलें और फल (उश्र, जिंस के रूप में)';

  @override
  String get zakahCatLivestock => 'पशुधन';

  @override
  String get zakahCatLivestockBlurb => 'चरने वाले ऊँट, गाय-बैल, भेड़-बकरियाँ';

  @override
  String get zakahCatRikaz => 'रिकाज़';

  @override
  String get zakahCatRikazBlurb => 'दफन खजाना/अचानक मिली धनराशि (20%)';

  @override
  String get zakahSetup => 'सेटअप';

  @override
  String get zakahCurrency => 'मुद्रा';

  @override
  String get zakahNisabBasis => 'निसाब आधार';

  @override
  String get zakahSilverBasis => 'चांदी (595 ग्राम)';

  @override
  String get zakahGoldBasis => 'सोना (85 ग्राम)';

  @override
  String get zakahGoldPrice => 'सोने की कीमत/ ग्राम';

  @override
  String get zakahSilverPrice => 'चांदी की कीमत/ ग्राम';

  @override
  String get zakahWhichApply => 'आप पर क्या लागू होता है?';

  @override
  String get zakahReceivables => 'वसूली (आपको मिलने वाली रकम)';

  @override
  String get zakahDebtsDue => 'तुरंत देय क़र्ज़ (घटाया हुआ)';

  @override
  String get zakahGoldGrams => 'स्वामित्व में सोना (ग्राम)';

  @override
  String get zakahSilverGrams => 'चांदी के स्वामित्व में (ग्राम)';

  @override
  String get zakahTradeGoods => 'व्यापारिक वस्तुओं का मूल्य';

  @override
  String get zakahInvestmentValue => 'ज़कात योग्य निवेश मूल्य';

  @override
  String get zakahRainFed => 'बारिश से सिंचित (10%)';

  @override
  String get zakahIrrigated => 'सिंचाई वाली (5%)';

  @override
  String get zakahHarvestWeight => 'फसल का वजन (किलो)';

  @override
  String get zakahNumberAnimals => 'पशुओं की संख्या';

  @override
  String get zakahFindValue => 'खोज का मूल्य';

  @override
  String get zakahCamels => 'ऊंट';

  @override
  String get zakahCattle => 'गाय-बैल';

  @override
  String get zakahSheepGoats => 'भेड़/बकरी';

  @override
  String get zakahZakatableWealth => 'ज़कात देने योग्य धन';

  @override
  String get zakahNisabThreshold => 'निसाब सीमा';

  @override
  String get zakahMonetaryDue => 'मौद्रिक ज़कात (2.5%)';

  @override
  String get zakahBelowNisabNothing => 'निसाब से कम — कुछ देय नहीं';

  @override
  String get zakahAgricultureBelowNisab => 'कृषि — निसाब से कम';

  @override
  String get zakahLivestock => 'पशुधन';

  @override
  String get zakahBelowNisab => 'निसाब से नीचे';

  @override
  String get zakahLivestockDue => 'मवेशियों की ज़कात';

  @override
  String get zakahRikazDue => 'रिकाज़ (20%)';

  @override
  String get zakahSummary => 'सारांश';

  @override
  String get zakahSelectCategories =>
      'ऊपर दी गई श्रेणियाँ चुनें और अपने मान दर्ज करें।';

  @override
  String get prayerFajr => 'फ़ज्र';

  @override
  String get prayerDhuhr => 'ज़ुहर';

  @override
  String get prayerAsr => 'अस्र';

  @override
  String get prayerMaghrib => 'मग़रिब';

  @override
  String get prayerIsha => 'इशा';

  @override
  String settingsPreviewError(Object error) {
    return 'पूर्वावलोकन नहीं चला सका: $error';
  }

  @override
  String settingsExportError(Object error) {
    return 'निर्यात विफल रहा: $error';
  }

  @override
  String settingsResetDone(Object label) {
    return '$label प्रगति रीसेट हो गई।';
  }

  @override
  String settingsResetError(Object error) {
    return 'रीसेट विफल रहा: $error';
  }

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeAmoled => 'एमोलेड';

  @override
  String get obPreparingPlan => 'आपकी योजना तैयार हो रही है…';

  @override
  String get duaGroupDailyRoutine => 'दैनिक दिनचर्या';

  @override
  String get duaGroupPrayer => 'नमाज़ और मस्जिद';

  @override
  String get duaGroupMorningEveningSleep => 'सुबह, शाम और नींद';

  @override
  String get duaGroupDistressProtection => 'संकट और सुरक्षा';

  @override
  String get duaGroupFoodSocialFamily => 'भोजन, परिवार और सामाजिक जीवन';

  @override
  String get duaGroupIllnessDeath => 'बीमारी और शोक';

  @override
  String get duaGroupTravelHajj => 'यात्रा, हज और उमराह';

  @override
  String get duaGroupRemembranceNature => 'स्मृति और प्रकृति';

  @override
  String duasOccasionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अवसर',
      one: '1 अवसर',
    );
    return '$_temp0';
  }

  @override
  String duasDuaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दुआएँ',
      one: '1 दुआ',
    );
    return '$_temp0';
  }

  @override
  String get hadithCollectionNawawi => 'नववी';

  @override
  String hadithNumbered(int number) {
    return 'हदीस $number';
  }

  @override
  String get hadithNoteSahihayn =>
      'क़ुरआन के बाद दो सबसे प्रामाणिक किताबों में से एक। इसकी हदीसें सहीह मानी जाती हैं।';

  @override
  String get hadithNoteMuwatta =>
      'इमाम मालिक की मुवत्ता — हदीस के सबसे पुराने संग्रहों में से एक। दिखाए गए दर्जे संबंधित मुहाक़्क़िक़ के हैं।';

  @override
  String get hadithNoteSunan =>
      'सुनन का संग्रह, जिसमें अलग-अलग दर्जे की हदीसें हैं। हर हदीस का दर्जा दिखाया गया है — ज़ईफ़ रिवायतों पर भरोसे से पहले जाँच लें।';

  @override
  String get hadithNoteGeneric =>
      'जहाँ स्रोत में दर्जा दिया गया हो, हर हदीस के साथ उसका दर्जा दिखाया जाता है।';

  @override
  String durationMin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String durationHr(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String durationHrMin(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String get durationLessThanDay => 'एक दिन से कम';

  @override
  String durationDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String durationWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सप्ताह',
      one: '1 सप्ताह',
    );
    return '$_temp0';
  }

  @override
  String durationAboutMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count महीने',
      one: 'लगभग 1 महीना',
    );
    return '$_temp0';
  }

  @override
  String durationYearsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल',
      one: '1 साल',
    );
    return '$_temp0';
  }

  @override
  String durationMonthsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने',
      one: '1 महीना',
    );
    return '$_temp0';
  }

  @override
  String durationAbout(String value) {
    return 'लगभग $value';
  }

  @override
  String durationAboutTwo(String first, String second) {
    return 'लगभग $first, $second';
  }

  @override
  String get tourStep1Title => 'पाँच टैब, और एक छठा';

  @override
  String get tourStep1Body =>
      'होम, क़ुरआन, एक्सप्लोर, दुआएँ और «और» नीचे बार पर हैं। किनारे के ठीक पीछे अल-मन्हज देखने के लिए बार को दबाकर बग़ल में स्वाइप करें।';

  @override
  String get tourStep2Title => 'कहीं भी सुनते रहें';

  @override
  String get tourStep2Body =>
      'जब आप क़ुरआन की तिलावत चलाते हैं, तो टैब के ऊपर एक छोटा प्लेयर आ जाता है, ताकि आप दुआएँ या खोजें देखते हुए भी सुनते रहें।';

  @override
  String get tourStep3Title => 'क्या कहाँ है';

  @override
  String get tourStep3Body =>
      'क़ुरआन, हदीस और दुआएँ «पढ़ें» टैब में हैं। क़िबला, ज़कात, तस्बीह और ज्ञान पुस्तकालय «एक्सप्लोर» में हैं।';

  @override
  String get referenceLabel => 'संदर्भ: ';

  @override
  String zakahMetalPriceLabel(String code) {
    return 'प्रति ग्राम धातु की कीमत ($code), मैन्युअल रूप से दर्ज किया गया';
  }

  @override
  String get zakahGeneralNote =>
      'ज़कात उस माल पर फ़र्ज़ है जो निसाब तक पहुँचे और उस पर एक चाँद का साल (हौल) गुज़र जाए। यहाँ की रक़में योजना बनाने के लिए अनुमान हैं — अपनी ख़ास स्थिति के लिए किसी भरोसेमंद आलिम से पूछें।';

  @override
  String get sessionTapNextWord => 'अगले शब्द पर दबाएँ';

  @override
  String get sessionFillBlank => 'रिक्त स्थान भरें';

  @override
  String get sessionRecallFirstLetters => 'इन पहले अक्षरों से आयत याद करें';

  @override
  String get sessionShowFullText => 'पूरा टेक्स्ट दिखाएँ';

  @override
  String get sessionDragOrder => 'आयतों को सही क्रम में खींचें';

  @override
  String get sessionNotQuite => 'अभी नहीं — फिर कोशिश करें';

  @override
  String get sessionCheckOrder => 'क्रम की जाँच करें';

  @override
  String sessionStepOf(int current, int total) {
    return 'कुल $total में से चरण $current';
  }

  @override
  String get sessionReveal => 'दिखाएँ';

  @override
  String get sessionRecallThenReveal =>
      'याद से पढ़ें, फिर जाँचने के लिए दिखाएँ।';

  @override
  String get gradeAgain => 'फिर से';

  @override
  String get gradeHard => 'कठिन';

  @override
  String get gradeGood => 'अच्छा';

  @override
  String get gradeEasy => 'आसान';

  @override
  String sessionAchievementUnlocked(String names) {
    return 'उपलब्धि हासिल हुई: $names';
  }

  @override
  String commonFailedToLoad(String error) {
    return 'लोड नहीं हो सका: $error';
  }

  @override
  String get updateCheck => 'अद्यतन की जाँच करें';

  @override
  String get updateChecking => 'अद्यतन के लिए जाँच...';

  @override
  String get updateAvailableTitle => 'अद्यतन उपलब्ध';

  @override
  String updateAvailableBanner(String version) {
    return 'विर्द $version उपलब्ध है';
  }

  @override
  String get updateNow => 'अद्यतन करें';

  @override
  String get updateLater => 'बाद में';

  @override
  String get updateUpToDate => 'आप नवीनतम संस्करण पर हैं';

  @override
  String get updateDownloading => 'अद्यतन डाउनलोड कर रहा है...';

  @override
  String get quranMarkMemorized => 'याद किया हुआ चिह्नित करें';

  @override
  String get quranMarkMemorizedBody =>
      'इस पूरी सूरह को पहले से याद किया हुआ चिह्नित करें? इसे नए के रूप में दिखाने के बजाय दीर्घकालिक पुनरावलोकन के लिए निर्धारित किया जाएगा।';

  @override
  String get quranMarkMemorizedConfirm => 'याद किया हुआ चिह्नित करें';

  @override
  String get quranMarkedForRevision => 'दीर्घकालिक पुनरावलोकन में जोड़ा गया';

  @override
  String get planIncludeHadith => 'हदीस शामिल करें';

  @override
  String get planIncludeDuas => 'दुआएँ और अज़्कार शामिल करें';

  @override
  String get settingsUseManualTimes => 'नमाज़ के समय मैन्युअल रूप से सेट करें';

  @override
  String get settingsPlayingAdhan => 'अज़ान चल रही है…';

  @override
  String get adhanCallTitle => 'नमाज़ का समय';

  @override
  String adhanCallFor(String salah) {
    return '$salah का समय';
  }

  @override
  String get adhanTapToSilence => 'चुप करने के लिए कहीं भी दबाएँ';

  @override
  String get quranMarkJuzMemorized => 'एक जुज़ को याद किया हुआ चिह्नित करें';

  @override
  String get searchNoResults => 'कोई परिणाम नहीं';

  @override
  String get searchHintAll => 'आयतें, हदीस और दुआएँ खोजें…';

  @override
  String get searchNames => 'अल्लाह के 99 नाम';

  @override
  String notifAdhanTitle(String salah) {
    return '$salah — नमाज़ का समय';
  }

  @override
  String notifAdhanBody(String salah) {
    return '$salah का समय हो गया है।';
  }

  @override
  String get notifDailyTitle => 'आज का हिफ़्ज़';

  @override
  String get notifDailyBody =>
      'सिलसिला जारी रखें — आज के हिस्से के लिए विर्द खोलें।';

  @override
  String get notifMorningBody => 'दिन की शुरुआत में कुछ मिनट ज़िक्र।';

  @override
  String get notifEveningBody => 'दिन ख़त्म होने से पहले कुछ मिनट ज़िक्र।';

  @override
  String get notifStreakTitle => 'सिलसिला ख़तरे में है';

  @override
  String notifStreakBody(int days) {
    return 'अपना $days दिन का सिलसिला बचाने के लिए 2 घंटे बाक़ी हैं।';
  }

  @override
  String get notifStreakBodyNone => 'आज का हिस्सा न भूलें।';

  @override
  String get tasbihCustom => 'अपना';

  @override
  String get tasbihRecent => 'हाल के सत्र';

  @override
  String get tasbihNoSessions => 'अभी कोई सत्र नहीं';

  @override
  String get tasbihCustomTitle => 'अपना ज़िक्र और लक्ष्य';

  @override
  String get tasbihCustomName => 'ज़िक्र (जैसे दुरूद, सुब्हानअल्लाह)';

  @override
  String get tasbihCustomTarget => 'लक्ष्य संख्या';

  @override
  String get audioErrorOffline =>
      'ऑडियो के लिए इंटरनेट कनेक्शन उपलब्ध नहीं है।';

  @override
  String get audioErrorGeneric =>
      'ऑडियो नहीं चल सका। कनेक्शन जाँचें या कोई और क़ारी चुनें।';

  @override
  String get notFoundTitle => 'यह पेज मौजूद नहीं है';

  @override
  String get notFoundBody => 'लिंक पुराना या ग़लत लिखा हो सकता है।';

  @override
  String get notFoundHome => 'होम पर जाएँ';

  @override
  String get backupMonthlySaved => 'मासिक बैकअप इस डिवाइस पर सहेजा गया';

  @override
  String downloadsCount(int done, int total) {
    return '$total में से $done सूरह डाउनलोड हुईं';
  }

  @override
  String downloadsSize(String size) {
    return 'अनुमानित आकार: $size';
  }

  @override
  String get progressJuz => 'पारा';

  @override
  String storageTitle(String mb) {
    return 'लगभग $mb MB डाउनलोड करें?';
  }

  @override
  String get storageBodyUnknown =>
      'यह ब्राउज़र टैब डाउनलोड अपनी जगह में रखता है, जिसे जगह कम होने पर ब्राउज़र मिटा सकता है।';

  @override
  String storageBody(String used, String quota) {
    return 'यह ब्राउज़र टैब अपने $quota MB स्टोरेज में से $used MB पहले ही इस्तेमाल कर रहा है। जगह कम होने पर ब्राउज़र इसे साफ़ कर सकता है — जारी रखें?';
  }

  @override
  String get a11yHiddenWord => 'छिपा हुआ शब्द। दिखाने के लिए दबाएँ।';

  @override
  String get a11yTasbihCounter => 'गिनने के लिए दबाएँ';

  @override
  String get hadithNameBukhari => 'सहीह अल-बुख़ारी';

  @override
  String get hadithNameMuslim => 'सहीह मुस्लिम';

  @override
  String get hadithNameAbudawud => 'सुनन अबू दाऊद';

  @override
  String get hadithNameTirmidhi => 'जामे तिर्मिज़ी';

  @override
  String get hadithNameNasai => 'सुनन नसाई';

  @override
  String get hadithNameIbnmajah => 'सुनन इब्ने माजह';

  @override
  String get hadithNameMalik => 'मुवत्ता इमाम मालिक';

  @override
  String get hadithDescBukhari =>
      'क़ुरआन के बाद सबसे सही किताब, जिसे इमाम मुहम्मद अल-बुख़ारी ने संकलित किया।';

  @override
  String get hadithDescMuslim =>
      'हदीस का दूसरा सबसे सही संग्रह, जिसे इमाम मुस्लिम बिन हज्जाज ने संकलित किया।';

  @override
  String get hadithDescAbudawud =>
      'मुख्य रूप से अहकाम (फ़िक़्ह) की हदीसें, जिसे अबू दाऊद सिजिस्तानी ने संकलित किया।';

  @override
  String get hadithDescTirmidhi =>
      'हर हदीस का दर्जा (सहीह, हसन, ज़ईफ़) बताने के लिए जाना जाता है, जिसे इमाम तिर्मिज़ी ने संकलित किया।';

  @override
  String get hadithDescNasai =>
      'सहीह होने की सख़्त शर्तों के लिए जाना जाता है, जिसे इमाम नसाई ने संकलित किया।';

  @override
  String get hadithDescIbnmajah =>
      'छह बड़ी किताबों में छठी, जिसे इब्ने माजह क़ज़वीनी ने संकलित किया।';

  @override
  String get hadithDescMalik =>
      'हदीस और अहकाम के सबसे पुराने संग्रहों में से एक, इमाम मालिक बिन अनस का।';

  @override
  String get gradeSahih => 'सहीह';

  @override
  String get gradeHasan => 'हसन';

  @override
  String get gradeDaif => 'ज़ईफ़';

  @override
  String get gradeMawdu => 'मौज़ू';

  @override
  String get gradeUngraded => 'दर्जा नहीं दिया';

  @override
  String get gradeCautionDaif =>
      'ज़ईफ़ रिवायत — अहकाम या अक़ीदे में इस पर भरोसा न करें।';

  @override
  String get gradeCautionMawdu =>
      'इसे गढ़ी हुई बताया गया है — इसे नबी ﷺ से न जोड़ें।';

  @override
  String get gradeCautionUngraded =>
      'स्रोत में दर्जा नहीं दिया गया — अमल से पहले जाँच लें।';

  @override
  String get hadithOtherNarrations => 'अन्य रिवायतें';

  @override
  String hadithNarratedBy(String name) {
    return 'रावी: $name';
  }

  @override
  String get hadithUnderstand => 'समझें';

  @override
  String get commonBookmark => 'बुकमार्क';

  @override
  String hadithGetLanguageText(String language) {
    return '$language पाठ पाएँ';
  }

  @override
  String get hadithEnglishOnlyNote =>
      'हदीस का अनुवाद अभी अंग्रेज़ी में है — इस भाषा में अभी कोई जाँचा हुआ अनुवाद नहीं है।';

  @override
  String get hadithDownloadFailed =>
      'डाउनलोड नहीं हुआ। कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get shareAsImage => 'तस्वीर शेयर करें';

  @override
  String get shareAsText => 'टेक्स्ट शेयर करें';

  @override
  String get hijriMonth1 => 'मुहर्रम';

  @override
  String get hijriMonth2 => 'सफ़र';

  @override
  String get hijriMonth3 => 'रबीउल अव्वल';

  @override
  String get hijriMonth4 => 'रबीउस्सानी';

  @override
  String get hijriMonth5 => 'जुमादल ऊला';

  @override
  String get hijriMonth6 => 'जुमादल आख़िरा';

  @override
  String get hijriMonth7 => 'रजब';

  @override
  String get hijriMonth8 => 'शाबान';

  @override
  String get hijriMonth9 => 'रमज़ान';

  @override
  String get hijriMonth10 => 'शव्वाल';

  @override
  String get hijriMonth11 => 'ज़ुलक़ादा';

  @override
  String get hijriMonth12 => 'ज़ुलहिज्जा';

  @override
  String hijriDate(String day, String month, String year) {
    return '$day $month $year हि.';
  }

  @override
  String get settingsHijriDate => 'हिजरी तारीख़ दिखाएँ';

  @override
  String settingsHijriAdjust(String days) {
    return 'हिजरी तारीख़ में बदलाव: $days दिन';
  }

  @override
  String get settingsCrashReports => 'गुमनाम क्रैश रिपोर्ट भेजें';

  @override
  String get settingsCrashReportsDesc =>
      'सिर्फ़ गड़बड़ी और ऐप का वर्ज़न — आपके या आप क्या पढ़ते हैं इसके बारे में कुछ नहीं। जब तक आप चालू न करें, बंद रहेगा।';

  @override
  String get khatmahTitle => 'ख़त्म-ए-क़ुरआन योजना';

  @override
  String get khatmahDesc =>
      'अपनी चुनी हुई तारीख़ तक पूरा क़ुरआन पढ़ें, रोज़ एक हिस्सा।';

  @override
  String khatmahDays(int days) {
    return '$days दिन';
  }

  @override
  String khatmahFinishBy(String date) {
    return '$date तक पूरा';
  }

  @override
  String get khatmahPickDate => 'पूरा करने की तारीख़ चुनें';

  @override
  String get khatmahStart => 'योजना शुरू करें';

  @override
  String khatmahDayOf(int day, int days) {
    return 'दिन $day / $days';
  }

  @override
  String khatmahRange(String from, String to) {
    return '$from से $to तक';
  }

  @override
  String get khatmahShare => 'योजना का लिंक शेयर करें';

  @override
  String khatmahShareText(int days, String date) {
    return '$date से शुरू करके $days दिन में पूरा क़ुरआन पढ़ने में मेरे साथ जुड़ें:';
  }

  @override
  String get khatmahJoinTitle => 'इस योजना से जुड़ें?';

  @override
  String khatmahJoinBody(int days, String date) {
    return 'पूरा क़ुरआन $days दिन में, $date से शुरू।';
  }

  @override
  String get khatmahJoin => 'जुड़ें';

  @override
  String get khatmahStop => 'योजना बंद करें';

  @override
  String get khatmahMarkDone => 'पढ़ लिया';

  @override
  String khatmahStartsOn(String date) {
    return '$date को शुरू होगी';
  }

  @override
  String get khatmahFinished => 'योजना पूरी — अल्लाह क़बूल फ़रमाए।';

  @override
  String khatmahDayN(int day) {
    return 'दिन $day';
  }

  @override
  String get libDiscAqeedah => 'अक़ीदा';

  @override
  String get libDiscTafsir => 'तफ़सीर';

  @override
  String get libDiscHadith => 'हदीस';

  @override
  String get libDiscFiqh => 'फ़िक़्ह';

  @override
  String get libDiscSeerah => 'सीरत';

  @override
  String get libDiscAdab => 'आदाब और अख़लाक़';

  @override
  String get libDiscDawah => 'दावत';

  @override
  String get libDiscArabic => 'अरबी भाषा';

  @override
  String hadithGradedBy(Object name) {
    return '$name द्वारा दर्जा';
  }

  @override
  String hadithOtherGrades(Object list) {
    return 'अन्य विद्वान: $list';
  }

  @override
  String get bookmarksTitle => 'बुकमार्क';

  @override
  String get bookmarksDesc => 'आपकी सहेजी गई आयतें और हदीसें';

  @override
  String get bookmarksEmpty =>
      'अभी कोई बुकमार्क नहीं। किसी आयत या हदीस पर बुकमार्क आइकन दबाएँ, वह यहाँ सहेजी जाएगी।';

  @override
  String get navRead => 'पढ़ें';

  @override
  String get readHubQuranDesc => '114 सूरह, रीडर और तिलावत';

  @override
  String get readHubHadithDesc => 'नववी 40 और सात संग्रह';

  @override
  String get readHubDuasDesc => 'हिस्नुल मुस्लिम, सुबह और शाम के अज़कार';

  @override
  String get sessionStageLearn => 'सीखें';

  @override
  String get sessionStageRecall => 'याद करें';

  @override
  String get sessionStageTest => 'जाँचें';

  @override
  String get flowGradeHint =>
      '«और अभ्यास» इसे जल्दी वापस लाता है, «याद हो गया» अंतराल बढ़ाता है।';

  @override
  String get brandTagline => 'सीखें · याद करें · बढ़ें';

  @override
  String get dataSourcesIntro =>
      'विर्द क़ुरआन, हदीस और दुआ का पाठ केवल इन्हीं स्रोतों से, बिना बदलाव के दिखाता है। किसी स्रोत की साइट खोलने के लिए उसे दबाएँ।';

  @override
  String get dataSourcesRecitation => 'तिलावत ऑडियो';

  @override
  String get dataSourcesFonts => 'फ़ॉन्ट और ध्वनियाँ';

  @override
  String get paletteEvergreen => 'सदाबहार हरा और हाथीदाँत';

  @override
  String get paletteClassic => 'क्लासिक पन्ना और सुनहरा';

  @override
  String get paletteForest => 'गहरा वन और पीतल';

  @override
  String get paletteJade => 'जेड और शैंपेन';

  @override
  String get paletteMidnightEmerald => 'मध्यरात्रि पन्ना';

  @override
  String get paletteSage => 'सेज और कागज़';

  @override
  String get paletteTeal => 'सागर टील';

  @override
  String get paletteSapphire => 'शाही नीलम और सुनहरा';

  @override
  String get paletteSand => 'मरुस्थल रेत';

  @override
  String get paletteRuby => 'उस्मानी माणिक और गुलाबी सोना';

  @override
  String get palettePlum => 'साँझ बैंगनी';

  @override
  String get readerLineSpacing => 'पंक्तियों के बीच दूरी';

  @override
  String get dataSourcesYourContent => 'इस डिवाइस पर';

  @override
  String get dataSourcesAppVersion => 'ऐप संस्करण';

  @override
  String get dataSourcesNoChange =>
      'हर संस्करण ठीक वैसा ही दिखाया जाता है जैसा प्रकाशित हुआ। हदीसों के दर्जे स्रोत में बताए गए विद्वानों के हैं।';

  @override
  String get commonUndo => 'वापस लें';

  @override
  String adhkarCounterLabel(Object count, Object total) {
    return '$total में से $count गिने गए। गिनने के लिए दबाएँ।';
  }

  @override
  String get commonPause => 'रोकें';

  @override
  String get commonPlay => 'चलाएँ';

  @override
  String get commonPrevious => 'पिछला';

  @override
  String get achFirstAyah => 'पहले क़दम';

  @override
  String get achFirstSurah => 'एक पूरी सूरह';

  @override
  String achJuz(Object n) {
    return 'पारा $n पूरा';
  }

  @override
  String achHadith(Object n) {
    return '$n हदीसें';
  }

  @override
  String achDuas(Object n) {
    return '$n दुआएँ';
  }

  @override
  String achStreak(Object n) {
    return '$n दिन का सिलसिला';
  }

  @override
  String get achEarlyBird => 'सुबह जल्दी उठने वाला';

  @override
  String get achNightOwl => 'देर रात जागने वाला';

  @override
  String get achAdhkar7 => 'अज़कार की पाबंदी';

  @override
  String get achPlanComplete => 'योजना पूरी';

  @override
  String get hadithArabicMissing => 'इस रिवायत का अरबी पाठ स्रोत में नहीं है।';

  @override
  String get hadithTranslationMissing =>
      'स्रोत में इस रिवायत का अनुवाद नहीं है।';

  @override
  String get hadithShownInEnglish =>
      'स्रोत में आपकी भाषा में नहीं है — अंग्रेज़ी में दिखाया गया है।';

  @override
  String get bookNotDownloaded =>
      'यह किताब डाउनलोड नहीं है। पहले लाइब्रेरी से डाउनलोड करें, फिर यहाँ खोलें।';

  @override
  String get epubNoChapters => 'इस किताब में कोई अध्याय नहीं है।';

  @override
  String get epubContents => 'विषय-सूची';

  @override
  String planSaveError(Object error) {
    return 'योजना सहेजी नहीं जा सकी: $error';
  }

  @override
  String locationSetTo(Object name) {
    return 'स्थान सेट हुआ: $name।';
  }

  @override
  String hadithCitedAs(Object n) {
    return 'आम हवाला: $n';
  }

  @override
  String get achDescFirstAyah => 'आयतों का पहला हिस्सा याद करें।';

  @override
  String get achDescFirstSurah => 'एक पूरी सूरह याद करें।';

  @override
  String achDescJuz(Object n) {
    return 'पारा $n पूरा याद करें।';
  }

  @override
  String achDescHadith(Object n) {
    return 'इमाम नववी की 40 में से $n हदीसें याद करें।';
  }

  @override
  String achDescDuas(Object n) {
    return '$n दुआएँ याद करें।';
  }

  @override
  String achDescStreak(Object n) {
    return '$n दिन का सिलसिला बनाए रखें।';
  }

  @override
  String get achDescEarlyBird => 'फ़ज्र से पहले एक विर्द पूरा करें।';

  @override
  String get achDescNightOwl => 'देर रात एक विर्द पूरा करें।';

  @override
  String get achDescAdhkar7 => 'लगातार 7 दिन सुबह के अज़कार पूरे करें।';

  @override
  String get achDescPlanComplete => 'अपनी योजना का सब कुछ याद करें।';

  @override
  String epubChapterN(Object n) {
    return 'अध्याय $n';
  }

  @override
  String get todayDoMore => 'थोड़ा और याद करें';

  @override
  String get toneDefaultSound => 'सामान्य आवाज़';

  @override
  String get toneAdhan => 'अज़ान';

  @override
  String get qiblaAligned => 'आपका रुख़ क़िबला की ओर है';

  @override
  String get qiblaCalibrate =>
      'कम्पास को कैलिब्रेट करना है: फ़ोन को कुछ बार 8 के आकार में घुमाएँ, धातु और चुंबक से दूर।';

  @override
  String get qiblaBasicCompass =>
      'साधारण कम्पास मोड: फ़ोन को सीधा लिटाकर रखें। दिशा में कुछ डिग्री का अंतर हो सकता है।';

  @override
  String get gradeAgainHint => 'याद नहीं आया';

  @override
  String get gradeHardHint => 'मुश्किल से याद आया';

  @override
  String get gradeGoodHint => 'सही याद आया';

  @override
  String get gradeEasyHint => 'बिल्कुल आसानी से';

  @override
  String get gradeNextToday => 'आज फिर';

  @override
  String gradeNextDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन बाद',
      one: '1 दिन बाद',
    );
    return '$_temp0';
  }

  @override
  String tasbihSource(Object ref) {
    return 'स्रोत: $ref';
  }

  @override
  String get tasbihPersonalTarget =>
      'निजी लक्ष्य, सुन्नत में आई हुई संख्या नहीं';

  @override
  String get settingsHaptics => 'छूने पर हल्का कंपन';

  @override
  String get settingsSounds => 'हल्की आवाज़ें';

  @override
  String get settingsSoundsDesc =>
      'तस्बीह पर हल्की टिक और पूरा होने पर छोटी धुन। क़ुरआन की तिलावत के दौरान कभी नहीं बजती।';

  @override
  String commonShowAll(int count) {
    return 'सभी देखें ($count)';
  }

  @override
  String get commonShowLess => 'कम दिखाएँ';

  @override
  String get commonJuzWord => 'पारा';

  @override
  String get tasbihGenericDhikr => 'ज़िक्र';

  @override
  String get bookOpenTabFailed =>
      'किताब नहीं खुल सकी। हो सकता है ब्राउज़र ने नया टैब रोक दिया हो।';

  @override
  String nowPlayingSurahAyah(int surah, int ayah) {
    return 'सूरह $surah · आयत $ayah';
  }

  @override
  String get shababTitle => 'शबाब अस-सुन्नह';

  @override
  String get shababSubtitle => 'पाठ और शृंखलाएँ';

  @override
  String get shababSeries => 'सीरीज़';

  @override
  String get shababLatest => 'और पाठ';

  @override
  String get shababWatch => 'यूट्यूब पर देखें';

  @override
  String get shababOpenChannel => 'चैनल खोलें';

  @override
  String get shababDraft => 'शुरुआती सूची। शबाब अस-सुन्नह से पुष्टि हो रही है।';

  @override
  String shababLessonCount(int count) {
    return '$count पाठ';
  }

  @override
  String get shababTopicPrayer => 'नमाज़';

  @override
  String get shababTopicAqeedah => 'अक़ीदा';

  @override
  String get shababTopicQuran => 'क़ुरआन';

  @override
  String get shababTopicHadith => 'हदीस';

  @override
  String get shababTopicCharacter => 'दिल और अख़लाक़';

  @override
  String get shababTopicRamadan => 'रमज़ान और ज़कात';

  @override
  String get shababTopicGeneral => 'सामान्य';

  @override
  String get recitationTitle => 'मेरी तिलावत जाँचें (बीटा)';

  @override
  String get recitationIntro =>
      'याद से तिलावत करें। विर्द आपके फ़ोन पर सुनता है और छूटे या ज़्यादा शब्द दिखाता है। यह तजवीद नहीं जाँचता, और रिकॉर्डिंग आपके फ़ोन से बाहर नहीं जाती।';

  @override
  String get recitationDownload => 'स्पीच मॉडल डाउनलोड करें (78 MB)';

  @override
  String get recitationStart => 'तिलावत शुरू करें';

  @override
  String get recitationStop => 'हो गया';

  @override
  String get recitationListening => 'सुन रहा है…';

  @override
  String get recitationWorking => 'जाँच हो रही है…';

  @override
  String recitationScore(int percent) {
    return '$percent% शब्द सुने गए';
  }

  @override
  String get recitationLegend => 'धूसर: छूटा। लाल: पाठ में नहीं।';

  @override
  String get recitationNoMic => 'इसके लिए विर्द को माइक्रोफ़ोन चाहिए।';

  @override
  String get recitationFailed => 'जाँच नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get commonTryAgain => 'फिर कोशिश करें';

  @override
  String get updateFailedNetwork =>
      'डाउनलोड रुक गया। कनेक्शन जाँचकर फिर कोशिश करें; यह वहीं से जारी रहेगा जहाँ रुका था।';

  @override
  String get updateFailedCorrupt =>
      'डाउनलोड किया गया अपडेट खराब था और हटा दिया गया। कृपया फिर कोशिश करें।';

  @override
  String get updateFailedIdentity =>
      'यह अपडेट फ़ाइल इंस्टॉल ऐप से मेल नहीं खाती, इसलिए इंस्टॉल नहीं की गई। आपका डेटा सुरक्षित है।';

  @override
  String get recitationPrivacy =>
      'यह इसी फ़ोन पर रहता है। कुछ भी सहेजा या भेजा नहीं जाता।';

  @override
  String get recitationWaiting => 'सुन रहा है… तैयार हों तो शुरू करें';

  @override
  String get recitationPausedHint => 'आराम से — जब चाहें जारी रखें';

  @override
  String get recitationPause => 'रोकें';

  @override
  String get recitationResume => 'जारी रखें';

  @override
  String get recitationFinish => 'समाप्त';

  @override
  String get recitationRetry => 'फिर से';

  @override
  String get recitationHearCorrect => 'तिलावत सुनें';

  @override
  String get recitationWaitLabel => 'इतने विराम के बाद समाप्त';

  @override
  String recitationSeconds(String s) {
    return '$s से.';
  }

  @override
  String recitationResult(int correct, int total) {
    return '$total में से $correct शब्द लिखे अनुसार';
  }

  @override
  String recitationUncertain(int n) {
    return '$n का भरोसेमंद आकलन नहीं हो सका';
  }

  @override
  String get recitationNothingHeard =>
      'कोई तिलावत सुनाई नहीं दी। माइक जाँचकर फिर कोशिश करें।';

  @override
  String get recitationKeyMissed => 'सुनाई नहीं दिया';

  @override
  String get recitationKeyPossible => 'संभावित गलती — सुनें और दोहराएँ';

  @override
  String get recitationKeyUnsure => 'आकलन नहीं हो सका';

  @override
  String get recitationKeyExtra => 'अतिरिक्त या दोहराया';

  @override
  String get recitationTeacherNote =>
      'यह अभ्यास में मदद है। तजवीद जाँचने के लिए किसी योग्य उस्ताद को सुनाएँ।';

  @override
  String get tajweedSheetTitle => 'इस आयत में तजवीद';

  @override
  String get tajweedPendingReview =>
      'नियमों की व्याख्या अभी योग्य उस्ताद की समीक्षा की प्रतीक्षा में है। रंग पाठ के नियम दिखाते हैं, आपकी तिलावत नहीं जाँचते।';

  @override
  String get shababContinueWatching => 'देखना जारी रखें';

  @override
  String get shababSaved => 'सहेजे गए';

  @override
  String get shababSave => 'सहेजें';

  @override
  String get shababUnsave => 'सहेजा ✓';

  @override
  String get shababNotes => 'मेरे नोट्स';

  @override
  String get shababNoteHint =>
      'नोट लिखें। मौजूदा समय जोड़ने के लिए घड़ी दबाएँ।';

  @override
  String get shababAddTime => 'मौजूदा समय जोड़ें';

  @override
  String get shababUnavailable =>
      'यह वीडियो अभी नहीं चल सकता। कनेक्शन जाँचें या बाद में कोशिश करें।';

  @override
  String get shababRestricted =>
      'यह वीडियो विर्द के अंदर उपलब्ध नहीं है। आप इसे यूट्यूब पर देख सकते हैं।';

  @override
  String get shababSearchHint => 'पाठ खोजें';

  @override
  String get shababNext => 'अगला पाठ';

  @override
  String get planNewPerDay => 'रोज़ नए हिस्से';

  @override
  String get planNewPerDayHint =>
      'हर हिस्सा अलग तय करें। «ऑटो» आपके रोज़ के समय के हिसाब से है। «रोकें» से उस हिस्से में नया पाठ रुकता है, दोहराई जारी रहती है।';

  @override
  String get planCapAuto => 'ऑटो';

  @override
  String get planCapPaused => 'रोकें';

  @override
  String get trackSection => 'हिस्सेवार';

  @override
  String get trackMastered => 'याद';

  @override
  String get trackLearning => 'सीख रहे';

  @override
  String get trackNotStarted => 'शुरू नहीं';

  @override
  String get trackDueToday => 'आज दोहराना';

  @override
  String trackRetention(int percent) {
    return 'एक हफ़्ते या ज़्यादा बाद याद: $percent%';
  }

  @override
  String get trackRetentionNone => 'लंबे समय की याद: अभी मापी नहीं गई';

  @override
  String get trackNext7 => 'अगले 7 दिन की दोहराई';

  @override
  String get adviceRevisionFirst =>
      'आज पहले दोहराई: समय से ज़्यादा दोहराई बाक़ी है।';

  @override
  String get adviceConsolidate =>
      'हाल की याद कमज़ोर रही, इसलिए पक्का होने तक नया कम।';

  @override
  String get adviceWelcomeBack =>
      'वापसी पर स्वागत। आज हल्की शुरुआत ताकि आसानी से फिर शुरू हो।';

  @override
  String get adviceReadyForNew => 'याद मज़बूत रही — नया पाठ लेने का अच्छा दिन।';

  @override
  String get adviceTargeted =>
      'एक हिस्सा कठिन रहा; यह जल्दी और छोटे भागों में लौटेगा।';

  @override
  String get adviceMaintenance =>
      'सब पूरा। याद किया ताज़ा रखें या कुछ नया जोड़ें।';

  @override
  String get adviceWhy => 'यह योजना क्यों';

  @override
  String get curTitle => 'तैयार योजना से शुरू करें';

  @override
  String get curHint =>
      'नीचे के विकल्प भर देता है। सहेजने से पहले कुछ भी बदल सकते हैं; आपका रिकॉर्ड बना रहता है।';

  @override
  String get curJuzAmma => 'जुज़ अम्म';

  @override
  String get curShortSurahs => 'अल-फ़ातिहा और छोटी सूरतें';

  @override
  String get curQuranHadith => 'जुज़ अम्म + चालीस हदीस';

  @override
  String get curDailyDuas => 'रोज़ की दुआएँ पहले';

  @override
  String get curWholeQuran => 'पूरा क़ुरआन, स्थिर गति';

  @override
  String get planChooseHadith => 'हदीस चुनें';

  @override
  String get planChooseDuas => 'दुआएँ चुनें';

  @override
  String get planChooseClear => 'साफ़ करें';

  @override
  String get planChooseDone => 'हो गया';

  @override
  String get planChooseSearch => 'खोजें';

  @override
  String get planChooseAllHint => 'कुछ नहीं चुना: सभी, किताब के क्रम में';

  @override
  String planChosenCount(int count) {
    return '$count चुने गए';
  }

  @override
  String achRecall(String n, String track) {
    return '$track: $n याद';
  }

  @override
  String achDescRecall(String n, String track) {
    return 'तीन हफ़्ते बाद भी $track में से $n याद हैं।';
  }

  @override
  String get planDoneTitle => 'आपका प्लान याद हो गया';

  @override
  String get planDoneBody =>
      'आपके प्लान का सब कुछ याद हो गया। अब सिर्फ़ दोहराई होगी ताकि भूलें नहीं। जब चाहें नया प्लान शुरू करें, कुछ नहीं खोएगा।';

  @override
  String get planDoneSummary => 'प्रगति देखें';

  @override
  String get planDoneNew => 'नया प्लान';

  @override
  String get settingsQuietHours => 'शांत समय';

  @override
  String get settingsQuietHoursDesc =>
      'रिमाइंडर शांत समय ख़त्म होने तक रुकेंगे। अज़ान का समय नहीं बदलता।';

  @override
  String get settingsQuietFrom => 'से';

  @override
  String get settingsQuietTo => 'तक';

  @override
  String get lookFeelTitle => 'रूप और अनुभव';

  @override
  String get lookFeelSubtitle => 'पेज शैली, कंपन, धुंधलापन, गति, आवाज़ें';

  @override
  String get lookFeelPageStyle => 'पेज शैली';

  @override
  String get lookFeelPageStyleDesc =>
      '«फ़्लूइड» पेज को आईफ़ोन की तरह खिसकाता है और वापस जाते समय उंगली के साथ चलता है। «क्लासिक» एंड्रॉयड का अपना तरीका है।';

  @override
  String get lookFeelHaptics => 'कंपन';

  @override
  String get lookFeelHapticsDesc =>
      'टैप, गिनती, सेट पूरा होने और गलती के लिए अलग अनुभव। फ़ोन की अपनी टच-कंपन सेटिंग भी लागू रहती है।';

  @override
  String get lookFeelBlur => 'धुंधलापन';

  @override
  String get lookFeelBlurDesc =>
      'धुंधला टैब बार, और शीट व प्रीव्यू के पीछे हल्का धुंधलापन। «ऑटो» फ़ोन में कम गति या ज़्यादा कंट्रास्ट होने पर इसे बंद कर देता है।';

  @override
  String get lookFeelMotion => 'गति';

  @override
  String get lookFeelMotionDesc =>
      '«कम» स्क्रीन को बिना खिसके या उछले तुरंत बदलता है। यह फ़ोन की «एनिमेशन हटाएँ» सेटिंग भी मानता है।';

  @override
  String get lookFeelAuto => 'ऑटो';

  @override
  String get lookFeelFluid => 'फ़्लूइड';

  @override
  String get lookFeelClassic => 'क्लासिक';

  @override
  String get lookFeelOff => 'बंद';

  @override
  String get lookFeelOn => 'चालू';

  @override
  String get lookFeelLight => 'हल्का';

  @override
  String get lookFeelNormal => 'सामान्य';

  @override
  String get lookFeelFull => 'पूरी';

  @override
  String get lookFeelReduced => 'कम';

  @override
  String get lookFeelTextHint =>
      'टेक्स्ट का आकार हर रीडर के अंदर (Aa) से बदलें। क़ुरआन रीडर में पंक्तियों की दूरी भी है।';

  @override
  String get itemMoreActions => 'और विकल्प';

  @override
  String get itemAddToPlan => 'मेरे प्लान में जोड़ें';

  @override
  String get itemAddedToPlan => 'आपके प्लान में जुड़ गया';

  @override
  String get itemAlreadyInPlan => 'पहले से आपके प्लान में है';

  @override
  String get itemCopied => 'कॉपी हो गया';

  @override
  String get quranPackPromptTitle => 'क़ुरआन का अनुवाद डाउनलोड करें?';

  @override
  String quranPackPromptBody(String language) {
    return 'क्या आप $language में क़ुरआन का अनुवाद डाउनलोड करना चाहते हैं? यह लगभग 1 MB है और ऑफ़लाइन चलता है।';
  }

  @override
  String get quranPackDownloading => 'क़ुरआन का अनुवाद डाउनलोड हो रहा है…';

  @override
  String get hadithNameHadeethenc =>
      'नबी सल्लल्लाहु अलैहि व सल्लम की अनुवादित हदीसों का विश्वकोश';

  @override
  String get hadithDescHadeethenc =>
      'नबी सल्लल्लाहु अलैहि व सल्लम की सहीह हदीसों का सरलीकृत स्पष्टीकरण और स्पष्ट अनुवाद। HadeethEnc से।';

  @override
  String get downloadsNoPlan =>
      'अभी कोई योजना नहीं है। योजना बनाएँ या पूरा क़ुरआन चुनें।';

  @override
  String get qiblaNoCity => 'अभी कोई शहर नहीं चुना गया।';

  @override
  String get backupReminderTitle => 'अपनी प्रगति का बैकअप लें';

  @override
  String get backupReminderBody =>
      'आपकी प्रगति सिर्फ़ इसी फ़ोन पर है। बैकअप फ़ाइल Drive, Files या किसी चैट में सहेजें, ताकि फ़ोन खोने पर यह न खोए।';

  @override
  String get backupReminderAction => 'बैकअप सहेजें';

  @override
  String get backupReminderLater => 'बाद में';

  @override
  String get prayerTodayTitle => 'आज की नमाज़ के समय';

  @override
  String get iosInstallTitle => 'Wird को होम स्क्रीन पर जोड़ें';

  @override
  String get iosInstallBody =>
      'Safari में Share बटन दबाएँ, फिर \"Add to Home Screen\"। इसके बाद Wird पूरी स्क्रीन पर खुलेगा, ऑफ़लाइन चलेगा, और कुछ समय इस्तेमाल न करने पर Safari आपकी प्रगति नहीं मिटाएगा।';

  @override
  String get iosInstallDismiss => 'समझ गया';
}
