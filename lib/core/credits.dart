/// Every upstream content/data source this app bundles or downloads from,
/// with a link — surfaced in-app (About → Credits, Settings → Data
/// sources) and mirrored in `README.md`'s Credits section. Keep this list
/// and `DATA_SOURCES.md`'s license-summary table in sync.
library;

/// What a source provides — used to group the Data sources screen.
enum CreditCategory { quran, hadith, duas, recitation, books, prayer, design }

class CreditEntry {
  const CreditEntry({
    required this.name,
    required this.url,
    required this.note,
    required this.category,
    this.licence,
  });

  final String name;
  final String url;

  /// Developer note (English); not shown on the user-facing screen.
  final String note;
  final CreditCategory category;

  /// Short licence label, when the source states one.
  final String? licence;
}

const List<CreditEntry> credits = [
  CreditEntry(
    name: 'Tanzil.net',
    url: 'https://tanzil.net',
    category: CreditCategory.quran,
    note: 'The original Quran text/translation project the bundled '
        'Uthmani encoding and transliteration are ultimately sourced '
        'from.',
  ),
  CreditEntry(
    name: 'risan / quran-json',
    url: 'https://github.com/risan/quran-json',
    category: CreditCategory.quran,
    licence: 'CC BY-SA 4.0',
    note: 'Bundled Quran Arabic text, English translation, and '
        'transliteration (CC BY-SA 4.0).',
  ),
  CreditEntry(
    name: 'fawazahmed0 / quran-api & hadith-api',
    url: 'https://github.com/fawazahmed0/quran-api',
    category: CreditCategory.quran,
    note: 'Additional Quran translation packs, the Nawawi English '
        'translation, and the downloadable Hadith collections.',
  ),
  CreditEntry(
    name: 'semarketir / quranjson',
    url: 'https://github.com/semarketir/quranjson',
    category: CreditCategory.quran,
    licence: 'MIT',
    note: 'Juz (para) boundary metadata (MIT).',
  ),
  CreditEntry(
    name: 'fawazahmed0 / hadith-api',
    url: 'https://github.com/fawazahmed0/hadith-api',
    category: CreditCategory.hadith,
    note: 'The seven downloadable hadith collections with grades.',
  ),
  CreditEntry(
    name: 'HadeethEnc — Encyclopedia of Translated Prophetic Hadiths',
    url: 'https://hadeethenc.com',
    category: CreditCategory.hadith,
    note: 'The downloadable Encyclopedia of Translated Prophetic Hadiths '
        '(text, grade and explanation in every app language); Nawawi 40 '
        'Arabic summaries and some translations; some dua translations. '
        'Free reuse with attribution.',
  ),
  CreditEntry(
    name: 'AhmedBaset / hadith-json',
    url: 'https://github.com/AhmedBaset/hadith-json',
    category: CreditCategory.hadith,
    licence: 'ISC',
    note: '40 Hadith of an-Nawawi Arabic text and narrator attribution '
        '(ISC).',
  ),
  CreditEntry(
    name: 'AbdelrahmanEid / Hadith-Data-Sets',
    url: 'https://github.com/AbdelrahmanEid/Hadith-Data-Sets',
    category: CreditCategory.hadith,
    note: 'Independent Nine Books Arabic corpus, used to cross-check the '
        'bundled hadith text.',
  ),
  CreditEntry(
    name: 'wafaaelmaandy / Hisn-Muslim-Json',
    url: 'https://github.com/wafaaelmaandy/Hisn-Muslim-Json',
    category: CreditCategory.duas,
    note: 'Hisnul Muslim & daily adhkar text.',
  ),
  CreditEntry(
    name: 'Azan-MCP',
    url: 'https://github.com/azan-mcp',
    category: CreditCategory.duas,
    licence: 'MIT',
    note: 'The 99 Names of Allah (Asma ul-Husna) data — Arabic, '
        'transliteration, meaning, and explanations (MIT).',
  ),
  CreditEntry(
    name: 'everyayah.com',
    url: 'https://everyayah.com',
    category: CreditCategory.recitation,
    note: 'Per-ayah recitation audio — 18 reciters incl. Husary, '
        'Alafasy, Abdul Basit, Minshawi, Sudais, and Shuraim.',
  ),
  CreditEntry(
    name: 'IslamHouse',
    url: 'https://islamhouse.com',
    category: CreditCategory.books,
    note: 'Original publisher of Hisnul Muslim, and the source of the '
        'Knowledge Library books (downloaded on demand from IslamHouse\'s '
        'CDN) — the da\'wah-publishing arm of the Saudi Ministry of '
        'Islamic Affairs (Rabwah). Its published ur, hi, bn, ml and fil '
        'books are the source of the Nawawi 40, Hisnul Muslim, adhkar and '
        '99 Names translations.',
  ),
  CreditEntry(
    name: 'AlAdhan API / adhan_dart',
    url: 'https://aladhan.com/prayer-times-api',
    category: CreditCategory.prayer,
    note: 'Prayer-time calculation (online calendar + offline fallback).',
  ),
  CreditEntry(
    name: 'dr5hn / countries-states-cities-database',
    url: 'https://github.com/dr5hn/countries-states-cities-database',
    category: CreditCategory.prayer,
    licence: 'ODbL',
    note: 'City list used for prayer-time location (ODbL).',
  ),
  CreditEntry(
    name: 'Adhan recording (Adam-synagda)',
    url: 'https://commons.wikimedia.org/wiki/File:Beautiful_adhan.ogg',
    category: CreditCategory.prayer,
    licence: 'CC0 1.0',
    note: 'The bundled adhan notification tone (CC0 1.0, Wikimedia '
        'Commons).',
  ),
  CreditEntry(
    name: 'KFGQPC Uthmanic Hafs font',
    url: 'https://github.com/mustafa0x/qpc-fonts',
    category: CreditCategory.design,
    note: 'King Fahd Glorious Qur\'an Printing Complex — the Quran '
        'display font.',
  ),
  CreditEntry(
    name: 'Inter (rsms)',
    url: 'https://github.com/rsms/inter',
    category: CreditCategory.design,
    licence: 'SIL OFL 1.1',
    note: 'Interface font (Wird 2.0).',
  ),
  CreditEntry(
    name: 'Google Noto fonts',
    url: 'https://fonts.google.com/noto',
    category: CreditCategory.design,
    licence: 'SIL OFL 1.1',
    note: 'Urdu Nastaliq, Bengali, Devanagari and Malayalam fallback fonts.',
  ),
];
