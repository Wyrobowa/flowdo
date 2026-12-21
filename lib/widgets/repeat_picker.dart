import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter/services.dart';
import '../extensions.dart';

String _spoken(AppLocalizations l, int value) => l.repeatTimes(value);

/// How many times to run the thing being repeated: a stepper, one row high.
///
/// The counts are small enough to tap through, so unlike a duration unit this
/// never opens into a wheel and never moves what is around it. It fills the
/// width it is given.
class RepeatPicker extends StatefulWidget {
  const RepeatPicker({
    super.key,
    required this.initial,
    required this.max,
    required this.onChanged,
  });

  /// Starting count. 1 means "run it once", not "off".
  final int initial;

  /// Highest count on offer. The two call sites repeat different things —
  /// one focus/break pair, or a whole task list — so they cap differently.
  final int max;

  final ValueChanged<int> onChanged;

  @override
  State<RepeatPicker> createState() => _RepeatPickerState();
}

class _RepeatPickerState extends State<RepeatPicker> {
  late int _value = widget.initial.clamp(1, widget.max);

  void _step(int delta) {
    final next = (_value + delta).clamp(1, widget.max);
    if (next == _value) return;
    HapticFeedback.selectionClick();
    setState(() => _value = next);
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fewer = _value > 1 ? () => _step(-1) : null;
    final more = _value < widget.max ? () => _step(1) : null;

    // A Material, so the buttons' ripples land on it instead of behind it.
    return Material(
      color: context.chipSurface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          _StepButton(
            icon: Icons.remove_rounded,
            label: context.l.repeatFewer,
            onTap: fewer,
          ),
          Expanded(
            child: Semantics(
              container: true,
              // Spoken as it changes, since focus stays on the button.
              liveRegion: true,
              label: _spoken(context.l, _value),
              onIncrease: more,
              onDecrease: fewer,
              excludeSemantics: true,
              // Shrinks rather than overflows at the largest text sizes.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$_value',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                        color: cs.onSurface,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '×',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: context.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          _StepButton(
            icon: Icons.add_rounded,
            label: context.l.repeatMore,
            onTap: more,
          ),
        ],
      ),
    );
  }
}

/// A 48pt target, dimmed at the end of the range.
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      button: true,
      enabled: onTap != null,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(
            icon,
            size: 22,
            color: onTap == null
                ? cs.onSurface.withValues(alpha: 0.25)
                : cs.primary,
          ),
        ),
      ),
    );
  }
}
