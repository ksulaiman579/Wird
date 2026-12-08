import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// True on iPhone/iPad Safari when the site is open in a tab rather than
/// added to the Home Screen. iOS has no install prompt, and Safari may
/// clear a website's saved data after weeks of no use unless it is on the
/// Home Screen, so the app shows a short how-to.
bool isIosBrowserNotInstalled() {
  final nav = web.window.navigator;
  final ua = nav.userAgent;
  // iPadOS reports itself as a Mac, but has touch points.
  final ios =
      RegExp('iPhone|iPad|iPod').hasMatch(ua) ||
      (ua.contains('Macintosh') && nav.maxTouchPoints > 1);
  if (!ios) return false;
  final standalone =
      (nav as JSObject).getProperty<JSAny?>('standalone'.toJS)?.dartify() ==
          true ||
      web.window.matchMedia('(display-mode: standalone)').matches;
  return !standalone;
}
