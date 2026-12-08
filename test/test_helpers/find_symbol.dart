import 'package:flutter_test/flutter_test.dart';
import 'package:wird/shared/ui/app_icon.dart';

/// Finds an [AppIcon] showing [symbol] (the pack's version of find.byIcon).
Finder findSymbol(WirdSymbol symbol) => find.byWidgetPredicate(
    (w) => w is AppIcon && w.symbol == symbol,
    description: 'AppIcon $symbol');
