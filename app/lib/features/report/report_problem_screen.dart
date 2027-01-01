/// Report a problem, in two screens.
///
/// The first asks what went wrong. The second shows the whole email before the
/// user's own email app is opened with it, because that is the moment
/// something they wrote leaves an app that promises nothing does (ADR-0032).
///
/// Includes:
///     - ReportProblemScreen: The form.
///     - ReviewReportScreen: The finished report, and the two ways to send it.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:period_tracker/core/theme.dart';
import 'package:period_tracker/data/transfer/export_v1.dart';
import 'package:period_tracker/features/common/snack.dart';
import 'package:period_tracker/features/report/problem_report.dart';
import 'package:period_tracker/l10n/app_localizations.dart';

/// Report problem screen: what went wrong, and optionally how.
///
/// Nothing typed here is stored. Leaving the screen discards it, and going
/// back from the review finds it as it was.
class ReportProblemScreen extends ConsumerStatefulWidget {
  /// Creates the form.
  const ReportProblemScreen({super.key});

  @override
  ConsumerState<ReportProblemScreen> createState() =>
      _ReportProblemScreenState();
}

/// State for [ReportProblemScreen]: the two fields, and whether the required
/// one was left empty.
///
/// Attributes:
///     _problem (TextEditingController): What went wrong. Required.
///     _context (TextEditingController): What the user was doing. Optional.
///     _missing (bool): Whether a review was asked for with nothing written.
class _ReportProblemScreenState extends ConsumerState<ReportProblemScreen> {
  /// What went wrong. Required.
  final TextEditingController _problem = TextEditingController();

  /// What the user was doing, and on which phone. Optional.
  final TextEditingController _context = TextEditingController();

  /// Whether a review was asked for with nothing written.
  bool _missing = false;

  @override
  void dispose() {
    _problem.dispose();
    _context.dispose();
    super.dispose();
  }

  /// Compose the report and show it, or say what is missing.
  ///
  /// Returns:
  ///     `Future<void>`: Completes once the review has been opened, or the
  ///     missing field marked.
  Future<void> _review() async {
    final problem = _problem.text.trim();
    if (problem.isEmpty) {
      setState(() => _missing = true);
      return;
    }
    final l10n = AppLocalizations.of(context);
    final doing = _context.text.trim();
    final android = await ref.read(androidVersionProvider.future);
    if (!mounted) return;
    final report = ProblemReport(
      subject: l10n.reportSubject,
      body: <String>[
        '${l10n.reportBodyProblem}\n$problem',
        if (doing.isNotEmpty) '${l10n.reportBodyContext}\n$doing',
        <String>[
          l10n.reportBodyApp(appVersionName),
          if (android != null) l10n.reportBodyAndroid(android),
        ].join('\n'),
      ].join('\n\n'),
    );
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReviewReportScreen(report: report),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            TextField(
              controller: _problem,
              minLines: 4,
              maxLines: 10,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) {
                if (_missing) setState(() => _missing = false);
              },
              decoration: InputDecoration(
                labelText: l10n.reportProblemLabel,
                errorText: _missing ? l10n.reportProblemMissing : null,
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _context,
              minLines: 3,
              maxLines: 10,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.reportContextLabel,
                helperText: l10n.reportContextHelper,
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.reportWarning,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => unawaited(_review()),
              child: Text(l10n.reportReview),
            ),
          ],
        ),
      ),
    );
  }
}

/// Review report screen: the whole email, and the two ways to send it.
///
/// Attributes:
///     report (ProblemReport): What will be handed over.
class ReviewReportScreen extends ConsumerWidget {
  /// Creates the review.
  ///
  /// Args:
  ///     report (ProblemReport): What will be handed over. Shown from the same
  ///         object the email is made from, so what is read is what is sent.
  const ReviewReportScreen({required this.report, super.key});

  /// What will be handed over.
  final ProblemReport report;

  /// Open the email app, and say so if there is none.
  ///
  /// Args:
  ///     context (BuildContext): Where the message is shown.
  ///     ref (WidgetRef): For the launcher.
  ///
  /// Returns:
  ///     `Future<void>`: Completes once an app has opened or the failure has
  ///     been reported.
  Future<void> _openEmail(BuildContext context, WidgetRef ref) async {
    final opened = await ref.read(emailLauncherProvider)(report.mailto);
    if (opened || !context.mounted) return;
    showAppSnackBar(context, AppLocalizations.of(context).reportEmailFailed);
  }

  /// Copy the report, with the address it goes to.
  ///
  /// Args:
  ///     context (BuildContext): Where the confirmation is shown.
  ///
  /// Returns:
  ///     `Future<void>`: Completes once the report is on the clipboard.
  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: report.asText));
    if (!context.mounted) return;
    showAppSnackBar(context, AppLocalizations.of(context).reportCopied);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final rows = <(String, String)>[
      (l10n.reportToLabel, problemReportAddress),
      (l10n.reportSubjectLabel, report.subject),
      (l10n.reportMessageLabel, report.body),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportReviewTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: <Widget>[
            Text(l10n.reportReviewIntro),
            const SizedBox(height: 16),
            // An outline and not a Card: a filled card is for something that
            // can be acted on (AND-39), and this is only to be read.
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outline),
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    for (final (index, (label, value)) in rows.indexed) ...[
                      if (index > 0)
                        Divider(
                          height: 21,
                          thickness: 1,
                          color: theme.colorScheme.outline.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      Text(
                        label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(value),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(l10n.reportAddressNote, style: theme.textTheme.bodySmall),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => unawaited(_openEmail(context, ref)),
              child: Text(l10n.reportOpenEmail),
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => unawaited(_copy(context)),
              child: Text(l10n.reportCopy),
            ),
          ],
        ),
      ),
    );
  }
}
