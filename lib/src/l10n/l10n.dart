import 'package:flutter/widgets.dart';
import 'package:task_manager_challenge/src/l10n/arb/app_localizations.dart';
export 'package:task_manager_challenge/src/l10n/arb/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
