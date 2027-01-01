// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Selene';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNotNow => 'Not now';

  @override
  String get navLog => 'Today';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navInsights => 'Insights';

  @override
  String get navLearn => 'Learn';

  @override
  String get navSettings => 'Settings';

  @override
  String get onboardingTitle => 'Before you start';

  @override
  String get onboardingIntro =>
      'Selene records your cycle on your phone and predicts when your next period is likely to start. We do not collect any of it. The app has no internet permission, and nothing you record leaves your phone unless you choose to send it.';

  @override
  String get onboardingWhatItIsNotTitle => 'What Selene is not';

  @override
  String get onboardingNotContraception =>
      'Selene is not contraception. It cannot tell you when sex is unlikely to lead to pregnancy, and it must never be used to try.';

  @override
  String get onboardingNotMedical =>
      'Selene does not give medical advice. If something about your cycle worries you, talk to a doctor or nurse.';

  @override
  String get onboardingNotDiagnostic =>
      'Predictions come from the dates you record and nothing else, so Selene cannot diagnose anything. Illness, stress, medicines and contraception can all move a period, and predictions do not account for them.';

  @override
  String get onboardingAlwaysARange =>
      'Predictions come as a range of days, never a single date, because cycles vary too much for one date to be accurate.';

  @override
  String get onboardingAcknowledge => 'I understand';

  @override
  String get onboardingFirstEntryTitle => 'When did your last period start?';

  @override
  String get onboardingFirstEntryBody =>
      'One date is enough to begin. Predictions start wide and get narrower as you log more cycles.';

  @override
  String get onboardingFirstEntrySkip => 'Skip for now';

  @override
  String get onboardingFirstEntrySaved => 'Saved. You can change it any time.';

  @override
  String logWeekBleedingSuffix(String label) {
    return '$label, bleeding logged';
  }

  @override
  String get logWeekBackToToday => 'Back to today';

  @override
  String get logWeekPrevious => 'Previous week';

  @override
  String get logWeekNext => 'Next week';

  @override
  String logWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String get logDayNothingRecorded => 'Nothing recorded for this day.';

  @override
  String get logDayFutureUnrecordable =>
      'That day has not happened yet, so there is nothing to record.';

  @override
  String logDayRelativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: 'Yesterday',
    );
    return '$_temp0';
  }

  @override
  String get logDayLockedTitle => 'Changes here can move your predicted dates.';

  @override
  String get logDayUnlock => 'Unlock';

  @override
  String get logDayStandDown => 'Stop asking for 30 minutes';

  @override
  String logDayStandDownDone(String time) {
    return 'The app will not ask again until $time.';
  }

  @override
  String get logDaySymptomsRecorded => 'Symptoms';

  @override
  String logDayTemperatureWithUnit(String value, String unit) {
    return '$value$unit';
  }

  @override
  String logDaySymptomWithSeverity(String symptom, String severity) {
    return '$symptom · $severity';
  }

  @override
  String get logGreetingMorning => 'Good morning';

  @override
  String get logGreetingAfternoon => 'Good afternoon';

  @override
  String get logGreetingEvening => 'Good evening';

  @override
  String logPhaseAndDay(String phase, int day) {
    return '$phase · day $day';
  }

  @override
  String logDayOfCycleShort(int day) {
    return 'Day $day';
  }

  @override
  String logCountdownRange(int from, int to) {
    return 'in $from–$to days';
  }

  @override
  String get logCountdownCaption => 'until your period is expected';

  @override
  String get logCountdownNow => 'any day now';

  @override
  String get logCountdownNowCaption => 'you are inside the expected range';

  @override
  String get logCountdownNothingYet => 'not yet';

  @override
  String get logCountdownNothingYetCaption =>
      'log a period start and this fills in';

  @override
  String get logCountdownLater => 'later than expected';

  @override
  String logCountdownLaterCaption(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days past the expected range',
      one: '1 day past the expected range',
    );
    return '$_temp0';
  }

  @override
  String get logCountdownLostTrack => 'lost track';

  @override
  String get logCountdownLostTrackCaption =>
      'log your latest period start and this picks up again';

  @override
  String get logCountdownNoRange => 'no range';

  @override
  String get logCountdownNoRangeCaption =>
      'your cycles vary too much for a useful one';

  @override
  String get logCountdownPaused => 'paused';

  @override
  String get logCountdownPausedCaption =>
      'no prediction while a pregnancy is recorded';

  @override
  String get logCountdownCheckDates => 'check dates';

  @override
  String get logCountdownCheckDatesCaption =>
      'the stored dates need a look before this fills in';

  @override
  String logRingLabel(String summary) {
    return 'Your cycle as a ring. $summary';
  }

  @override
  String get logLegendOvulation => 'Ovulation';

  @override
  String logStartedOn(String date) {
    return 'Period started $date';
  }

  @override
  String get logPeriodStartedToday => 'Period started today';

  @override
  String logPeriodStartedOnDay(String day) {
    return 'Period started $day';
  }

  @override
  String get logWhenDidItStart => 'When did it start?';

  @override
  String get logDayToday => 'Today';

  @override
  String get logDayYesterday => 'Yesterday';

  @override
  String logDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get logStillBleeding => 'Still bleeding today';

  @override
  String get logNotBleeding => 'Not bleeding today';

  @override
  String get logFlowTitle => 'Flow';

  @override
  String get logFlowNone => 'None';

  @override
  String get logFlowSpotting => 'Spotting';

  @override
  String get logFlowLight => 'Light';

  @override
  String get logFlowMedium => 'Medium';

  @override
  String get logFlowHeavy => 'Heavy';

  @override
  String get logBleedingYes => 'Bleeding';

  @override
  String get logBleedingNo => 'None';

  @override
  String get logSymptomsTitle => 'Anything else today?';

  @override
  String get logMeasurementsTitle => 'Temperature, mucus and progesterone';

  @override
  String get logMeasurementsHint =>
      'Optional, and only a record. Selene does not use any of these to predict anything or to estimate ovulation.';

  @override
  String get logTemperatureLabel => 'Basal body temperature';

  @override
  String get logTemperatureCelsius => '°C';

  @override
  String get logTemperatureFahrenheit => '°F';

  @override
  String logTemperatureInvalid(String low, String high) {
    return 'Enter a temperature between $low and $high.';
  }

  @override
  String get logMucusTitle => 'Cervical mucus';

  @override
  String get logMucusDry => 'Dry';

  @override
  String get logMucusSticky => 'Sticky';

  @override
  String get logMucusCreamy => 'Creamy';

  @override
  String get logMucusWatery => 'Watery';

  @override
  String get logMucusEggWhite => 'Egg white';

  @override
  String get logProgesteroneTitle => 'Progesterone';

  @override
  String get logPdgStripLabel => 'Home PdG strip';

  @override
  String get logPdgNegative => 'Negative';

  @override
  String get logPdgPositive => 'Positive';

  @override
  String get logProgesteroneBloodLabel => 'Blood test result';

  @override
  String get logProgesteroneUnitLabel => 'Unit';

  @override
  String get logProgesteroneNgPerMl => 'ng/mL';

  @override
  String get logProgesteroneNmolPerL => 'nmol/L';

  @override
  String get logProgesteroneInvalid =>
      'Enter the result as a number above zero.';

  @override
  String get logIntercourseTitle => 'Intercourse';

  @override
  String get logIntercourseHint =>
      'Optional, and not used for predictions. Tap again to clear.';

  @override
  String get logIntercourseProtected => 'Protected';

  @override
  String get logIntercourseUnprotected => 'Unprotected';

  @override
  String get calendarLegendIntercourse => 'Intercourse logged';

  @override
  String calendarCellIntercourseSuffix(String label) {
    return '$label, intercourse logged';
  }

  @override
  String get onboardingSensitiveTitle => 'About recording intercourse';

  @override
  String get onboardingSensitiveBody =>
      'You can record intercourse, and whether it was protected. It is the most sensitive thing Selene stores. Recording it is optional, it stays on your phone like everything else, none of it reaches us, and it is never used to predict anything. The app lock in Settings can ask for your fingerprint or PIN before anything shows.';

  @override
  String get logSectionPhysical => 'Physical';

  @override
  String get logSectionMental => 'Mental';

  @override
  String get logSectionEmotional => 'Emotional';

  @override
  String get logSymptomCramps => 'Cramps';

  @override
  String get logSymptomHeadache => 'Headache';

  @override
  String get logSymptomBloating => 'Bloating';

  @override
  String get logSymptomNausea => 'Nausea';

  @override
  String get logSymptomBreastTenderness => 'Sore breasts';

  @override
  String get logSymptomBackPain => 'Back pain';

  @override
  String get logSymptomAcne => 'Breakouts';

  @override
  String get logSymptomDigestiveUpset => 'Digestive upset';

  @override
  String get logSymptomSleep => 'Sleep';

  @override
  String get logSymptomBrainFog => 'Brain fog';

  @override
  String get logSymptomPoorConcentration => 'Poor concentration';

  @override
  String get logSymptomMood => 'Mood swings';

  @override
  String get logSymptomEnergy => 'Energy';

  @override
  String get logSymptomIrritability => 'Irritability';

  @override
  String get logSymptomAnxiety => 'Anxiety';

  @override
  String get logSymptomLowMood => 'Low mood';

  @override
  String get logSeverityMild => 'Mild';

  @override
  String get logSeverityModerate => 'Moderate';

  @override
  String get logSeveritySevere => 'Severe';

  @override
  String get logSeverityHint =>
      'Tap to record, press and hold to choose how strong it was.';

  @override
  String get logEntrySaved => 'Saved';

  @override
  String get logEntryRemoved => 'Removed';

  @override
  String get logNothingLoggedYet => 'Nothing logged for today yet.';

  @override
  String logDayInProgress(int day) {
    return 'Day $day of this cycle';
  }

  @override
  String get logWelcomeBack =>
      'Welcome back. Log a day and the predictions pick up again.';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarPreviousMonth => 'Previous month';

  @override
  String get calendarNextMonth => 'Next month';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarLegendPeriod => 'Period';

  @override
  String get calendarLegendPredicted => 'Predicted window';

  @override
  String get calendarLegendToday => 'Today';

  @override
  String calendarEditDay(String date) {
    return 'Edit $date';
  }

  @override
  String calendarCellPlain(String date) {
    return '$date';
  }

  @override
  String calendarCellPeriodDay(String date, int day) {
    return '$date, period day $day';
  }

  @override
  String calendarCellPredicted(String date) {
    return '$date, inside predicted window';
  }

  @override
  String calendarCellPeriodAndPredicted(String date, int day) {
    return '$date, period day $day, inside predicted window';
  }

  @override
  String calendarCellTodaySuffix(String label) {
    return '$label, today';
  }

  @override
  String calendarCellSymptomsSuffix(String label) {
    return '$label, symptoms recorded';
  }

  @override
  String get calendarNoPredictedWindow =>
      'No predicted window is shown yet. There are not enough logged cycles to work one out.';

  @override
  String get calendarLongPressHint => 'Hold any day to change it.';

  @override
  String get insightsTitle => 'Insights';

  @override
  String get insightsDisclaimer =>
      'Predictions are estimates based on the information logged. This does not serve as a contraceptive aid or medical advice.';

  @override
  String get insightsNextPeriodTitle => 'Next period';

  @override
  String insightsWindowRange(String start, String end) {
    return 'Between $start and $end';
  }

  @override
  String insightsMostLikely(String date) {
    return 'Most likely around $date';
  }

  @override
  String get insightsFourInFive =>
      'About four out of five times start in this range.';

  @override
  String get insightsLateRange =>
      'It is later than expected, so this range has moved forward. A late period is harder to predict, so take it as a rough guide.';

  @override
  String get insightsLateNotLogged =>
      'If it has started and is not logged yet, logging its first day updates this.';

  @override
  String get insightsLaterTitle => 'Later than expected';

  @override
  String insightsLaterBody(String start, String end) {
    return 'It was expected between $start and $end. A new range would now be too wide to help, so none is shown. If it has started and is not logged yet, logging its first day updates this.';
  }

  @override
  String insightsHalfTheTime(String start, String end) {
    return 'About half the time it starts between $start and $end.';
  }

  @override
  String get insightsConfidenceHigh => 'Narrow range';

  @override
  String get insightsConfidenceMedium => 'Moderate range';

  @override
  String get insightsConfidenceLow => 'Wide range';

  @override
  String insightsBasedOnCycles(int count) {
    return 'Based on your last $count cycles.';
  }

  @override
  String get insightsNotPersonalisedYet =>
      'Based on typical cycles which improve as you log your cycles.';

  @override
  String get insightsNoDataTitle => 'Nothing logged yet';

  @override
  String get insightsNoDataBody =>
      'Log the day your last period started and this screen fills in. Typical cycles run about 29 days, and your own figures replace that number as you log.';

  @override
  String get insightsTooIrregularTitle =>
      'Your cycles vary too much for a useful range';

  @override
  String get insightsTooIrregularBody =>
      'Cycles that vary this much are worth showing a clinician. Your figures are below, and they get more precise the more you log.';

  @override
  String get insightsLostTrackTitle => 'It has been a while';

  @override
  String insightsLostTrackBody(int days) {
    return 'Your last logged period started $days days ago. That is too long to predict from, so nothing is shown here. If one has come since, logging its first day starts predictions again.';
  }

  @override
  String get insightsInconsistentTitle => 'The stored dates disagree';

  @override
  String get insightsInconsistentBody =>
      'Two of the stored dates cannot both be right, so no prediction is shown. Check the calendar for a day that looks wrong.';

  @override
  String get insightsClockChanged =>
      'The device date looks like it has moved backwards. Check it before trusting anything here.';

  @override
  String get insightsYourCyclesTitle => 'Your cycles';

  @override
  String insightsTypicalLength(String days) {
    return 'Typically $days days';
  }

  @override
  String insightsVariability(String days) {
    return 'Varying by about $days days';
  }

  @override
  String insightsRange(int shortest, int longest) {
    return 'Between $shortest and $longest days';
  }

  @override
  String insightsCyclesRecorded(int count) {
    return '$count cycles recorded';
  }

  @override
  String get insightsNotEnoughForStats =>
      'Log a second cycle to see how much yours vary.';

  @override
  String get insightsChartTitle => 'Cycle lengths';

  @override
  String insightsChartSummary(
    int count,
    int shortest,
    int longest,
    String median,
  ) {
    return 'Bar chart of your last $count cycle lengths, from $shortest to $longest days, typically $median.';
  }

  @override
  String get insightsChartShowTable => 'Show as a table';

  @override
  String get insightsChartShowChart => 'Show as a chart';

  @override
  String get insightsChartColumnCycle => 'Cycle';

  @override
  String get insightsChartColumnStarted => 'Started';

  @override
  String get insightsChartColumnLength => 'Length';

  @override
  String insightsChartLengthDays(int days) {
    return '$days days';
  }

  @override
  String get insightsTrackRecordTitle => 'How this app has done';

  @override
  String insightsTrackRecordScore(int total, int hits, int days) {
    return 'Of your last $total predictions, $hits were within $days days.';
  }

  @override
  String insightsTrackRecordError(String days) {
    return 'It has been off by about $days days on average.';
  }

  @override
  String get insightsTrackRecordNotYet =>
      'After a few more cycles, this app will show how accurate its own predictions have been.';

  @override
  String get insightsTrackRecordExplain =>
      'Worked out on this device by re-running the prediction against cycles you had already logged.';

  @override
  String insightsLoggingCompleteness(int logged, int total) {
    return 'You logged $logged of the $total days in this cycle.';
  }

  @override
  String get notificationChannelPredictions => 'Predictions';

  @override
  String get notificationChannelPredictionsDescription =>
      'When a period is expected, and when the predicted window has passed.';

  @override
  String get notificationChannelReminders => 'Logging reminders';

  @override
  String get notificationChannelRemindersDescription =>
      'An occasional prompt if nothing has been logged for a while. Off unless you turn it on.';

  @override
  String get notificationGenericTitle => 'Selene';

  @override
  String get notificationGenericBody =>
      'Open the app to see what this is about.';

  @override
  String get notificationWindowOpeningTitle => 'A period is expected soon';

  @override
  String notificationWindowOpeningBody(String start, String end) {
    return 'The predicted window runs from $start to $end.';
  }

  @override
  String get notificationLikelyStartedTitle => 'Has it started?';

  @override
  String get notificationLikelyStartedBody =>
      'The predicted window is open and nothing is logged yet.';

  @override
  String get notificationNudgeTitle => 'Nothing logged for a while';

  @override
  String get notificationNudgeBody =>
      'Logging a day keeps the predictions useful. No hurry.';

  @override
  String get notificationLateNoticeTitle => 'Later than expected';

  @override
  String get notificationLateNoticeBody =>
      'The expected range has passed with no period logged. Cycles vary, and a prediction can simply be wrong.';

  @override
  String get notificationLogAction => 'Started today';

  @override
  String get notificationChannelMedicines => 'Medicine reminders';

  @override
  String get notificationChannelMedicinesDescription =>
      'At the times you set on each medicine. None unless you set one.';

  @override
  String notificationMedicineTitle(String medicine) {
    return 'Time for $medicine';
  }

  @override
  String notificationMedicineBody(String time) {
    return 'The reminder you set for $time.';
  }

  @override
  String get logMissedReminder =>
      'A reminder was due while the app was closed. Some phones stop scheduled reminders to save battery.';

  @override
  String get settingsNudgeEnabled => 'Nudge me if I stop logging';

  @override
  String get settingsNudgeSubtitle =>
      'Off by default. At most one every seven days, and none once predictions have stopped.';

  @override
  String get settingsDetailedNotifications => 'Show details on the lock screen';

  @override
  String get settingsDetailedNotificationsSubtitle =>
      'Off by default. While it is off, notifications show only the app name until the phone is unlocked.';

  @override
  String get settingsBatteryNoteTitle => 'If reminders do not arrive';

  @override
  String get settingsBatteryNoteBody =>
      'Some phones stop scheduled reminders to save battery. If yours stop arriving, allow this app to run in the background in your battery settings.';

  @override
  String get settingsNotificationPermissionTitle => 'Turn on reminders?';

  @override
  String get settingsNotificationPermissionBody =>
      'Now that you have logged a cycle, this app can remind you before the next one is expected. Change it any time.';

  @override
  String get settingsNotificationPermissionAllow => 'Turn on reminders';

  @override
  String get settingsNotificationsBlockedTitle =>
      'Notifications are off for Selene';

  @override
  String get settingsNotificationsBlockedBody =>
      'Your phone does not let Selene show notifications, so this stays off. Allow notifications for Selene in your phone\'s settings, then turn this on again.';

  @override
  String get settingsNotificationsBlockedOpen => 'Open phone settings';

  @override
  String get settingsExactRemindersTitle => 'Let reminders arrive on time?';

  @override
  String get settingsExactRemindersBody =>
      'Android decides when a reminder actually goes off, and unless you allow it, one set for 08:00 can arrive minutes or longer afterwards. Allowing it opens a settings screen of Android\'s own, and nothing else changes: the reminder stays on your phone, as it was.';

  @override
  String get settingsExactRemindersAllow => 'Open settings';

  @override
  String get settingsExactRemindersOn => 'Reminders arrive on time';

  @override
  String get settingsExactRemindersOnSubtitle =>
      'Medicine reminders are set for the minute you chose.';

  @override
  String get settingsExactRemindersOff => 'Reminders may arrive late';

  @override
  String get settingsExactRemindersOffSubtitle =>
      'A medicine reminder can arrive minutes or longer after the time you set. Tap to let Android deliver it on time.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsDataSection => 'Your data';

  @override
  String get settingsExport => 'Export a backup';

  @override
  String get settingsExportSubtitle =>
      'Writes a file to a location you choose, protected by a passphrase if you like. Nothing else backs this app up.';

  @override
  String settingsExportDone(int count) {
    return 'Backup written: $count days.';
  }

  @override
  String get settingsExportFailed => 'The backup could not be written.';

  @override
  String settingsExportDoneProtected(int count) {
    return 'Protected backup written: $count days.';
  }

  @override
  String get settingsExportProtectTitle =>
      'Protect this backup with a passphrase?';

  @override
  String get settingsExportProtectBody =>
      'Without one, the backup is a readable file, and anyone who gets hold of it can read what you recorded. With one, it opens only with the passphrase. Nobody can recover a forgotten passphrase, not even you, so keep it somewhere safe.';

  @override
  String get settingsExportPassphraseLabel => 'Passphrase';

  @override
  String get settingsExportPassphraseConfirmLabel =>
      'The same passphrase again';

  @override
  String settingsExportPassphraseTooShort(int count) {
    return 'Use at least $count characters. A few unrelated words are easier to remember than a short password.';
  }

  @override
  String get settingsExportPassphraseMismatch =>
      'The two passphrases are not the same.';

  @override
  String get settingsExportWithoutPassphrase => 'Save without one';

  @override
  String get settingsExportWithPassphrase => 'Protect and save';

  @override
  String get settingsPassphraseShow => 'Show passphrase';

  @override
  String get settingsPassphraseHide => 'Hide passphrase';

  @override
  String get settingsImportPassphraseTitle => 'This backup is protected';

  @override
  String get settingsImportPassphraseBody =>
      'Enter the passphrase it was saved with.';

  @override
  String get settingsImportPassphraseOpen => 'Open';

  @override
  String get settingsImportPassphraseWrong =>
      'That passphrase does not open this backup.';

  @override
  String get settingsImportProtectedNewer =>
      'This backup was protected by a newer version of Selene. Update the app to open it.';

  @override
  String get settingsImportProtectedDamaged =>
      'This protected backup is damaged and cannot be opened.';

  @override
  String get settingsImport => 'Restore from a backup';

  @override
  String get settingsImportSubtitle =>
      'Replaces everything currently stored with the contents of the file.';

  @override
  String get settingsImportConfirmTitle => 'Replace everything?';

  @override
  String settingsImportConfirmBody(int count, int incoming) {
    return 'Restoring replaces all $count days currently stored with the $incoming days in this backup. This cannot be undone.';
  }

  @override
  String settingsImportDone(int count, String date) {
    return 'Restored $count days from a backup taken on $date.';
  }

  @override
  String get settingsSummary => 'Summary for a doctor';

  @override
  String get settingsSummarySubtitle =>
      'A PDF of your periods, cycles, symptoms, conditions and medicines over a span you choose, saved where you choose.';

  @override
  String get settingsSpreadsheet => 'Export as spreadsheet files';

  @override
  String get settingsSpreadsheetSubtitle =>
      'The same as CSV files, to open in a spreadsheet and work with yourself.';

  @override
  String get summarySpanTitle => 'How far back?';

  @override
  String get summarySpanBody =>
      'It covers period dates, cycle lengths, symptoms, temperature, mucus and progesterone, conditions and medicines. Intercourse is never included.';

  @override
  String get summarySpanThreeMonths => 'The last 3 months';

  @override
  String get summarySpanSixMonths => 'The last 6 months';

  @override
  String get summarySpanYear => 'The last year';

  @override
  String get summarySpanEverything => 'Everything';

  @override
  String get settingsSummaryDone =>
      'Saved the summary in the folder you chose.';

  @override
  String settingsSpreadsheetDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saved $count files in the folder you chose.',
      one: 'Saved 1 file in the folder you chose.',
    );
    return '$_temp0';
  }

  @override
  String get settingsSummaryFailed =>
      'It could not be saved there. Try another folder.';

  @override
  String get settingsSummaryNothing =>
      'Nothing is logged in that span, so there is nothing to summarise.';

  @override
  String get summaryPdfTitle => 'Cycle summary';

  @override
  String summaryPdfSpan(String from, String to) {
    return '$from to $to';
  }

  @override
  String summaryPdfAbout(String date) {
    return 'Made with Selene on $date, from what the person it belongs to logged in the app. It is a personal record, not a clinical measurement and not a diagnosis.';
  }

  @override
  String get summaryPdfCyclesHeading => 'Periods and cycles';

  @override
  String get summaryPdfCyclesUnknown =>
      'Some logged days contradict each other, so the cycles could not be worked out from them. The logged days are in the spreadsheet export.';

  @override
  String get summaryPdfNoPeriods => 'No period started in this span.';

  @override
  String summaryPdfPeriodsStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count periods started in this span.',
      one: '1 period started in this span.',
    );
    return '$_temp0';
  }

  @override
  String summaryPdfCycleLength(
    int count,
    String median,
    String shortest,
    String longest,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cycle length in days, from one period\'s start to the next: median $median, from $shortest to $longest, over $count complete cycles.',
      one:
          'Cycle length in days, from one period\'s start to the next: $median, over 1 complete cycle.',
    );
    return '$_temp0';
  }

  @override
  String summaryPdfBleeding(
    int count,
    String median,
    String shortest,
    String longest,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Days of bleeding: median $median, from $shortest to $longest, over $count periods.',
      one: 'Days of bleeding: $median, for 1 period.',
    );
    return '$_temp0';
  }

  @override
  String get summaryPdfNotCounted =>
      'A cycle with a note is left out of the median, as the app leaves it out of its predictions.';

  @override
  String get summaryPdfColumnStarted => 'Period started';

  @override
  String get summaryPdfColumnBleeding => 'Days of bleeding';

  @override
  String get summaryPdfColumnLength => 'Cycle length (days)';

  @override
  String get summaryPdfColumnNote => 'Note';

  @override
  String get summaryPdfStillGoing => 'Still going';

  @override
  String get summaryPdfShort => 'Under 15 days';

  @override
  String get summaryPdfLong => 'Over 90 days';

  @override
  String get summaryPdfOutlier => 'Unusual for this record';

  @override
  String get summaryPdfSymptomsHeading => 'Symptoms';

  @override
  String get summaryPdfSymptomsIntro =>
      'How many days each symptom was logged on, and how strongly it was felt.';

  @override
  String get summaryPdfNoSymptoms => 'No symptoms were logged in this span.';

  @override
  String get summaryPdfColumnSymptom => 'Symptom';

  @override
  String get summaryPdfColumnDays => 'Days';

  @override
  String get summaryPdfMeasurementsHeading =>
      'Temperature, mucus and progesterone';

  @override
  String get summaryPdfMeasurementsNote =>
      'Recorded only. The app does not use them to predict anything or to estimate ovulation.';

  @override
  String summaryPdfTemperature(
    int count,
    String lowest,
    String highest,
    String unit,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Basal body temperature: $count readings, from $lowest to $highest $unit.',
      one: 'Basal body temperature: 1 reading, $lowest $unit.',
    );
    return '$_temp0';
  }

  @override
  String summaryPdfMucus(String days) {
    return 'Cervical mucus: $days.';
  }

  @override
  String summaryPdfMucusKind(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$kind on $_temp0';
  }

  @override
  String summaryPdfPdg(String results) {
    return 'Home PdG strips: $results.';
  }

  @override
  String summaryPdfPdgResult(String result, String date) {
    return '$result on $date';
  }

  @override
  String summaryPdfBlood(String results) {
    return 'Blood progesterone: $results.';
  }

  @override
  String summaryPdfBloodResult(String value, String unit, String date) {
    return '$value $unit on $date';
  }

  @override
  String get summaryPdfConditionsHeading => 'Conditions';

  @override
  String get summaryPdfNoConditions => 'None recorded during this span.';

  @override
  String summaryPdfConditionSince(String condition, String start) {
    return '$condition: since $start';
  }

  @override
  String summaryPdfConditionFromTo(String condition, String start, String end) {
    return '$condition: $start to $end';
  }

  @override
  String get summaryPdfMedicinesHeading => 'Medicines';

  @override
  String get summaryPdfMedicinesNote =>
      'As recorded in the app today. The list has no dates, so it may not match the whole span.';

  @override
  String get summaryPdfNoMedicines => 'None recorded.';

  @override
  String summaryPdfFooter(String from, String to) {
    return 'Selene cycle summary, $from to $to';
  }

  @override
  String summaryPdfPage(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get settingsDeleteAll => 'Delete everything';

  @override
  String get settingsDeleteAllSubtitle =>
      'Remove all the logged days, settings and stored figures.';

  @override
  String get settingsDeleteConfirmTitle => 'Delete everything?';

  @override
  String settingsDeleteConfirmBody(int count, String word) {
    return 'This removes all $count logged days from this device and cannot be undone. There is no copy anywhere else. Type $word to confirm.';
  }

  @override
  String get settingsDeleteConfirmWord => 'DELETE';

  @override
  String settingsDeleteConfirmHint(String word) {
    return 'Type $word';
  }

  @override
  String get settingsDeleteDone => 'Everything has been deleted.';

  @override
  String get settingsRemindersSection => 'Reminders';

  @override
  String get settingsReminderEnabled => 'Remind me before a period is due';

  @override
  String get settingsReminderLeadDays => 'How many days ahead';

  @override
  String settingsReminderDaysValue(int count) {
    return '$count days before';
  }

  @override
  String get settingsReminderSubtitle =>
      'A notification in the morning, the number of days ahead you choose.';

  @override
  String get settingsLateCheckIn => 'Check in if a period is late';

  @override
  String settingsLateCheckInSubtitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          'One notification, $days days after the expected range ends with no period logged.',
      one: 'One notification, a day after the expected range ends with no period logged.',
    );
    return '$_temp0';
  }

  @override
  String get settingsMedicineReminders => 'Medicine reminders';

  @override
  String get settingsMedicineRemindersSubtitle =>
      'Set on each medicine, under Conditions and medication.';

  @override
  String get insightsSuppressedPregnancyTitle =>
      'No prediction while you have a pregnancy recorded';

  @override
  String get insightsSuppressedPregnancyBody =>
      'Your cycles are below, and nothing has been deleted. Add an end date to the pregnancy on the conditions screen and predictions start again.';

  @override
  String calendarPhaseDay(int day) {
    return 'Day $day of your cycle';
  }

  @override
  String get calendarPhasePeriod => 'Period';

  @override
  String get calendarPhaseFollicular => 'Follicular';

  @override
  String get calendarPhaseLuteal => 'Luteal';

  @override
  String get calendarPhasePeriodExplained =>
      'The days you have logged bleeding for. This one comes from what you recorded; the other two are estimated.';

  @override
  String get calendarPhaseFollicularExplained =>
      'The days between the end of your period and ovulation. Cycle length varies most here, which makes it the part this app predicts least well.';

  @override
  String get calendarPhaseLutealExplained =>
      'The days between ovulation and the start of your next period. Its length varies less than the rest of the cycle.';

  @override
  String get calendarPhaseUnknown =>
      'Not enough logged to say which phase this is.';

  @override
  String get calendarOvulationTitle => 'Estimated ovulation';

  @override
  String calendarOvulationRange(String start, String end) {
    return 'Around $start to $end';
  }

  @override
  String get calendarOvulationCaveat =>
      'An estimate from your cycle dates alone. This app cannot observe ovulation, and this must not be used to plan or avoid pregnancy.';

  @override
  String get lockTitle => 'Locked';

  @override
  String get lockBody => 'Unlock to see your diary.';

  @override
  String get lockAction => 'Unlock';

  @override
  String get lockPromptReason => 'Unlock to see your diary';

  @override
  String get settingsSecuritySection => 'Security';

  @override
  String get settingsAppLock => 'Require unlock';

  @override
  String get settingsAppLockSubtitle =>
      'Ask for your fingerprint, face, PIN or pattern before showing the app. It locks again after a minute in the background.';

  @override
  String get settingsAppLockNotEncrypted =>
      'This only hides the screen. Your data is encrypted on the phone whether the lock is on or off.';

  @override
  String get settingsAppLockUnavailable =>
      'Your device has no PIN, pattern, password or fingerprint set up, so there is nothing to ask for. Set a screen lock in your device settings, then come back.';

  @override
  String get settingsAppLockNotSupported => 'This device cannot lock the app.';

  @override
  String get reExportTitle => 'Make a fresh backup';

  @override
  String get reExportBody =>
      'This update changed the backup format. Files you saved before now can no longer be restored, so it is worth exporting again. Your data in the app is untouched.';

  @override
  String get reExportAction => 'Export now';

  @override
  String get reExportDismiss => 'Dismiss';

  @override
  String get lookupTitle => 'Look something up';

  @override
  String get lookupSubtitle =>
      'Reference notes stored on this device. Nothing you type here is sent anywhere.';

  @override
  String get lookupSearchHint => 'Search';

  @override
  String get lookupNoResults => 'Nothing here matches that.';

  @override
  String get lookupMedicinesHeading => 'Medicines';

  @override
  String lookupMedicinesSource(String date) {
    return 'From US drug labelling published by openFDA, as it stood on $date.';
  }

  @override
  String get lookupMedicinesUsOnly =>
      'This is United States labelling. Strengths, brand names and warnings can differ where you are, so check the packet in front of you.';

  @override
  String get lookupMedicinesUnavailable =>
      'The medicines reference is not built into this version.';

  @override
  String get lookupMedicinesLoading => 'Opening the medicines reference';

  @override
  String get lookupMedicinesFailed =>
      'The medicines reference could not be opened.';

  @override
  String lookupMedicinesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Type the name of a medicine, a brand or an ingredient to search $countString medicines.';
  }

  @override
  String lookupMedicinesShowing(int shown, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Showing the closest $shown of $totalString. Type more of the name to narrow it down.';
  }

  @override
  String get lookupMedicinesShowMore => 'Show more';

  @override
  String get lookupBrowseHeading => 'Or browse them from A to Z';

  @override
  String lookupBrowseLetter(String letter) {
    return 'Medicines starting with $letter';
  }

  @override
  String get lookupBrowseOther =>
      'Medicines starting with a number or a symbol';

  @override
  String lookupBrowseTitle(String letter) {
    return 'Medicines: $letter';
  }

  @override
  String lookupBrowseShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicines by this name',
      one: '1 medicine by this name',
    );
    return '$_temp0';
  }

  @override
  String get lookupBrowseSharedIntro =>
      'These go by the same name. They differ in what is in them, how they are taken, or whether they need a prescription.';

  @override
  String get lookupMedicinePrescription => 'Prescription';

  @override
  String get lookupMedicineOverTheCounter => 'Over the counter';

  @override
  String lookupMedicineOtherNames(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other names',
      one: '1 other name',
    );
    return '$names and $_temp0';
  }

  @override
  String lookupMedicineLabel(String manufacturer, String date) {
    return 'From the label filed by $manufacturer, dated $date.';
  }

  @override
  String get lookupMedicineOneLabel =>
      'Each maker files its own label for a medicine. One is shown here, chosen by a fixed rule, and the label on your packet may differ.';

  @override
  String get lookupGuideTitle => 'Medication Guide';

  @override
  String get lookupGuideNote =>
      'The leaflet the FDA approves for patients, its safety sections only. How to take the medicine is left out, because a dose on a US leaflet may not be the right one for the packet you have, and so are how to store it and what is in it.';

  @override
  String get lookupMedicineLoading => 'Opening this medicine\'s label';

  @override
  String get lookupMedicineFailed =>
      'This medicine\'s label could not be opened.';

  @override
  String get lookupSectionPurpose => 'What it is for';

  @override
  String get lookupSectionWarnings => 'Warnings';

  @override
  String get lookupSectionDoNotUse => 'Do not use';

  @override
  String get lookupSectionAskDoctor => 'Ask a doctor';

  @override
  String get lookupSectionStopUse => 'Stop use and ask a doctor';

  @override
  String get lookupSectionPregnancy => 'If pregnant or breastfeeding';

  @override
  String get lookupSectionBoxedWarning => 'Boxed warning';

  @override
  String get lookupSectionUses => 'Uses';

  @override
  String get lookupSectionContraindications => 'Contraindications';

  @override
  String get lookupSectionWarningsAndPrecautions => 'Warnings and precautions';

  @override
  String get lookupSectionPrecautions => 'Precautions';

  @override
  String get lookupSectionInteractions => 'Drug interactions';

  @override
  String get lookupSectionSpecificPopulations => 'Use in specific populations';

  @override
  String get lookupSectionPregnancyLabel => 'Pregnancy';

  @override
  String get lookupSectionNursingMothers => 'Nursing mothers';

  @override
  String get lookupSectionAskDoctorOrPharmacist => 'Ask a doctor or pharmacist';

  @override
  String get lookupSectionWhenUsing => 'When using this product';

  @override
  String get lookupSearchOnlineTitle => 'Not here?';

  @override
  String get lookupSearchOnlineBody =>
      'This app has no internet access, so it cannot look anything up for you. It can open your browser instead.';

  @override
  String get lookupSearchOnlineAction => 'Open a browser';

  @override
  String get lookupLeavingTitle => 'Leaving the app';

  @override
  String get lookupLeavingBody =>
      'The request comes from your browser rather than from this app. The search leaves your device, and your browser normally keeps it in its history and may sync it to other devices you are signed in on.';

  @override
  String lookupLeavingWithTermBody(String term) {
    return 'The words \"$term\" will be put into the search box, and will appear in your browser history.';
  }

  @override
  String get lookupLeavingContinue => 'Open browser';

  @override
  String get lookupLeavingFailed => 'No browser could be opened.';

  @override
  String get checkerTitle => 'Check medicines together';

  @override
  String get checkerEntrySubtitle =>
      'What the US labels of medicines, and NCCIH\'s fact sheets on herbs, say about each other.';

  @override
  String get checkerIntro =>
      'Add two or more medicines, or a herbal supplement and a medicine. For each pair, this shows whether they share an ingredient, an FDA drug class or a group such as “NSAIDs”, and quotes any place where one label names the other or a group it is in. A herb is compared by NCCIH\'s fact sheet on it. It reads the labels and the fact sheets and nothing else, so it cannot tell you that a combination is safe.';

  @override
  String get checkerAdd => 'Add a medicine';

  @override
  String checkerRemove(String name) {
    return 'Remove $name';
  }

  @override
  String get checkerNeedTwo => 'Add at least two medicines to compare them.';

  @override
  String checkerFull(int count) {
    return 'Up to $count medicines and herbs can be compared at once.';
  }

  @override
  String checkerAlreadyAdded(String name) {
    return '$name is already on the list.';
  }

  @override
  String get checkerLoading => 'Reading the labels';

  @override
  String get checkerFailed => 'The labels could not be read.';

  @override
  String checkerPairTitle(String first, String second) {
    return '$first and $second';
  }

  @override
  String checkerSharedSubstance(String names) {
    return 'Both contain $names.';
  }

  @override
  String checkerSharedClass(int count, String classes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Both are in the FDA drug classes $classes.',
      one: 'Both are in the FDA drug class $classes.',
    );
    return '$_temp0';
  }

  @override
  String checkerMentionsName(String medicine, String words, String section) {
    return 'The $medicine label mentions “$words”. From $section:';
  }

  @override
  String checkerMentionsClass(
    String medicine,
    String words,
    String other,
    String section,
  ) {
    return 'The $medicine label mentions “$words”, an FDA drug class that includes $other. From $section:';
  }

  @override
  String checkerMentionsNameShort(String medicine, String words) {
    return 'The $medicine label mentions “$words”.';
  }

  @override
  String checkerMentionsClassShort(
    String medicine,
    String words,
    String other,
  ) {
    return 'The $medicine label mentions “$words”, an FDA drug class that includes $other.';
  }

  @override
  String checkerMentionsGroup(
    String medicine,
    String words,
    String other,
    String section,
  ) {
    return 'The $medicine label mentions “$words”, a group that includes $other. From $section:';
  }

  @override
  String checkerMentionsGroupShort(
    String medicine,
    String words,
    String other,
  ) {
    return 'The $medicine label mentions “$words”, a group that includes $other.';
  }

  @override
  String checkerMentionsKindName(String medicine, String words, String kind) {
    return 'The $medicine label mentions “$words”, which $kind contain.';
  }

  @override
  String checkerMentionsKindNameFrom(
    String medicine,
    String words,
    String kind,
    String section,
  ) {
    return 'The $medicine label mentions “$words”, which $kind contain. From $section:';
  }

  @override
  String checkerSharedGroup(String groups) {
    return 'Both are $groups.';
  }

  @override
  String checkerGroupSources(String group, String sources) {
    return 'Which medicines are $group: $sources.';
  }

  @override
  String get checkerNothingFoundPair =>
      'No labels connect these two medications, but you are advised to verify the results.';

  @override
  String get checkerNothingFoundNote =>
      'That does not mean they are safe together. Labels leave interactions out, and often name medicines by a group this check does not know, such as “anticoagulants” or “strong CYP3A4 inducers”.';

  @override
  String get checkerSearchOnline => 'Look this pair up online';

  @override
  String checkerSearchTerm(String first, String second) {
    return '$first and $second interaction';
  }

  @override
  String get checkerAskPharmacist =>
      'Only a pharmacist or doctor who knows your situation can say whether these medicines are right for you together. Show them this list, or the packets.';

  @override
  String get checkerPickerPrompt =>
      'Type the name of a medicine, a brand or an ingredient.';

  @override
  String get checkerAddSupplement => 'Add a herbal supplement';

  @override
  String get checkerSupplementKind => 'Herbal supplement · NCCIH fact sheet';

  @override
  String get checkerNeedMedicine =>
      'Add a medicine to compare with. Herbs are compared with medicines, not with each other.';

  @override
  String get checkerHerbsNotCompared =>
      'Herbs are compared with the medicines on the list, not with each other.';

  @override
  String checkerSupplementIngredient(
    String medicine,
    String herb,
    String ingredients,
  ) {
    return 'The $medicine label lists $herb among its active ingredients, as “$ingredients”.';
  }

  @override
  String checkerSheetMentionsName(String herb, String words, String section) {
    return 'NCCIH\'s fact sheet on $herb mentions “$words”. From “$section”:';
  }

  @override
  String checkerSheetMentionsClass(
    String herb,
    String words,
    String other,
    String section,
  ) {
    return 'NCCIH\'s fact sheet on $herb mentions “$words”, an FDA drug class that includes $other. From “$section”:';
  }

  @override
  String checkerSheetMentionsGroup(
    String herb,
    String words,
    String other,
    String section,
  ) {
    return 'NCCIH\'s fact sheet on $herb mentions “$words”, a group that includes $other. From “$section”:';
  }

  @override
  String get checkerNothingFoundSupplementPair =>
      'Neither the label nor NCCIH\'s fact sheet connects these two, but you are advised to verify the results.';

  @override
  String get checkerNothingFoundSheetNote =>
      'That does not mean they are safe together. NCCIH\'s fact sheets name only some of the medicines a herb interacts with, and often by a kind, such as “some antidepressants”.';

  @override
  String get lookupSupplementsHeading => 'Herbal supplements';

  @override
  String get lookupSupplementsEntry => 'Herbal supplements A to Z';

  @override
  String lookupSupplementsEntrySubtitle(int count) {
    return 'NCCIH\'s fact sheets on $count herbs, such as St. John’s wort, from the US National Institutes of Health.';
  }

  @override
  String supplementsIntro(String date) {
    return 'Fact sheets from the National Center for Complementary and Integrative Health (NCCIH), part of the US National Institutes of Health, as they stood on $date. They are in the public domain, and are shown as NCCIH wrote them.';
  }

  @override
  String get supplementsLoading => 'Opening the herbal supplements reference';

  @override
  String get supplementsFailed =>
      'The herbal supplements reference could not be opened.';

  @override
  String supplementsFoundBy(String name) {
    return 'Also called $name';
  }

  @override
  String supplementsCommonNames(String names) {
    return 'Common names: $names';
  }

  @override
  String supplementsLatinNames(String names) {
    return 'Latin names: $names';
  }

  @override
  String supplementsSource(String date) {
    return 'From NCCIH\'s fact sheet, last updated $date. It is in the public domain.';
  }

  @override
  String supplementsAddress(String url) {
    return 'NCCIH publishes it at $url.';
  }

  @override
  String get supplementsPhoto =>
      'NCCIH\'s photograph of the plant is not in the public domain, so it is left out.';

  @override
  String get supplementsCompare => 'Compare with medicines';

  @override
  String get lookupMedicineCheck => 'Check with other medicines';

  @override
  String get settingsLookup => 'Look something up';

  @override
  String get settingsLookupSubtitle =>
      'Medicines from US drug labelling, stored on this device.';

  @override
  String get nutritionTitle => 'Supplements';

  @override
  String get nutritionIntro =>
      'Reference notes on the nutrients that come up around menstrual cycles. This is background reading, not advice about your body, and nothing here is based on what you have logged.';

  @override
  String get nutritionIronTitle => 'Iron';

  @override
  String get nutritionIronBody =>
      'Iron is part of haemoglobin, the protein that carries oxygen around the blood. Menstrual bleeding is one of the ways the body loses iron, and heavier bleeding means more of it. Heavy menstrual bleeding is a recognised cause of iron deficiency anaemia, whose commonly listed symptoms include tiredness and lack of energy.';

  @override
  String get nutritionIronDiagnosisNote =>
      'A blood test is what establishes iron deficiency. Symptoms alone cannot, and nothing in this app can.';

  @override
  String get nutritionIronSourcesBody =>
      'Dietary iron comes in two forms: haem iron from meat and fish, and non-haem iron from plants and fortified foods. They are absorbed differently.';

  @override
  String get nutritionVitaminCTitle => 'Vitamin C';

  @override
  String get nutritionVitaminCBody =>
      'Vitamin C eaten in the same meal increases how much non-haem iron the body absorbs.';

  @override
  String get nutritionIronCautionBody =>
      'Iron supplements taken without a confirmed deficiency can do harm, because excess iron accumulates rather than being cleared.';

  @override
  String get nutritionMagnesiumTitle => 'Magnesium';

  @override
  String get nutritionMagnesiumBody =>
      'Magnesium is involved in muscle and nerve function, among many other processes. It is found in green leafy vegetables, legumes, nuts, seeds and wholegrains.';

  @override
  String get nutritionMagnesiumEvidenceBody =>
      'Magnesium is widely taken for cramps and premenstrual symptoms. Oral forms differ in how well they are absorbed, with glycinate and citrate better absorbed than oxide.';

  @override
  String get nutritionMagnesiumCreamBody =>
      'Creams, oils and balms are sold for the same purpose.';

  @override
  String get nutritionZincTitle => 'Zinc';

  @override
  String get nutritionZincBody =>
      'Zinc is an essential mineral involved in immune function and wound healing. It is often sold together with magnesium, which matters here because at high doses over time zinc can interfere with how the body absorbs copper.';

  @override
  String get nutritionHintTitle => 'Something worth mentioning';

  @override
  String get nutritionHintBody =>
      'On several days recently you logged heavy flow and fatigue together. That pattern is worth raising with a doctor or nurse, who can look into it properly.';

  @override
  String get settingsNutrition => 'Supplements';

  @override
  String get settingsNutritionSubtitle =>
      'Reference notes on the nutrients that come up around menstrual cycles.';

  @override
  String get weightTitle => 'Body composition and cycle hormones';

  @override
  String get weightIntro =>
      'Reference notes on how body composition and several hormones interact with the menstrual cycle. This is background reading, not advice, and it describes mechanisms rather than any particular body. Nothing on this page is drawn from anything logged in this app.';

  @override
  String get weightOestrogenTitle => 'Where oestrogen is made';

  @override
  String get weightOestrogenBody =>
      'Adipose tissue, or body fat, makes the enzyme aromatase, which converts androgens into oestrogens. That reaction happens in the tissue itself, so the ovaries are not the only place oestrogen comes from.';

  @override
  String get weightOestrogenBalanceBody =>
      'The quantity of adipose tissue is therefore one of the inputs to how much oestrogen is circulating, and it runs in both directions: more of it adds to the total, and very little of it removes a source the ovaries do not make up for. It is one input among several.';

  @override
  String get weightEnergyTitle => 'Energy availability and the hypothalamus';

  @override
  String get weightEnergyBody =>
      'The brain drives the ovaries through a steady rhythm of hormone signals. When the body is running on too little energy that rhythm is suppressed: the signals fall away, ovulation stops, and periods stop with it. The name for that state is functional hypothalamic amenorrhoea.';

  @override
  String get weightEnergyNotAScaleBody =>
      'Energy availability is the energy left over from food once exercise has taken its share, measured against what the body needs to run on. It is a balance between what goes in and what is spent, and a scale reads neither. It happens at entirely unremarkable body weights, and heavy training, illness or sustained stress can bring it on while weight holds steady.';

  @override
  String get weightInsulinTitle => 'Insulin, SHBG and free androgen';

  @override
  String get weightInsulinBody =>
      'Sex hormone binding globulin, or SHBG, is a protein the liver puts into the blood, where it binds testosterone. Bound testosterone is held out of circulation, so only the free fraction reaches tissue. Insulin resistance lowers SHBG, and as SHBG falls the free fraction rises, even when the total amount of testosterone has not changed.';

  @override
  String get weightPcosTitle => 'PMOS';

  @override
  String get weightPcosBody =>
      'Polyendocrine metabolic ovarian syndrome, formerly polycystic ovary syndrome, is androgen excess together with irregular or absent ovulation. Insulin resistance is common alongside it, and the mechanism above is part of how the androgen excess is sustained.';

  @override
  String get weightPcosSpectrumBody =>
      'PMOS occurs across the whole weight spectrum, including in people who are thin. The widespread impression that it belongs at one end is wrong, and it is one reason the condition goes unrecognised.';

  @override
  String get weightThyroidTitle => 'Thyroid function';

  @override
  String get weightThyroidBody =>
      'Thyroid disease affects the menstrual cycle too, in both directions. An underactive thyroid is associated with heavier and more frequent bleeding; an overactive one with lighter, less frequent bleeding, or with none. Thyroid function is established by a blood test rather than by the shape of a cycle.';

  @override
  String get weightChangeTitle => 'When a cycle changes';

  @override
  String get weightChangeBody =>
      'A change in cycle length, in the amount of bleeding, or in whether periods arrive at all has many possible causes, and the mechanisms on this page are only some of them. Cycle dates cannot separate one cause from another, and nothing in this app can diagnose anything. A doctor or nurse is who can work out which one it is.';

  @override
  String get weightEntryTitle => 'Body composition and cycle hormones';

  @override
  String get weightEntrySubtitle =>
      'How body fat, energy availability, insulin and thyroid function interact with the cycle.';

  @override
  String get movementTitle => 'Pain and movement across the cycle';

  @override
  String get movementIntro =>
      'Reference notes on period pain, on what movement does about it, and on how well the evidence supports the popular advice. This is background reading, not advice, and it describes what is known about bodies in general. It draws on nothing you have logged.';

  @override
  String get movementPainTitle => 'What period pain is';

  @override
  String get movementPainBody =>
      'Painful menstruation with no underlying disorder behind it is called primary dysmenorrhoea. The pain is typically cramping, felt low in the abdomen, strongest around the start of bleeding and easing over the following days. Prostaglandins released from the lining of the uterus drive the contractions that produce it. Where there is an underlying cause, such as endometriosis, adenomyosis or uterine fibroids, the term is secondary dysmenorrhoea.';

  @override
  String get movementNotAvoidedTitle =>
      'A period is not a reason to stop moving';

  @override
  String get movementNotAvoidedBody =>
      'Menstruation is not named anywhere in the sources behind this page as a reason to stop, and general physical activity guidance makes no exception for the days of a period.';

  @override
  String get movementHowItFeelsTitle => 'What changes is how it feels';

  @override
  String get movementHowItFeelsBody =>
      'What varies across a cycle is how moving feels. Cramping pain around the start of bleeding, tiredness and low energy in the days before and during it, and how hard a given effort seems on the day are all part of that. The variation is wide between people, and wide between one cycle and the next in the same person, which is why none of it turns into a rule.';

  @override
  String get movementRestTitle => 'Doing less is allowed';

  @override
  String get movementRestBody =>
      'If you want to do less on a given day, or nothing at all, that is a reasonable choice. This page gives you permission rather than instructions: it holds you to no target, so there is nothing here to fall short of.';

  @override
  String get movementStopSignalsTitle => 'Signals to stop';

  @override
  String get movementStopSignalsBody =>
      'Some things are reasons to stop. Feeling faint or light-headed during exertion, breathlessness out of proportion to the effort, and chest pain are among them, and each is worth getting looked at. None of this is particular to menstruation. It applies whenever it happens.';

  @override
  String get movementAnaemiaBody =>
      'Exertion can feel harder around heavy periods, and there is a recognised reason for it. Heavy menstrual bleeding is a known cause of iron deficiency anaemia, whose commonly listed symptoms include tiredness, lack of energy and shortness of breath. A blood test is what confirms iron deficiency, rather than how a day felt, and it is worth taking to a doctor or nurse.';

  @override
  String get movementPhaseClaimsTitle => 'Planning exercise around cycle phase';

  @override
  String get movementPhaseClaimsBody =>
      'Schemes that assign different kinds of exercise to different parts of the cycle are widely promoted. The evidence underneath them is weak. Systematic review of cycle phase and exercise performance describes that research as low quality and inconsistent: the average effects are trivial, and the differences between individuals are larger than the effect being looked for. No clinical guidance in the sources behind this page recommends planning exercise around cycle phase, and none says the chance of injury rises or falls with it.';

  @override
  String get movementContraceptionBody =>
      'Hormonal contraception is another reason these schemes do not carry over. The combined pill works by stopping ovulation, so the rise and fall of oestrogen and progesterone that a phase-based plan assumes is not happening at all. A plan built on cycle phases has nothing underneath it when those phases are not occurring.';

  @override
  String get movementSeeSomeoneTitle => 'Pain worth taking to someone';

  @override
  String get movementSeeSomeoneBody =>
      'Period pain that is severe, that is getting worse, that the usual measures do not ease, or that gets in the way of ordinary days is a reason to see a doctor or nurse. So is pain that began later in life, changed in character, or arrives alongside other symptoms. The causes named above are found by assessment rather than by tracking dates. No threshold is offered here, and no scale for you to score yourself against.';

  @override
  String get movementEntryTitle => 'Pain and movement across the cycle';

  @override
  String get movementEntrySubtitle =>
      'What exercise does about period pain, how weak the evidence for planning it by cycle phase is, and what is a reason to stop.';

  @override
  String get conditionsTitle => 'Conditions and medication';

  @override
  String get conditionsSubtitle =>
      'Things that can change your cycle. Recorded so you can read your own history with them in mind. They are not used to work out your predictions.';

  @override
  String get conditionsEmpty => 'Nothing recorded.';

  @override
  String get conditionsAdd => 'Add';

  @override
  String get conditionsAddTitle => 'Add a condition';

  @override
  String conditionsStarted(String date) {
    return 'Started $date';
  }

  @override
  String conditionsSpan(String start, String end) {
    return '$start to $end';
  }

  @override
  String get conditionsOngoing => 'Ongoing';

  @override
  String get conditionsEnd => 'Mark as ended';

  @override
  String get conditionsReopen => 'Still ongoing';

  @override
  String get conditionsRemove => 'Delete';

  @override
  String get conditionsStartDate => 'Start date';

  @override
  String get conditionsEndDate => 'End date';

  @override
  String conditionsOverlap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cycles logged while this was recorded',
      one: '1 cycle logged while this was recorded',
    );
    return '$_temp0';
  }

  @override
  String get conditionsMedicinesHeading => 'Medicines';

  @override
  String get conditionsMedicinesIntro =>
      'Medicines you take, picked from the app\'s list of US medicines and kept on this device only. Each is compared with the others using their labels, and with any hormonal contraception recorded above.';

  @override
  String get conditionsMedicinesEmpty => 'No medicines recorded.';

  @override
  String get conditionsMedicinesUnavailable =>
      'The medicines list is not built into this version, so medicines cannot be recorded.';

  @override
  String get conditionsMedicineGone =>
      'No longer in this app\'s list of medicines, so it is not compared.';

  @override
  String get conditionsMedicineReminderAdd => 'Add a reminder';

  @override
  String get conditionsMedicineReminderHelp => 'Remind me every day at';

  @override
  String conditionsMedicineReminderChange(String time) {
    return 'Change the $time reminder';
  }

  @override
  String conditionsMedicineReminderRemove(String time) {
    return 'Remove the $time reminder';
  }

  @override
  String conditionsMedicineReminderSet(String time) {
    return 'A reminder every day at $time.';
  }

  @override
  String conditionsMedicineReminderSetLate(String time) {
    return 'A reminder every day at $time, which may arrive a little after it.';
  }

  @override
  String get conditionsMedicineReminderBlocked =>
      'Notifications are off for this app, so the reminder cannot arrive. They can be turned on in the phone\'s settings.';

  @override
  String get conditionsConflictsHeading => 'Possible conflicts';

  @override
  String get conditionsConflictsIntro =>
      'Their labels connect these medicines. That is not a finding about you: a pharmacist can tell you whether it matters.';

  @override
  String get conditionsConflictLookUp => 'Look it up online';

  @override
  String get conditionsConflictLabels => 'What the labels say';

  @override
  String get conditionsConflictLabel => 'What the label says';

  @override
  String conditionsConflictKind(String kind) {
    return 'Compared as what every one of the $kind in the US list has in common, since the record does not say which.';
  }

  @override
  String get conditionKindCombined => 'combined pills';

  @override
  String get conditionKindProgestogen => 'progestogen-only pills';

  @override
  String get conditionKindIud => 'hormonal IUDs';

  @override
  String get conditionKindImplant => 'contraceptive implants';

  @override
  String get conditionHormonalContraceptionCombined => 'Combined pill';

  @override
  String get conditionHormonalContraceptionProgestogen =>
      'Progestogen-only pill';

  @override
  String get conditionHormonalIud => 'Hormonal IUD';

  @override
  String get conditionContraceptiveImplant => 'Implant';

  @override
  String get conditionCopperIud => 'Copper IUD';

  @override
  String get conditionPregnancy => 'Pregnancy';

  @override
  String get conditionPostpartum => 'Postpartum';

  @override
  String get conditionBreastfeeding => 'Breastfeeding';

  @override
  String get conditionPcos => 'PMOS';

  @override
  String get conditionEndometriosis => 'Endometriosis';

  @override
  String get conditionThyroidDisorder => 'Thyroid disorder';

  @override
  String get conditionPerimenopause => 'Perimenopause';

  @override
  String get conditionUterineFibroids => 'Uterine fibroids';

  @override
  String get conditionOther => 'Other';

  @override
  String get settingsConditions => 'Conditions and medication';

  @override
  String get settingsConditionsSubtitle =>
      'Record long-term things that can change your cycle, and the medicines you take.';

  @override
  String get learnTitle => 'Learn';

  @override
  String get learnIntro =>
      'Notes that are intended for your perusal and assistance.';

  @override
  String get learnReferenceSection => 'Reference';

  @override
  String get learnYourRecordSection => 'Your record';

  @override
  String get learnHiddenPagesShown =>
      'Supplements, Pain and movement, and Body composition are now listed in Learn.';

  @override
  String get learnHiddenPagesHidden =>
      'Supplements, Pain and movement, and Body composition are hidden again.';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle => 'Colour scheme and light or dark.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceSchemeSection => 'Colour scheme';

  @override
  String get appearanceSchemeNote =>
      'Every scheme here was measured for contrast before it was offered. Pick the one you like.';

  @override
  String get appearanceThemeSection => 'Theme';

  @override
  String get appearanceThemeSystem => 'System';

  @override
  String get appearanceThemeLight => 'Light';

  @override
  String get appearanceThemeDark => 'Dark';

  @override
  String get appearanceThemeLockedByScheme =>
      'Night is a dark scheme, so there is nothing to switch here. Pick another scheme to get the choice back.';

  @override
  String appearanceSchemeSelected(String scheme) {
    return '$scheme, selected';
  }

  @override
  String get appearanceSchemeRose => 'Rose & Plum';

  @override
  String get appearanceSchemeRoseSubtitle => 'Warm, soft';

  @override
  String get appearanceSchemeSage => 'Sage & Apricot';

  @override
  String get appearanceSchemeSageSubtitle => 'Calm, botanical';

  @override
  String get appearanceSchemeLilac => 'Lilac & Sage';

  @override
  String get appearanceSchemeLilacSubtitle => 'Cool, quiet';

  @override
  String get appearanceSchemePeriwinkle => 'Periwinkle & Clay';

  @override
  String get appearanceSchemePeriwinkleSubtitle => 'Soft blue, terracotta';

  @override
  String get appearanceSchemeInk => 'Ink & Ochre';

  @override
  String get appearanceSchemeInkSubtitle => 'Near-monochrome, discreet';

  @override
  String get appearanceSchemeNight => 'Night';

  @override
  String get appearanceSchemeNightSubtitle => 'Dark from the start';

  @override
  String get settingsDisplaySection => 'Display';

  @override
  String get settingsFlowSimplified => 'Simple flow';

  @override
  String get settingsFlowSimplifiedSubtitle =>
      'Record bleeding as yes or no rather than an intensity. Anything already recorded is kept, and comes back if you turn this off.';

  @override
  String get settingsTemperatureFahrenheit => 'Show temperatures in °F';

  @override
  String get settingsTemperatureFahrenheitSubtitle =>
      'Temperatures are kept in °C and shown in whichever you choose, so switching changes nothing recorded.';

  @override
  String get settingsCyclePhases => 'Name the cycle phase';

  @override
  String get settingsCyclePhasesSubtitle =>
      'Show Period, Follicular or Luteal on the calendar, alongside the day of your cycle.';

  @override
  String get settingsOvulationWindow => 'Estimated ovulation';

  @override
  String get settingsOvulationWindowSubtitle =>
      'Show an estimated ovulation range. Worked out from your cycle dates alone, and not accurate enough to plan or avoid pregnancy with.';

  @override
  String get settingsLearnTab => 'Show the Learn tab';

  @override
  String get settingsLearnTabSubtitle =>
      'Off by default. The reference pages, and conditions and medication, appear only when this is on.';

  @override
  String get settingsReduceAnimations => 'Reduce animations';

  @override
  String get settingsReduceAnimationsSubtitle =>
      'Off by default. When on, things change at once instead of sliding or fading. Selene decides this for itself and does not follow your phone\'s own animation setting.';

  @override
  String get settingsPrivacySection => 'Privacy';

  @override
  String get settingsPrivacyTitle => 'What this app does with your data';

  @override
  String get settingsLogViewer => 'Activity log';

  @override
  String get settingsLogViewerSubtitle =>
      'Everything this app records about itself.';

  @override
  String get settingsLogViewerEmpty => 'Nothing recorded yet.';

  @override
  String get settingsLogViewerClear => 'Clear the log';

  @override
  String get settingsLogViewerCleared => 'Log cleared.';

  @override
  String get settingsAboutSection => 'About';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String settingsModelVersion(String version) {
    return 'Prediction model $version';
  }

  @override
  String get reportTitle => 'Report a problem';

  @override
  String get reportSubtitle =>
      'Write a report and send it from your email app.';

  @override
  String get reportProblemLabel => 'What went wrong?';

  @override
  String get reportProblemMissing => 'Describe what went wrong.';

  @override
  String get reportContextLabel => 'What were you doing, and on which phone?';

  @override
  String get reportContextHelper => 'Optional';

  @override
  String get reportWarning =>
      'Do not include anything you have recorded in the app.';

  @override
  String get reportReview => 'Review report';

  @override
  String get reportReviewTitle => 'Review report';

  @override
  String get reportReviewIntro =>
      'This is the complete report. Nothing is sent until you press Send in your email app.';

  @override
  String get reportToLabel => 'To';

  @override
  String get reportSubjectLabel => 'Subject';

  @override
  String get reportMessageLabel => 'Message';

  @override
  String get reportAddressNote =>
      'The project will see the email address you send from. To keep it private, send from an alias address.';

  @override
  String get reportOpenEmail => 'Open email app';

  @override
  String get reportCopy => 'Copy report';

  @override
  String get reportCopied => 'Report copied.';

  @override
  String get reportEmailFailed =>
      'No email app could be opened. Copy the report and send it another way.';

  @override
  String get reportSubject => 'Selene problem report';

  @override
  String get reportBodyProblem => 'What went wrong:';

  @override
  String get reportBodyContext => 'Context:';

  @override
  String reportBodyApp(String version) {
    return 'Selene $version';
  }

  @override
  String reportBodyAndroid(String version) {
    return 'Android $version';
  }

  @override
  String get privacyHeading => 'What this app does with your data';

  @override
  String get privacyOnDeviceTitle => 'Personal information we collect';

  @override
  String get privacyOnDeviceBody =>
      'The app does not collect personal information. It has no internet permission, no account, no analytics, no advertising and no crash reporting. The information you record is stored on your phone, under your control, and is not transmitted to us or to any third party. Each release is checked automatically and cannot be built if it requests the internet permission. We receive personal information only if you email us, for example with a problem report: your email address and the contents of your message.';

  @override
  String get privacySharingTitle => 'How we share your personal information';

  @override
  String get privacySharingBody =>
      'We do not sell or share personal information. Information leaves your phone only at your request, in one of three ways. You may export a backup, or a summary for a doctor, to a location you select. You may request a web search from certain screens: the app displays the exact search terms and asks for your confirmation before it opens your browser. The search is performed by your browser, is subject to the privacy policies of your browser and of the search provider, and may be retained in your browser history. You may also send a problem report: the app displays the complete report before it opens your email app, and adds only the versions of the app and of Android to what you write. The report is processed by your email provider and by ours, which is Google.';

  @override
  String get privacyEncryptedTitle => 'Security';

  @override
  String get privacyEncryptedBody =>
      'The information you record is stored in the app\'s private storage, in a database encrypted with a key held by Android\'s secure key store. The key does not leave the phone and is not in your exports, so a copy of the database file alone cannot be read. Scheduled reminders are an exception: until they are due, Android stores their wording, which may include predicted dates or the name of a medicine, outside the encrypted file. Encryption does not protect an unlocked phone. Any person using an unlocked phone can open the app and read your records unless the app lock is enabled. A person with full control of the phone, through root access or a forensic tool, may be able to use the key in the same way as the app.';

  @override
  String get privacyBackupTitle => 'Cloud backup and device transfer';

  @override
  String get privacyBackupBody =>
      'Android\'s cloud backup and device-to-device transfer are disabled for the app. Your records are not copied to a Google account or to a new phone. If the phone is lost, records that have not been exported cannot be recovered.';

  @override
  String get privacyDeletionTitle => 'Retention and deletion';

  @override
  String get privacyDeletionBody =>
      'Your records remain on your phone until you delete them. You may delete an individual day, condition or medicine at any time. The Delete everything option removes all records and reclaims the storage space, so that deleted entries do not remain readable in the file. Uninstalling the app deletes all information it stored on the phone. Exported files are not affected and remain where you saved them until you delete them. A problem report you email to us is used only to investigate the problem and to reply, and is deleted once the problem is resolved and within 12 months at the latest.';

  @override
  String get privacyLogsTitle => 'Activity log';

  @override
  String get privacyLogsBody =>
      'The app maintains a short log of its own operations, for example \"a prediction was computed\" together with a count of cycles. The log does not contain the information you record. It is held in memory on the phone and is cleared when the app stops. You may view and clear it in Settings.';

  @override
  String get privacyExportTitle => 'Exported files';

  @override
  String get privacyExportBody =>
      'An exported backup is a readable file unless you protect it with a passphrase at the time of export. A protected backup can be opened only with that passphrase, and a forgotten passphrase cannot be recovered. A summary for a doctor is a readable file and does not include intercourse. Once saved, an exported file is under your control and that of any service or person with whom you store or share it.';

  @override
  String get bootstrapRecoveredTitle => 'Your data could not be read';

  @override
  String get bootstrapRecoveredBody =>
      'The stored file was damaged, so this app started with an empty one. The damaged file is still on the device. If you have a backup, restoring it now is the best way forward.';

  @override
  String get bootstrapRecoveredAction => 'Restore from a backup';

  @override
  String get bootstrapNewerSchemaTitle => 'This app needs updating';

  @override
  String bootstrapNewerSchemaBody(int stored, int supported) {
    return 'The data on this device was written by a newer version of this app (storage version $stored; this version understands $supported). Nothing has been changed. Install the newer version to carry on.';
  }

  @override
  String get bootstrapKeyUnavailableTitle =>
      'Selene could not unlock your data';

  @override
  String get bootstrapKeyUnavailableBody =>
      'Your data is encrypted on this phone, and the key that unlocks it could not be read just now. Nothing has been opened or changed. Close Selene and open it again; if this keeps happening, restart the phone.';

  @override
  String get errorGeneric => 'Something went wrong.';

  @override
  String get errorWriteRefusedFuture => 'That day has not happened yet.';

  @override
  String get errorWriteRefusedExists =>
      'That day is already logged. Press and hold it in the calendar to change it.';
}
