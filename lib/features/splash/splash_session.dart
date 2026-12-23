import 'package:web/web.dart' as web;

// web/index.html reads the same key to colour its loading screen.
const _key = 'site-visited';

/// Once per browser session, and never for visitors who ask for less motion.
bool shouldShowSplash() {
  if (web.window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    return false;
  }
  try {
    return web.window.sessionStorage.getItem(_key) == null;
  } catch (_) {
    return true; // Storage refused: the splash simply shows again.
  }
}

void markSplashSeen() {
  try {
    web.window.sessionStorage.setItem(_key, '1');
  } catch (_) {
    // Storage refused.
  }
}
