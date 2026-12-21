import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../extensions.dart';
import '../providers/features_provider.dart';
import '../providers/notifications_provider.dart';
import '../services/notification_service.dart';
import '../widgets/language_sheet.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _pageCount = 3;

  static List<_PageData> _pagesFor(AppLocalizations l) => [
    _PageData(
      icon: Icons.timer_outlined,
      title: l.onboardingFocusTitle,
      subtitle: l.onboardingFocusBody,
    ),
    _PageData(
      icon: Icons.checklist_rounded,
      title: l.onboardingTasksTitle,
      subtitle: l.onboardingTasksBody,
    ),
    _PageData(
      icon: Icons.play_circle_outline_rounded,
      title: l.onboardingReadyTitle,
      subtitle: l.onboardingReadyBody,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    final firstLaunch = prefs.getBool('notification_prompted') != true;
    if (firstLaunch && mounted) {
      await prefs.setBool('notification_prompted', true);
      if (!mounted) return;
      final allow = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l.stayOnTrack),
          content: Text(ctx.l.stayOnTrackBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(ctx.l.notNow),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(ctx.l.allow),
            ),
          ],
        ),
      );
      if (allow == true && mounted) {
        final granted = await NotificationService.requestPermission();
        ref.read(notificationsEnabledProvider.notifier).set(granted);
      }
    }
    if (!mounted) return;
    await prefs.setBool('onboarding_done', true);
    if (mounted) context.go(ref.read(homeRouteProvider));
  }

  void _next() {
    if (_page < _pageCount - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isLast = _page == _pageCount - 1;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Before anything else is read, so the rest can be read in the
            // language the user wants rather than the phone's.
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(top: 4, end: 12),
                child: TextButton.icon(
                  onPressed: () => showLanguageSheet(context),
                  icon: const Icon(Icons.language_rounded, size: 18),
                  label: Text(languageName(Localizations.localeOf(context))),
                  style: TextButton.styleFrom(
                    foregroundColor: context.mutedText,
                    minimumSize: const Size(48, 48),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (p) => setState(() => _page = p),
                itemCount: _pageCount,
                itemBuilder: (context, index) {
                  final data = _pagesFor(context.l)[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 136,
                          height: 136,
                          decoration: BoxDecoration(
                            color: cs.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(data.icon, size: 64, color: cs.primary),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          data.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          data.subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: context.mutedText,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  Semantics(
                    label: context.l.pageOf(_page + 1, _pageCount),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pageCount,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _page ? 20 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _page
                                ? cs.primary
                                : cs.onSurface.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: _next,
                    child: Text(
                      isLast ? context.l.getStarted : context.l.continueLabel,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageData {
  const _PageData({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}
