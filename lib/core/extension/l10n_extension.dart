import 'package:kickoff/core/localization/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

extension AppLocalizationExtension on BuildContext {
  AppLocalizations get locale => AppLocalizations.of(this)!;
}