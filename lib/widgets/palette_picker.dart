import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../extensions.dart';
import '../l10n/l10n.dart';
import '../providers/extras_provider.dart';
import '../providers/theme_provider.dart';
import '../theme.dart';

String paletteName(AppLocalizations l, AppPalette palette) => switch (palette) {
  AppPalette.amber => l.colourAmber,
  AppPalette.violet => l.colourViolet,
  AppPalette.rose => l.colourRose,
  AppPalette.blue => l.colourBlue,
};

/// The app's colours as a row of dots. Without Extras all but amber carry a
/// lock, and a tap on one opens the screen that sells them.
class PalettePicker extends ConsumerWidget {
  const PalettePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(paletteProvider);
    final unlocked = ref.watch(extrasUnlockedProvider);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final palette in AppPalette.values)
          _Dot(
            palette: palette,
            selected: palette == current,
            locked: !unlocked && palette != AppPalette.amber,
            onTap: () {
              HapticFeedback.selectionClick();
              if (!unlocked && palette != AppPalette.amber) {
                context.go('/extras');
              } else {
                ref.read(chosenPaletteProvider.notifier).set(palette);
              }
            },
          ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.palette,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final AppPalette palette;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = palette.swatch(Theme.of(context).brightness);
    final name = paletteName(context.l, palette);
    return Semantics(
      button: true,
      selected: selected,
      label: locked ? '$name, ${context.l.extras}' : name,
      excludeSemantics: true,
      onTap: onTap,
      child: InkResponse(
        onTap: onTap,
        radius: 28,
        child: Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? color : Colors.transparent,
              width: 2,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: selected || locked
                ? Icon(
                    selected ? Icons.check_rounded : Icons.lock_rounded,
                    size: selected ? 20 : 16,
                    color: color.onFill,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
