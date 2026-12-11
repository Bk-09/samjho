import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:samjho_core/samjho_core.dart';

/// Current UI language. In-memory for Step 0; persisted via Drift in Step 4.
class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => AppLanguage.en;

   AppLanguage get language => state;
  set language(AppLanguage language) => state = language;
}

final languageProvider =
    NotifierProvider<LanguageController, AppLanguage>(LanguageController.new);
