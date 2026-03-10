import 'package:flutter/material.dart';
import 'package:podx_flutter/core/localization/l10n/app_localizations.dart';

extension AppLocalizationsContext on BuildContext {
  /// Helper method to return [AppLocalizations] instance.
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  /// Helper method to directly return a translated string based on key.
  /// If the key does not exist directly, you should use switch or manual
  /// property mapping since ARB generates getters, not dynamic map keys.
  /// But ARB getters are strongly typed, so dynamic 'tr()' must be mapped.
}
