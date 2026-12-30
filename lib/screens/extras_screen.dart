import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../extensions.dart';
import '../l10n/l10n.dart';
import '../providers/extras_provider.dart';
import '../widgets/back_to.dart';
import '../widgets/palette_picker.dart';

/// What the one-time purchase holds, and where to buy or restore it.
class ExtrasScreen extends ConsumerStatefulWidget {
  const ExtrasScreen({super.key});

  @override
  ConsumerState<ExtrasScreen> createState() => _ExtrasScreenState();
}

class _ExtrasScreenState extends ConsumerState<ExtrasScreen> {
  @override
  void initState() {
    super.initState();
    // After the frame: a provider may not change while the tree is building.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(extrasProvider.notifier).loadProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final extras = ref.watch(extrasProvider);
    return BackTo(
      route: '/settings',
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: l.back,
            onPressed: () => context.go('/settings'),
          ),
          title: Text(l.extras),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
          children: [
            _Card(
              icon: Icons.timer_outlined,
              title: l.extrasWidgetTitle,
              body: defaultTargetPlatform == TargetPlatform.iOS
                  ? '${l.extrasWidgetBody} ${l.extrasWidgetNeedsIos}'
                  : l.extrasWidgetBody,
            ),
            const SizedBox(height: 12),
            _Card(
              icon: Icons.palette_outlined,
              title: l.extrasColoursTitle,
              body: l.extrasColoursBody,
              // Locked, the dots would only lead back to this screen.
              child: extras.unlocked ? const PalettePicker() : null,
            ),
            const SizedBox(height: 24),
            if (extras.unlocked) const _Unlocked() else _Offer(extras),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.icon,
    required this.title,
    required this.body,
    this.child,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: cs.onPrimaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 14,
                    color: context.mutedText,
                    height: 1.4,
                  ),
                ),
                if (child != null) ...[const SizedBox(height: 12), child!],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Unlocked extends StatelessWidget {
  const _Unlocked();

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.check_circle_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          context.l.extrasThanks,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}

class _Offer extends ConsumerWidget {
  const _Offer(this.extras);

  final ExtrasState extras;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final notifier = ref.read(extrasProvider.notifier);
    final waiting =
        extras.status == ExtrasStatus.loading ||
        extras.status == ExtrasStatus.busy;
    final unavailable = extras.status == ExtrasStatus.unavailable;

    final message = switch ((extras.problem, extras.status)) {
      (ExtrasProblem.failed, _) => l.purchaseFailed,
      (ExtrasProblem.nothingToRestore, _) => l.nothingToRestore,
      (_, ExtrasStatus.unavailable) => l.storeUnavailable,
      (_, ExtrasStatus.pending) => l.purchasePending,
      _ => l.extrasOnce,
    };

    return Column(
      children: [
        // Announced, as the outcome of a tap on the buttons below.
        Semantics(
          liveRegion: true,
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: context.mutedText,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: waiting || extras.status == ExtrasStatus.pending
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  unavailable ? notifier.loadProduct() : notifier.buy();
                },
          child: waiting
              ? const SizedBox.square(
                  dimension: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                )
              : Text(
                  unavailable || extras.price == null
                      ? l.tryAgain
                      : l.unlockFor(extras.price!),
                ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: waiting ? null : notifier.restore,
          child: Text(l.restorePurchase),
        ),
      ],
    );
  }
}
