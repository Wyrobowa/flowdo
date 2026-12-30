import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../extensions.dart';
import '../widgets/back_to.dart';
import '../providers/app_version_provider.dart';
import '../providers/defaults_provider.dart';
import '../providers/features_provider.dart';
import '../providers/notifications_provider.dart';
import '../providers/sounds_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/locked_countdown_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/language_sheet.dart';
import '../widgets/duration_picker.dart';
import '../services/notification_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final features = ref.watch(featuresProvider);
    final themeMode = ref.watch(themeModeProvider);
    final defaultFocus = ref.watch(defaultFocusProvider);
    final defaultBreak = ref.watch(defaultBreakProvider);
    final countdownSeconds = ref.watch(countdownSecondsProvider);
    final notifEnabled = ref.watch(notificationsEnabledProvider);
    final soundsEnabled = ref.watch(soundsEnabledProvider);
    // Read live, so turning the second mode back on below sends Back to the
    // mode picker rather than to the screen the user arrived from.
    final home = ref.watch(homeRouteProvider);

    return BackTo(
      route: home,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: context.l.back,
            onPressed: () => context.go(home),
          ),
          title: Text(context.l.settings),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
          children: [
            _SectionLabel(context.l.settingsModes),
            _Card(
              child: Column(
                children: [
                  _ToggleRow(
                    label: context.l.quickTimer,
                    description: context.l.quickTimerSettingDescription,
                    value: features.timer,
                    enabled: !(features.timer && features.enabledCount == 1),
                    onChanged: (v) =>
                        ref.read(featuresProvider.notifier).setTimer(v),
                  ),
                  const _Divider(),
                  _ToggleRow(
                    label: context.l.tasksAndBreaks,
                    description: context.l.tasksSettingDescription,
                    value: features.tasks,
                    enabled: !(features.tasks && features.enabledCount == 1),
                    onChanged: (v) =>
                        ref.read(featuresProvider.notifier).setTasks(v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _SectionLabel(context.l.appearance),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RowLabel(context.l.theme),
                  const SizedBox(height: 12),
                  SegmentedButton<ThemeMode>(
                    segments: [
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: const Icon(Icons.light_mode_outlined),
                        label: Text(context.l.themeLight),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: const Icon(Icons.dark_mode_outlined),
                        label: Text(context.l.themeDark),
                      ),
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: const Icon(Icons.brightness_auto_outlined),
                        label: Text(context.l.themeSystem),
                      ),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (s) =>
                        ref.read(themeModeProvider.notifier).set(s.first),
                  ),
                  const SizedBox(height: 8),
                  const _Divider(height: 1),
                  _NavRow(
                    label: context.l.language,
                    value: switch (ref.watch(appLocaleProvider)) {
                      null => context.l.languageSameAsPhone,
                      final locale => languageName(locale),
                    },
                    onTap: () => showLanguageSheet(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _SectionLabel(context.l.sessionDefaults),
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RowLabel(context.l.focusTime),
                  const SizedBox(height: 12),
                  DurationPicker(
                    initial: Duration(seconds: defaultFocus),
                    onChanged: (d) {
                      ref
                          .read(defaultFocusProvider.notifier)
                          .set(d.inSeconds.clamp(1, 86399));
                      // Changing a default here is deliberate, so it outranks
                      // whatever Quick timer last ran.
                      ref.read(lastFocusProvider.notifier).clear();
                    },
                  ),
                  const SizedBox(height: 20),
                  _RowLabel(context.l.breakAfter),
                  const SizedBox(height: 12),
                  DurationPicker(
                    initial: Duration(seconds: defaultBreak),
                    onChanged: (d) {
                      ref
                          .read(defaultBreakProvider.notifier)
                          .set(d.inSeconds.clamp(0, 86399));
                      ref.read(lastBreakProvider.notifier).clear();
                    },
                  ),
                  const SizedBox(height: 20),
                  _RowLabel(context.l.countdownWarning),
                  const SizedBox(height: 12),
                  // Wraps rather than overflows where "10 s" is written wider.
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [3, 5, 7, 10].map((secs) {
                      return ChoiceChip(
                        label: Text(context.l.durSeconds(secs)),
                        selected: countdownSeconds == secs,
                        onSelected: (_) => ref
                            .read(countdownSecondsProvider.notifier)
                            .set(secs.clamp(3, 10)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _SectionLabel(context.l.soundAndNotifications),
            _Card(
              child: Column(
                children: [
                  _ToggleRow(
                    label: context.l.sounds,
                    description: context.l.soundsDescription,
                    value: soundsEnabled,
                    onChanged: (val) =>
                        ref.read(soundsEnabledProvider.notifier).set(val),
                  ),
                  const _Divider(),
                  _ToggleRow(
                    label: context.l.enableNotifications,
                    description: context.l.notificationsDescription,
                    value: notifEnabled,
                    onChanged: (val) async {
                      if (val) {
                        final granted =
                            await NotificationService.requestPermission();
                        if (!granted && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(context.l.notificationsBlocked),
                            ),
                          );
                        }
                      }
                      ref.read(notificationsEnabledProvider.notifier).set(val);
                    },
                  ),
                  // Needs both: the phone ticks by way of a notification.
                  if (soundsEnabled && notifEnabled) ...[
                    const _Divider(),
                    _ToggleRow(
                      label: context.l.lockedCountdown,
                      description: context.l.lockedCountdownDescription,
                      value: ref.watch(lockedCountdownProvider),
                      onChanged: (val) =>
                          ref.read(lockedCountdownProvider.notifier).set(val),
                    ),
                  ],
                  _ExactAlarmRow(visible: notifEnabled),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _SectionLabel(context.l.about),
            _Card(
              verticalPadding: 8,
              child: Column(
                children: [
                  _NavRow(
                    label: context.l.sessionHistory,
                    onTap: () => context.go('/history'),
                  ),
                  const _Divider(height: 1),
                  _NavRow(
                    label: context.l.privacyPolicy,
                    onTap: () => context.go('/privacy'),
                  ),
                  const _Divider(height: 1),
                  _InfoRow(label: context.l.aboutApp, value: 'Flowdo'),
                  const _Divider(height: 1),
                  _InfoRow(
                    label: context.l.version,
                    value: ref.watch(appVersionProvider).value ?? '',
                  ),
                  const _Divider(height: 1),
                  _InfoRow(label: context.l.builtWith, value: 'Flutter'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared layout widgets ─────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 10),
    child: Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.0,
        color: context.mutedText,
      ),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.verticalPadding = 20});
  final Widget child;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: verticalPadding),
    decoration: BoxDecoration(
      color: context.cardSurface,
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

class _RowLabel extends StatelessWidget {
  const _RowLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: context.mutedText,
    ),
  );
}

/// Tall enough to be a tap target, for the rows that are one.
const _rowHeight = 48.0;

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: _rowHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: cs.onSurface,
            ),
          ),
          Text(value, style: TextStyle(fontSize: 15, color: context.mutedText)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider({this.height = 20});
  final double height;

  @override
  Widget build(BuildContext context) => Divider(
    height: height,
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
  );
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.label,
    required this.description,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final String label;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.mutedText,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: enabled
                ? (v) {
                    HapticFeedback.selectionClick();
                    onChanged(v);
                  }
                : null,
          ),
        ],
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({required this.label, required this.onTap, this.value});

  final String label;
  final VoidCallback onTap;

  /// The current choice, shown muted before the chevron.
  final String? value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: _rowHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: cs.onSurface,
              ),
            ),
            const SizedBox(width: 12),
            if (value != null)
              Expanded(
                child: Text(
                  value!,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15, color: context.mutedText),
                ),
              )
            else
              const Spacer(),
            Icon(Icons.chevron_right, color: context.mutedText),
          ],
        ),
      ),
    );
  }
}

/// On Android 12 the user can revoke exact alarms, which makes phase-end alerts
/// land minutes late. Offers a way to grant it; hides itself everywhere else.
class _ExactAlarmRow extends StatefulWidget {
  const _ExactAlarmRow({required this.visible});

  final bool visible;

  @override
  State<_ExactAlarmRow> createState() => _ExactAlarmRowState();
}

class _ExactAlarmRowState extends State<_ExactAlarmRow>
    with WidgetsBindingObserver {
  bool _granted = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-check on the way back from the system settings screen.
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    final granted = await NotificationService.canScheduleExact();
    if (mounted) setState(() => _granted = granted);
  }

  @override
  Widget build(BuildContext context) {
    if (_granted || !widget.visible) return const SizedBox.shrink();
    return Column(
      children: [
        const _Divider(),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l.preciseTiming,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    context.l.preciseTimingBody,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.mutedText,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            TextButton(
              onPressed: () async {
                HapticFeedback.selectionClick();
                await NotificationService.requestExactAlarms();
              },
              child: Text(context.l.allow),
            ),
          ],
        ),
      ],
    );
  }
}
