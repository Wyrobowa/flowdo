import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:flutter/services.dart';
import '../extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/defaults_provider.dart';
import '../providers/features_provider.dart';
import '../providers/session_provider.dart';
import '../providers/tasks_provider.dart';

class SessionScreen extends ConsumerWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SessionState?>(sessionProvider, (prev, next) {
      if (prev?.phase != next?.phase && next != null) {
        HapticFeedback.mediumImpact();
      }
    });

    final session = ref.watch(sessionProvider);

    if (session == null) {
      final home = ref.watch(homeRouteProvider);
      // Only a session screen still on top needs sending home. Stopping a
      // session rebuilds this one while it is already on its way out to
      // session.origin, and redirecting then would overrule that.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && (ModalRoute.of(context)?.isCurrent ?? true)) {
          context.go(home);
        }
      });
      return const Scaffold(body: SizedBox.shrink());
    }

    if (session.phase == SessionPhase.done) {
      return _DoneScreen(
        cycleCount: session.totalCycles,
        tasksPerCycle: session.tasksPerCycle,
        origin: session.origin,
        focused: Duration(minutes: session.focusedSeconds ~/ 60),
      );
    }

    return _ActiveSession(session: session);
  }
}

class _ActiveSession extends ConsumerWidget {
  const _ActiveSession({required this.session});

  final SessionState session;

  String _upNext(AppLocalizations l) {
    final next = session.currentIndex + 1;
    return next < session.tasks.length
        ? l.nextTask(session.tasks[next].title)
        : l.lastTask;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final task = session.currentTask;
    final isBreak = session.phase == SessionPhase.breakTime;
    final phaseColor = isBreak ? context.breakColor : context.focusColor;
    final countdownSeconds = ref.watch(countdownSecondsProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          isBreak ? context.l.phaseBreak : context.l.phaseFocus,
          style: TextStyle(
            color: phaseColor,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            _TaskProgress(
              currentInCycle: session.indexInCycle + 1,
              tasksPerCycle: session.tasksPerCycle,
              currentCycle: session.currentCycle,
              totalCycles: session.totalCycles,
              color: phaseColor,
            ),
            // Naming the task position costs a line, and the task block plus
            // the 280pt ring already fill a short screen. Let this region
            // scroll instead of overflowing; it still centres whenever there
            // is room, and the controls below stay pinned either way.
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, anim) => FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween(
                                begin: const Offset(0, 0.08),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          ),
                          // Both phases fill the same block, so the ring below holds
                          // its place when one gives way to the other.
                          child: ConstrainedBox(
                            key: ValueKey((session.currentIndex, isBreak)),
                            constraints: const BoxConstraints(minHeight: 112),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                              ),
                              child: isBreak
                                  ? _PhaseHeading(
                                      title: context.l.timeForBreak,
                                      below: Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          _upNext(context.l),
                                          textAlign: TextAlign.center,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: context.mutedText,
                                          ),
                                        ),
                                      ),
                                    )
                                  : _PhaseHeading(
                                      title: task?.title ?? '',
                                      below: _DoneEarlyButton(
                                        color: phaseColor,
                                        onTap: () {
                                          HapticFeedback.lightImpact();
                                          if (task != null) {
                                            ref
                                                .read(tasksProvider.notifier)
                                                .markDone(task.id);
                                          }
                                          ref
                                              .read(sessionProvider.notifier)
                                              .skip();
                                        },
                                      ),
                                    ),
                            ),
                          ),
                        ),
                        _CircularTimer(
                          totalSeconds: session.totalSeconds,
                          secondsRemaining: session.secondsRemaining,
                          color: phaseColor,
                          isRunning: session.isRunning,
                          countdownSeconds: countdownSeconds,
                          phaseLabel: isBreak
                              ? context.l.phaseBreak
                              : context.l.phaseFocus,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            _Controls(session: session, phaseColor: phaseColor),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _PhaseHeading extends StatelessWidget {
  const _PhaseHeading({required this.title, required this.below});

  final String title;
  final Widget below;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        title,
        textAlign: TextAlign.center,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          height: 1.25,
          letterSpacing: -0.4,
        ),
      ),
      below,
    ],
  );
}

class _DoneEarlyButton extends StatelessWidget {
  const _DoneEarlyButton({required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.l.markDoneEarly,
    onTap: onTap,
    excludeSemantics: true,
    child: TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(48, 48),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
      ),
      icon: const Icon(Icons.check_rounded, size: 16),
      label: Text(context.l.doneEarly),
    ),
  );
}

class _TaskProgress extends StatelessWidget {
  const _TaskProgress({
    required this.currentInCycle,
    required this.tasksPerCycle,
    required this.currentCycle,
    required this.totalCycles,
    required this.color,
  });

  final int currentInCycle;
  final int tasksPerCycle;
  final int currentCycle;
  final int totalCycles;
  final Color color;

  /// Drawn and spoken from the same string, so the bars never say one thing
  /// and the screen reader another. The region excludes its own semantics, so
  /// the visible copy adds no second announcement.
  String _label(AppLocalizations l) {
    final task = l.taskProgress(currentInCycle, tasksPerCycle);
    return totalCycles > 1
        ? l.roundProgress(currentCycle, totalCycles, task)
        : task;
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: _label(context.l),
    excludeSemantics: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            _label(context.l),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(tasksPerCycle, (i) {
              final active = i == currentInCycle - 1;
              final done = i < currentInCycle - 1;
              return Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 4,
                  decoration: BoxDecoration(
                    color: done
                        ? color
                        : active
                        ? color.withValues(alpha: 0.5)
                        : context.trackSurface,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    ),
  );
}

class _CircularTimer extends StatefulWidget {
  const _CircularTimer({
    required this.totalSeconds,
    required this.secondsRemaining,
    required this.color,
    required this.isRunning,
    required this.countdownSeconds,
    required this.phaseLabel,
  });

  final int totalSeconds;
  final int secondsRemaining;
  final Color color;
  final bool isRunning;
  final int countdownSeconds;
  final String phaseLabel;

  /// Where the ring is heading: a second ahead of the digits while running, so
  /// it arrives as they change instead of jumping after them.
  double get ringTarget {
    final ahead = isRunning ? secondsRemaining - 1 : secondsRemaining;
    return (ahead / totalSeconds).clamp(0.0, 1.0);
  }

  @override
  State<_CircularTimer> createState() => _CircularTimerState();
}

class _CircularTimerState extends State<_CircularTimer>
    with TickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late final AnimationController _ring = AnimationController(
    vsync: this,
    value: (widget.secondsRemaining / widget.totalSeconds).clamp(0.0, 1.0),
  );
  late final Animation<double> _breath = CurvedAnimation(
    parent: _pulse,
    curve: Curves.easeInOut,
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didUpdateWidget(_CircularTimer old) {
    super.didUpdateWidget(old);
    if (old.secondsRemaining != widget.secondsRemaining ||
        old.totalSeconds != widget.totalSeconds ||
        old.isRunning != widget.isRunning) {
      _sync();
    }
  }

  void _sync() {
    if (widget.isRunning && !_still) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
    }

    final target = widget.ringTarget;
    if (_still) {
      _ring.value = target;
      return;
    }
    // A tick moves the ring by a second and takes a second. Anything further is
    // a new phase or a return from the background, and sweeps there.
    final secondsAway = (_ring.value - target).abs() * widget.totalSeconds;
    if (secondsAway > 2) {
      _ring.animateTo(
        target,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      );
    } else {
      _ring.animateTo(
        target,
        duration: Duration(milliseconds: widget.isRunning ? 1000 : 200),
      );
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    _ring.dispose();
    super.dispose();
  }

  String get _timeLabel {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = widget.secondsRemaining ~/ 3600;
    final m = widget.secondsRemaining ~/ 60 % 60;
    final s = widget.secondsRemaining % 60;
    return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
  }

  String _spokenTime(AppLocalizations l) {
    final h = widget.secondsRemaining ~/ 3600;
    final m = widget.secondsRemaining ~/ 60 % 60;
    final s = widget.secondsRemaining % 60;
    final parts = <String>[
      if (h > 0) l.spokenHours(h),
      if (m > 0) l.spokenMinutes(m),
      if (s > 0) l.spokenSeconds(s),
    ];
    if (parts.isEmpty) return l.timeUp;
    final time = parts.join(' ');
    return widget.isRunning
        ? l.timeRemaining(time)
        : l.timeRemainingPaused(time);
  }

  bool get _isCountdown =>
      widget.isRunning &&
      widget.secondsRemaining <= widget.countdownSeconds &&
      widget.secondsRemaining > 0;

  @override
  Widget build(BuildContext context) {
    final countdown = _isCountdown;

    return Semantics(
      label: context.l.phaseTimer(widget.phaseLabel),
      value: _spokenTime(context.l),
      // Announcing every tick would be unusable, so only the final seconds
      // are live; the rest is read on focus.
      liveRegion: countdown,
      excludeSemantics: true,
      child: SizedBox(
        width: 280,
        height: 280,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // The ring repaints every frame while running. A layer of its own
            // keeps that from redrawing the rest of the screen with it.
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _TimerPainter(
                    progress: _ring,
                    breath: _breath,
                    showHalo: widget.isRunning,
                    trackColor: context.trackSurface,
                    arcColor: widget.color,
                  ),
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, anim) => ScaleTransition(
                scale: Tween<double>(
                  begin: _still ? 1.0 : 1.3,
                  end: 1.0,
                ).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: countdown
                  ? Text(
                      '${widget.secondsRemaining}',
                      key: ValueKey(widget.secondsRemaining),
                      style: TextStyle(
                        fontSize: 96,
                        fontWeight: FontWeight.w700,
                        color: widget.color,
                        letterSpacing: -4,
                      ),
                    )
                  : SizedBox(
                      key: const ValueKey('time'),
                      width: 190,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _timeLabel,
                          style: const TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.w300,
                            letterSpacing: -2,
                            // Digits of one width, so the time does not shift
                            // about as it counts.
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ),
            ),
            Align(
              alignment: const Alignment(0, 0.38),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: widget.isRunning ? 0 : 1,
                child: Text(
                  context.l.paused,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: context.mutedText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimerPainter extends CustomPainter {
  _TimerPainter({
    required this.progress,
    required this.breath,
    required this.showHalo,
    required this.trackColor,
    required this.arcColor,
  }) : super(repaint: Listenable.merge([progress, breath]));

  final Animation<double> progress;
  final Animation<double> breath;
  final bool showHalo;
  final Color trackColor;
  final Color arcColor;

  static const _radius = 118.0;
  static const _strokeWidth = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    if (showHalo) {
      canvas.drawCircle(
        center,
        _radius + 12 + 8 * breath.value,
        stroke(arcColor.withValues(alpha: 0.22 - 0.14 * breath.value), 2),
      );
    }
    canvas.drawCircle(center, _radius, stroke(trackColor, _strokeWidth));
    // A round cap would leave a dot behind at zero.
    if (progress.value <= 0) return;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: _radius),
      -pi / 2,
      2 * pi * progress.value,
      false,
      stroke(arcColor, _strokeWidth),
    );
  }

  @override
  bool shouldRepaint(_TimerPainter old) =>
      old.showHalo != showHalo ||
      old.arcColor != arcColor ||
      old.trackColor != trackColor;
}

class _Controls extends ConsumerWidget {
  const _Controls({required this.session, required this.phaseColor});

  final SessionState session;
  final Color phaseColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(sessionProvider.notifier);
    // Stop is the only way out of a session now, so a thumb that misses Pause
    // must not land on it. 24 either side keeps the row symmetric around Pause
    // and still fits 232pt of controls on the narrowest phone.
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ControlButton(
          icon: Icons.skip_next_rounded,
          label: context.l.skip,
          onTap: notifier.skip,
          outlined: true,
        ),
        const SizedBox(width: 24),
        _ControlButton(
          icon: session.isRunning
              ? Icons.pause_rounded
              : Icons.play_arrow_rounded,
          label: session.isRunning ? context.l.pause : context.l.resume,
          onTap: notifier.togglePause,
          color: phaseColor,
          large: true,
        ),
        const SizedBox(width: 24),
        _ControlButton(
          icon: Icons.stop_rounded,
          label: context.l.stop,
          onTap: () {
            final origin = session.origin;
            notifier.stop();
            context.go(origin);
          },
          outlined: true,
        ),
      ],
    );
  }
}

class _ControlButton extends StatefulWidget {
  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
    this.outlined = false,
    this.large = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  final bool outlined;
  final bool large;

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final _ControlButton(:icon, :label, :onTap, :color, :outlined, :large) =
        widget;
    final cs = Theme.of(context).colorScheme;
    final effectiveColor = color ?? cs.onSurface.withValues(alpha: 0.6);
    final size = large ? 72.0 : 56.0;
    final iconSize = large ? 32.0 : 24.0;

    // The circle is icon-only and the caption sits beside it as a separate
    // node, so the whole control is presented as one labelled button.
    void handleTap() {
      HapticFeedback.lightImpact();
      onTap();
    }

    return Semantics(
      button: true,
      label: label,
      onTap: handleTap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: handleTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Every circle is centred in the same height, which lines up the
            // captions under circles of two sizes.
            SizedBox(
              height: 72,
              child: Center(
                child: AnimatedScale(
                  scale: _pressed ? 0.92 : 1,
                  duration: const Duration(milliseconds: 110),
                  curve: Curves.easeOut,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      color: outlined ? Colors.transparent : effectiveColor,
                      shape: BoxShape.circle,
                      border: outlined
                          ? Border.all(
                              color: cs.onSurface.withValues(alpha: 0.15),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      icon,
                      size: iconSize,
                      // A filled glyph takes its ink from the fill it sits on, so
                      // the mark holds up against a fill of any lightness.
                      color: outlined
                          ? context.mutedText
                          : effectiveColor.onFill,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: context.mutedText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoneScreen extends StatefulWidget {
  const _DoneScreen({
    required this.cycleCount,
    required this.tasksPerCycle,
    required this.origin,
    required this.focused,
  });

  final int cycleCount;
  final int tasksPerCycle;
  final String origin;
  final Duration focused;

  @override
  State<_DoneScreen> createState() => _DoneScreenState();
}

class _DoneScreenState extends State<_DoneScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enter;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _enter = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _scale = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _enter, curve: Curves.elasticOut));
    _fade = CurveTween(
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    ).animate(_enter);
  }

  @override
  void dispose() {
    _enter.dispose();
    super.dispose();
  }

  String _subtitle(AppLocalizations l) {
    if (widget.cycleCount > 1 && widget.tasksPerCycle == 1) {
      return l.roundsComplete(widget.cycleCount);
    }
    if (widget.cycleCount > 1) {
      return l.roundsOfTasks(widget.cycleCount, widget.tasksPerCycle);
    }
    return l.tasksFinished(widget.tasksPerCycle);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _scale,
                  child: FadeTransition(
                    opacity: _fade,
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_rounded,
                        size: 48,
                        color: cs.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  context.l.sessionComplete,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _subtitle(context.l),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: context.mutedText,
                    height: 1.5,
                  ),
                ),
                if (widget.focused > Duration.zero) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: cs.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      context.l.timeFocused(widget.focused.pretty(context.l)),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 40),
                Consumer(
                  builder: (_, ref, _) => FilledButton(
                    onPressed: () {
                      // A quick timer has nothing to do with the task list.
                      if (widget.origin == '/tasks') {
                        ref.read(tasksProvider.notifier).resetDone();
                      }
                      ref.read(sessionProvider.notifier).stop();
                      context.go(widget.origin);
                    },
                    child: Text(context.l.done),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
