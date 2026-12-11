import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:samjho_app/l10n/app_localizations.dart';
import 'package:samjho_app/language_provider.dart';
import 'package:samjho_core/samjho_core.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(languageProvider);
    final body = Theme.of(context).textTheme.bodyLarge;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.tagline, style: body?.copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          Text(l10n.privacyPromise, style: body?.copyWith(fontSize: 16)),
          const SizedBox(height: 24),
          Text(l10n.chooseLanguage, style: body?.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          SegmentedButton<AppLanguage>(
            style: const ButtonStyle(
              minimumSize: WidgetStatePropertyAll(Size(48, 48)),
            ),
            segments: [
              for (final l in AppLanguage.values)
                ButtonSegment(value: l, label: Text(l.nativeName)),
            ],
            selected: {selected},
                        onSelectionChanged: (s) =>
                ref.read(languageProvider.notifier).language = s.first,
          ),
        ],
      ),
    );
  }
}
