/// Languages supported in v1 (UI, explanations, read-aloud).
enum AppLanguage {
  en('en', 'English'),
  hi('hi', 'हिन्दी'),
  mr('mr', 'मराठी');

  const AppLanguage(this.code, this.nativeName);

  /// BCP-47 language code, also the ARB file suffix.
  final String code;

  /// Name written in the language itself.
  final String nativeName;

  /// Parses a code; falls back to English for unknown values.
  static AppLanguage fromCode(String? code) => AppLanguage.values.firstWhere(
        (l) => l.code == code,
        orElse: () => AppLanguage.en,
      );
}
