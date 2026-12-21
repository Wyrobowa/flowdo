import 'package:flutter/material.dart';

/// Keeps Flowdo phone-sized on wide screens: on an iPad, a tablet or a
/// browser the app sits in a centred column instead of stretching edge to
/// edge. Everything inside sees the column's width as the screen's, so sheets,
/// the timer ring and the steppers size themselves as they do on a phone.
class CompactFrame extends StatelessWidget {
  const CompactFrame({super.key, required this.child});

  /// About the width of the largest phones, in logical pixels.
  static const maxWidth = 480.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width <= maxWidth) return child;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: SizedBox(
          width: maxWidth,
          child: MediaQuery(
            data: media.copyWith(size: Size(maxWidth, media.size.height)),
            child: child,
          ),
        ),
      ),
    );
  }
}
