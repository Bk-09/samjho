import 'package:samjho_core/samjho_core.dart';
import 'package:test/test.dart';

void main() {
  test('has exactly en, hi, mr in that order', () {
    expect(AppLanguage.values.map((l) => l.code), ['en', 'hi', 'mr']);
  });

  test('fromCode resolves known codes', () {
    expect(AppLanguage.fromCode('mr'), AppLanguage.mr);
  });

  test('fromCode falls back to English', () {
    expect(AppLanguage.fromCode('fr'), AppLanguage.en);
    expect(AppLanguage.fromCode(null), AppLanguage.en);
  });
}
