import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Loads the bundled Google Fonts once, before any test in a file runs.
///
/// Since Flutter 3.50 a font that finishes loading while a widget test is
/// running schedules a relayout frame, and the test then fails with "An
/// animation is still running even after the widget tree was disposed".
/// Loading the fonts up front means no load completes mid-test.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  // The weights bundled in assets/fonts/.
  for (final weight in [FontWeight.w400, FontWeight.w500, FontWeight.w600]) {
    GoogleFonts.inter(fontWeight: weight);
  }
  for (final weight in [FontWeight.w500, FontWeight.w600]) {
    GoogleFonts.fraunces(fontWeight: weight);
  }
  try {
    await GoogleFonts.pendingFonts();
  } catch (_) {
    // A font that is not bundled falls back to the default test font.
  }
  await testMain();
}
