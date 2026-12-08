import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The Wird interface icon set. Most come from the Wird 2.0 asset pack
/// (`assets/wird/ui/`, two-tone: evergreen strokes + champagne details);
/// a few hand-picked ones (Duas raised hands etc.) from `assets/wird/icons/`.
/// Screens use [AppIcon] with one of these names, never file paths.
enum WirdSymbol {
  about('ui/info'),
  achievements('ui/achievements'),
  analytics('ui/analytics'),
  audio('ui/headphones'),
  backup('ui/upload'),
  bookText('icons/book-text'),
  bookmark('ui/bookmarks'),
  calendar('ui/calendar'),
  calendarCheck('ui/khatmah'),
  check('ui/check'),
  chevronLeft('ui/chevron_left'),
  chevronRight('ui/chevron_right'),
  chunking('ui/chunking'),
  clock('ui/clock'),
  close('ui/close'),
  cloudDownload('ui/download'),
  crown('ui/crown'),
  dailyGoal('ui/daily_goal'),
  download('ui/download'),
  duas('icons/duas'),
  explore('ui/explore'),
  externalLink('ui/external_link'),
  eye('ui/eye'),
  eyeOff('ui/eye_off'),
  feedback('icons/feedback'),
  fileEpub('ui/file_epub'),
  filePdf('ui/file_pdf'),
  filter('ui/filter'),
  flame('ui/streak'),
  folder('ui/folder'),
  hadith('ui/hadith'),
  help('ui/help'),
  hide('ui/hide'),
  hint('ui/hint'),
  history('ui/retention'),
  home('ui/today'),
  info('ui/info'),
  khatmah('ui/khatmah'),
  languages('ui/language'),
  leaf('icons/leaf'),
  library('ui/library'),
  listenRepeat('ui/listen_repeat'),
  location('ui/location'),
  lock('ui/lock'),
  medal('ui/medal'),
  memorise('ui/memorise'),
  menu('ui/menu'),
  mihrab('icons/mihrab'),
  milestone('ui/milestone'),
  minus('ui/minus'),
  moon('ui/adhkar_evening'),
  more('ui/more'),
  moreHorizontal('ui/more_horizontal'),
  mushaf('ui/mushaf'),
  mute('ui/mute'),
  names99('ui/names_99'),
  notifications('ui/notification'),
  pause('ui/pause'),
  play('ui/play'),
  plus('ui/plus'),
  prayerMat('icons/prayer-mat'),
  prayerTimes('ui/prayer_times'),
  progress('ui/progress'),
  qibla('ui/qibla'),
  quran('ui/quran'),
  read('ui/read'),
  recall('ui/recall'),
  refresh('ui/refresh'),
  retention('ui/retention'),
  reveal('ui/reveal'),
  reviewAgain('ui/review_again'),
  reviewEasy('ui/review_easy'),
  reviewGood('ui/review_good'),
  reviewHard('ui/review_hard'),
  search('ui/search'),
  selfTest('ui/self_test'),
  settings('ui/settings'),
  share('ui/share'),
  shareLink('ui/share_link'),
  skipBack('ui/skip_back'),
  skipForward('ui/skip_forward'),
  sort('ui/sort'),
  star('ui/star'),
  stop('ui/stop'),
  sun('ui/adhkar_morning'),
  target('ui/daily_goal'),
  tasbih('ui/tasbih'),
  trophy('ui/trophy'),
  unlock('ui/unlock'),
  upload('ui/upload'),
  volume('ui/volume'),
  warning('ui/warning'),
  wifi('ui/wifi'),
  wifiOff('ui/cloud_offline'),
  zakah('ui/zakah');

  const WirdSymbol(this.file);
  final String file;

  String get asset => 'assets/wird/$file.svg';
}

/// Recolours the pack's fixed palette to the current theme, so icons stay
/// two-tone in every palette and in dark/AMOLED: evergreen → [primary],
/// champagne → [accent], sage fills → [soft]. With [mono] set, every colour
/// becomes that one colour (selected/unselected tabs, buttons, disabled).
class _ThemeColorMapper extends ColorMapper {
  const _ThemeColorMapper(this.primary, this.accent, this.soft, this.mono);

  final Color primary;
  final Color accent;
  final Color soft;
  final Color? mono;

  static const _evergreen = 0xFF174A3A;
  static const _champagne = 0xFFC5A66A;
  static const _sage = 0xFFAFC4B2;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (mono != null) return mono!.withValues(alpha: color.a * mono!.a);
    switch (color.toARGB32() | 0xFF000000) {
      case _evergreen:
        return primary.withValues(alpha: color.a);
      case _champagne:
        return accent.withValues(alpha: color.a);
      case _sage:
        return soft.withValues(alpha: color.a);
    }
    return color;
  }

  @override
  bool operator ==(Object other) =>
      other is _ThemeColorMapper &&
      other.primary == primary &&
      other.accent == accent &&
      other.soft == soft &&
      other.mono == mono;

  @override
  int get hashCode => Object.hash(primary, accent, soft, mono);
}

/// Draws a [WirdSymbol]. By default it is two-tone in the theme's colours.
/// Pass [color] to draw it in that single colour instead (like a normal
/// [Icon]), e.g. for nav tabs and buttons. Pass [semanticLabel] when the
/// icon is the only thing telling a screen-reader user what it means.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.symbol, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final WirdSymbol symbol;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final scheme = Theme.of(context).colorScheme;
    final s = size ?? iconTheme.size ?? 24;
    final primary = scheme.primary;
    final mapper = _ThemeColorMapper(
      primary,
      scheme.secondary,
      Color.lerp(primary, scheme.surface, 0.62)!,
      color,
    );
    final pic = SvgPicture.asset(
      symbol.asset,
      width: s,
      height: s,
      colorMapper: mapper,
      excludeFromSemantics: semanticLabel == null,
      semanticsLabel: semanticLabel,
    );
    final box = SizedBox.square(dimension: s, child: pic);
    // Direction icons mirror in Arabic/Urdu, like Material's do.
    final mirror =
        Directionality.maybeOf(context) == TextDirection.rtl &&
        (symbol == WirdSymbol.chevronRight ||
            symbol == WirdSymbol.chevronLeft ||
            symbol == WirdSymbol.skipForward ||
            symbol == WirdSymbol.skipBack);
    return mirror ? Transform.flip(flipX: true, child: box) : box;
  }
}

/// The Wird logo: open book with a sprout (the leaf keeps its champagne
/// colour), with an optional "WIRD" wordmark set in the bundled Inter.
class WirdLogo extends StatelessWidget {
  const WirdLogo({
    super.key,
    this.size = 56,
    this.wordmark = false,
    this.onDark = false,
    this.tagline,
  });

  final double size;
  final bool wordmark;

  /// Use the white mark (for evergreen backgrounds).
  final bool onDark;

  /// Optional line under the wordmark (already localised by the caller).
  final String? tagline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = onDark || theme.brightness == Brightness.dark;
    final mark = SvgPicture.asset(
      dark
          ? 'assets/wird/logo/mark_white.svg'
          : 'assets/wird/logo/mark_evergreen.svg',
      width: size,
      height: size,
      semanticsLabel: 'Wird',
    );
    if (!wordmark) return mark;
    final ink = dark ? const Color(0xFFF7F6F0) : theme.colorScheme.primary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(height: size * 0.12),
        ExcludeSemantics(
          child: Text(
            'WIRD',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: size * 0.5,
              letterSpacing: size * 0.08,
              color: ink,
              height: 1,
            ),
          ),
        ),
        if (tagline != null) ...[
          SizedBox(height: size * 0.14),
          Text(
            tagline!,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 2,
              color: dark
                  ? const Color(0xFFB7C2BA)
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
