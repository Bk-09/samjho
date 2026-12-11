import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samjho_app/app.dart';
import 'package:samjho_core/samjho_core.dart';

void main() {
  testWidgets('switching language changes visible strings', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SamjhoApp()));
    await tester.pumpAndSettle();
    expect(find.text('Choose language'), findsOneWidget);

    await tester.tap(find.text(AppLanguage.hi.nativeName));
    await tester.pumpAndSettle();
    expect(find.text('भाषा चुनें'), findsOneWidget);

    await tester.tap(find.text(AppLanguage.mr.nativeName));
    await tester.pumpAndSettle();
    expect(find.text('भाषा निवडा'), findsOneWidget);

    await tester.tap(find.text(AppLanguage.en.nativeName));
    await tester.pumpAndSettle();
    expect(find.text('Choose language'), findsOneWidget);
  });
}
