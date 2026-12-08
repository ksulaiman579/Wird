/// Compile-time build flags.
library;

/// True only in the test build (`--dart-define=WIRD_TEST_BUILD=true`).
///
/// Everything test-only (self-test screen, diagnostics, guided tests) must be
/// reachable only behind this constant. Because it is `const`, the release
/// compiler drops the guarded code from production builds entirely;
/// `tool/check_prod_build.py` verifies that on the built APK.
const bool kTestBuild = bool.fromEnvironment('WIRD_TEST_BUILD');

/// True for an app-store build (`--dart-define=WIRD_STORE_BUILD=true`).
/// Store builds must not update themselves: the store does that, and
/// self-installing APKs break store policy. Also drop
/// REQUEST_INSTALL_PACKAGES from the manifest for such a build.
const bool kStoreBuild = bool.fromEnvironment('WIRD_STORE_BUILD');
