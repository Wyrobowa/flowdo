import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../extensions.dart';
import '../l10n/l10n.dart';
import '../providers/locale_provider.dart';

/// Lists "same as phone" and every language Flowdo speaks, each named in its
/// own language so it can be found whatever the screen is showing now.
Future<void> showLanguageSheet(BuildContext context) => showModalBottomSheet(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (_) => const _LanguageSheet(),
);

class _LanguageSheet extends ConsumerWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chosen = ref.watch(appLocaleProvider);

    Widget option(Locale? locale, String label) {
      final selected = chosen?.languageCode == locale?.languageCode;
      return ListTile(
        title: Text(label),
        selected: selected,
        trailing: selected ? const Icon(Icons.check_rounded) : null,
        onTap: () {
          HapticFeedback.selectionClick();
          ref.read(appLocaleProvider.notifier).set(locale);
          Navigator.of(context).pop();
        },
      );
    }

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                context.l.language,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            option(null, context.l.languageSameAsPhone),
            Divider(height: 1, color: context.chipSurface),
            for (final locale in appLocales)
              option(locale, languageName(locale)),
          ],
        ),
      ),
    );
  }
}
