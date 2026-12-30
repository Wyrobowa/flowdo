import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import '../widgets/back_to.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackTo(
      route: '/settings',
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: context.l.back,
            onPressed: () => context.go('/settings'),
          ),
          title: Text(context.l.privacyPolicy),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
          children: [
            _Section(
              title: context.l.privacyDataTitle,
              body: context.l.privacyDataBody,
            ),
            _Section(
              title: context.l.privacyNotificationsTitle,
              body: context.l.privacyNotificationsBody,
            ),
            _Section(
              title: context.l.privacyAnalyticsTitle,
              body: context.l.privacyAnalyticsBody,
            ),
            _Section(
              title: context.l.privacyPurchasesTitle,
              body: context.l.privacyPurchasesBody,
            ),
            _Section(
              title: context.l.privacyContactTitle,
              body: context.l.privacyContactBody(
                'aniawyroba@gmail.com',
                'github.com/Wyrobowa/flowdo/issues',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          // Selectable, so the contact details can be copied.
          SelectableText(
            body,
            style: TextStyle(
              fontSize: 15,
              color: cs.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
