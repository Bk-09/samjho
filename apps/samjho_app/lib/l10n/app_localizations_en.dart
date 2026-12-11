// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Samjho';

  @override
  String get tagline =>
      'Understand any confusing document in your own language.';

  @override
  String get privacyPromise => 'Your documents stay on your phone.';

  @override
  String get chooseLanguage => 'Choose language';
}
