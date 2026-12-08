import 'package:flutter/material.dart';

/// Painted scenes from the Wird 2.0 pack (`assets/wird/hero`). Decoration
/// only — never placed behind Quran, hadith or dua text.
enum HeroScene {
  today('today'),
  todayQuran('today_quran'),
  morning('morning'),
  evening('evening'),
  dua('dua'),
  lantern('lantern'),
  tasbih('tasbih'),
  quran('quran');

  const HeroScene(this.file);
  final String file;
  String get path => 'assets/wird/hero/$file.webp';
}

/// Raised illustrations (`assets/wird/illus`), e.g. 'brain_learning_illustration'.
String illusPath(String name) => 'assets/wird/illus/$name.webp';

/// A rounded card with a painted scene, a dark fade at the bottom and
/// [child] laid over the fade. Height follows the child (min [minHeight]).
class HeroBanner extends StatelessWidget {
  const HeroBanner({
    super.key,
    required this.scene,
    this.child,
    this.minHeight = 150,
    this.onTap,
    this.radius = 24,
    this.alignment = Alignment.center,
  });

  final HeroScene scene;
  final Widget? child;
  final double minHeight;
  final VoidCallback? onTap;
  final double radius;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final card = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                scene.path,
                fit: BoxFit.cover,
                alignment: alignment,
                excludeFromSemantics: true,
                cacheWidth: 1080,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.25, 1],
                    colors: [
                      Colors.black.withValues(alpha: 0.0),
                      Colors.black.withValues(alpha: 0.62),
                    ],
                  ),
                ),
              ),
            ),
            // Gives the Stack a size even when there is no child.
            SizedBox(
              width: double.infinity,
              height: child == null ? minHeight : null,
            ),
            if (child != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  child: IconTheme.merge(
                    data: const IconThemeData(color: Colors.white),
                    child: child!,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: card),
    );
  }
}
