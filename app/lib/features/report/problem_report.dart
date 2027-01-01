/// A problem report, and the two things outside the app it needs.
///
/// A report is an email the user sends from their own email app. The app
/// writes it, shows it in full and hands it over; it cannot send it, because
/// it has no internet permission (ADR-0004, ADR-0032). What goes into one is
/// decided here and nowhere else, so that the review screen and the email
/// cannot differ.
///
/// Includes:
///     - problemReportAddress: Where reports are sent.
///     - ProblemReport: One report, as an email.
///     - deviceChannelName: The channel Android names its version on.
///     - androidVersionProvider: That version.
///     - emailLauncherProvider: Opens the email app.
library;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meta/meta.dart';
import 'package:url_launcher/url_launcher.dart';

/// Where reports are sent: an address that belongs to the project.
///
/// Named in PRIVACY_POLICY.md as well, and `problem_report_test.dart` fails if
/// the two differ.
const String problemReportAddress = 'proj.selene@gmail.com';

/// Problem report: one email, ready to hand to an email app.
///
/// Holds what the user wrote and the app's and Android's versions. Nothing
/// recorded in the app and nothing from the activity log is in it, and there
/// is no field here that could carry either.
///
/// Attributes:
///     subject (String): The subject line.
///     body (String): The message, exactly as it will be sent.
@immutable
final class ProblemReport {
  /// Creates a report from text that is already complete.
  ///
  /// Args:
  ///     subject (String): The subject line.
  ///     body (String): The message, with its lines separated by newlines.
  const ProblemReport({required this.subject, required this.body});

  /// The subject line.
  final String subject;

  /// The message, exactly as it will be sent.
  final String body;

  /// The link that opens an email app with this report filled in.
  ///
  /// Encoded by hand rather than with `Uri`'s query parameters, which write a
  /// space as a plus sign. That is right for a web form and wrong for an
  /// email: the plus signs arrive in the message. RFC 6068 also wants a line
  /// break as a carriage return and a line feed.
  Uri get mailto => Uri.parse(
    'mailto:$problemReportAddress'
    '?subject=${Uri.encodeComponent(subject)}'
    '&body=${Uri.encodeComponent(body.replaceAll('\n', '\r\n'))}',
  );

  /// The report as plain text, for a phone with no email app.
  ///
  /// The address comes with it, because whoever copies it has to send it from
  /// somewhere else.
  String get asText => '$problemReportAddress\n$subject\n\n$body';
}

/// The channel Android's version is asked for on.
///
/// Answered by `MainActivity`, and `main_activity_test.dart` holds the two
/// names together.
const String deviceChannelName = 'io.github.proteusnell.period_tracker/device';

/// Android's version as people know it, such as "15", or null if it cannot be
/// read.
///
/// Dart can read only the build's own name, such as "BP1A.250505.005", which
/// says nothing to most people who would be shown it on the review screen. A
/// report without it is still worth sending, so a failure is null and not an
/// error.
final FutureProvider<String?> androidVersionProvider = FutureProvider<String?>((
  ref,
) async {
  try {
    return await const MethodChannel(
      deviceChannelName,
    ).invokeMethod<String>('androidVersion');
  } on PlatformException {
    return null;
  } on MissingPluginException {
    return null;
  }
});

/// Opens an email app on a `mailto` link, and says whether one opened.
///
/// A provider so that a test can stand in for it. The real one never opens the
/// link inside this app, for the reason `BrowserHandoff` gives.
final Provider<Future<bool> Function(Uri)> emailLauncherProvider =
    Provider<Future<bool> Function(Uri)>(
      (ref) => (link) async {
        try {
          return await launchUrl(link, mode: LaunchMode.externalApplication);
        } on PlatformException {
          return false;
        }
      },
    );
