// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get back => '뒤로';

  @override
  String get settings => '설정';

  @override
  String get allow => '허용';

  @override
  String get done => '완료';

  @override
  String get quickTimer => '빠른 타이머';

  @override
  String get tasksAndBreaks => '할 일과 휴식';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String durHours(int h) {
    return '$h시간';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '$m분 $s초';
  }

  @override
  String durMinutes(int m) {
    return '$m분';
  }

  @override
  String durSeconds(int s) {
    return '$s초';
  }

  @override
  String get unitHours => '시간';

  @override
  String get unitMinutes => '분';

  @override
  String get unitSeconds => '초';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n시간');
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n분');
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n초');
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '할 일 $count개',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => '모드';

  @override
  String get quickTimerSettingDescription => '할 일 목록 없이 간단하게 카운트다운합니다.';

  @override
  String get tasksSettingDescription => '할 일 목록과 연결된 집중 블록입니다.';

  @override
  String get appearance => '모양';

  @override
  String get theme => '테마';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get themeSystem => '시스템';

  @override
  String get sessionDefaults => '세션 기본값';

  @override
  String get focusTime => '집중 시간';

  @override
  String get breakAfter => '이후 휴식';

  @override
  String get countdownWarning => '종료 전 알림';

  @override
  String get soundAndNotifications => '사운드 및 알림';

  @override
  String get sounds => '사운드';

  @override
  String get soundsDescription => '집중이나 휴식이 끝나면 차임을 울립니다.';

  @override
  String get enableNotifications => '알림 켜기';

  @override
  String get notificationsDescription => '집중이나 휴식 시간이 끝나면 알려 드립니다.';

  @override
  String get notificationsBlocked => '알림이 차단되어 있습니다. 시스템 설정에서 켜 주세요.';

  @override
  String get about => '정보';

  @override
  String get sessionHistory => '세션 기록';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get aboutApp => '앱';

  @override
  String get version => '버전';

  @override
  String get builtWith => '개발 도구';

  @override
  String get preciseTiming => '정확한 시간';

  @override
  String get preciseTimingBody =>
      '알림이 몇 분 늦게 올 수 있습니다. 정확한 알람을 허용하면 타이머가 끝나는 즉시 알려 드립니다.';

  @override
  String get phaseFocus => '집중';

  @override
  String get phaseBreak => '휴식';

  @override
  String nextTask(String title) {
    return '다음: $title';
  }

  @override
  String get lastTask => '마지막 할 일입니다';

  @override
  String get timeForBreak => '휴식할 시간입니다';

  @override
  String get markDoneEarly => '일찍 완료로 표시';

  @override
  String get doneEarly => '일찍 완료';

  @override
  String taskProgress(int current, int total) {
    return '할 일 $current/$total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return '라운드 $current/$total, $task';
  }

  @override
  String get timeUp => '시간 종료';

  @override
  String timeRemaining(String time) {
    return '$time 남음';
  }

  @override
  String timeRemainingPaused(String time) {
    return '$time 남음, 일시정지됨';
  }

  @override
  String phaseTimer(String phase) {
    return '$phase 타이머';
  }

  @override
  String get paused => '일시정지됨';

  @override
  String get skip => '건너뛰기';

  @override
  String get pause => '일시정지';

  @override
  String get resume => '재개';

  @override
  String get stop => '중지';

  @override
  String get sessionComplete => '세션 완료!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds라운드 완료.\n수고하셨어요!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '할 일 $tasks개씩 $rounds라운드.\n수고하셨어요!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '할 일 $count개를 끝냈어요.',
    );
    return '$_temp0\n수고하셨어요!';
  }

  @override
  String timeFocused(String time) {
    return '$time 집중';
  }

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => '아직 세션이 없습니다';

  @override
  String get noSessionsBody => '완료한 세션이 여기에 표시됩니다.';

  @override
  String get reset => '초기화';

  @override
  String get addTask => '할 일 추가';

  @override
  String tasksDone(int done, int total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String get repeatList => '목록 반복';

  @override
  String startSession(String tasks, String duration) {
    return '시작 · $tasks · $duration';
  }

  @override
  String get noTasks => '아직 할 일이 없습니다';

  @override
  String get noTasksBody => '집중 시간과 휴식을 정해 할 일을 추가하고\n몰입을 시작하세요.';

  @override
  String get addFirstTask => '첫 할 일 추가';

  @override
  String get focusFor => '집중 시간';

  @override
  String get thenBreakFor => '이후 휴식';

  @override
  String get repeat => '반복';

  @override
  String get startTimer => '타이머 시작';

  @override
  String focusAmount(String time) {
    return '집중 $time';
  }

  @override
  String breakAmount(String time) {
    return '휴식 $time';
  }

  @override
  String get modeQuestion => '오늘은 어떻게 일할까요?';

  @override
  String get quickTimerModeDescription => '시간을 정하고 바로 집중하세요. 설정이 필요 없습니다.';

  @override
  String get tasksModeDescription => '집중 시간과 휴식을 정해 할 일을 추가하세요.';

  @override
  String startTasks(String tasks) {
    return '시작 · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '세션 $count회',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days일 연속';
  }

  @override
  String get onboardingFocusTitle => '방해 없이 집중';

  @override
  String get onboardingFocusBody => '타이머를 맞추고 몰입하세요. 방해 없이 일에만 집중할 수 있어요.';

  @override
  String get onboardingTasksTitle => '할 일과 정해진 휴식';

  @override
  String get onboardingTasksBody => '집중 블록과 자동 휴식으로 할 일 목록을 만드세요.';

  @override
  String get onboardingReadyTitle => '시작할 준비 됐나요?';

  @override
  String get onboardingReadyBody => '세션은 기기에만 저장됩니다. 추적하거나 공유하지 않습니다.';

  @override
  String get stayOnTrack => '흐름 유지하기';

  @override
  String get stayOnTrackBody => '집중이나 휴식 시간이 끝나면 알림을 받으세요.';

  @override
  String get notNow => '나중에';

  @override
  String pageOf(int page, int total) {
    return '$total페이지 중 $page페이지';
  }

  @override
  String get getStarted => '시작하기';

  @override
  String get continueLabel => '계속';

  @override
  String get privacyDataTitle => '데이터 저장';

  @override
  String get privacyDataBody =>
      '모든 데이터는 기기에만 저장됩니다. 서버나 제3자에게 전송하지 않습니다. Google 또는 iCloud로 휴대폰을 백업하면 Flowdo 데이터가 포함될 수 있습니다.';

  @override
  String get privacyNotificationsTitle => '알림';

  @override
  String get privacyNotificationsBody =>
      '알림은 타이머가 끝났을 때 알려 드리는 데만 사용합니다. 관련 데이터는 수집하거나 공유하지 않습니다.';

  @override
  String get privacyAnalyticsTitle => '분석';

  @override
  String get privacyAnalyticsBody => '없음. 추적, 분석, 충돌 보고를 하지 않습니다.';

  @override
  String get privacyContactTitle => '문의';

  @override
  String privacyContactBody(String email, String url) {
    return '궁금한 점이 있으면 $email로 메일을 보내거나 $url에 이슈를 남겨 주세요.';
  }

  @override
  String get newTask => '새 할 일';

  @override
  String get editTask => '할 일 편집';

  @override
  String get deleteTask => '할 일 삭제';

  @override
  String get taskTitleHint => '무엇을 하시겠어요?';

  @override
  String get taskNoteHint => '메모 추가(선택)';

  @override
  String get saveChanges => '변경사항 저장';

  @override
  String get markDone => '완료로 표시';

  @override
  String get markNotDone => '미완료로 표시';

  @override
  String get reorder => '순서 변경';

  @override
  String get adjust => '조정';

  @override
  String get swipeToAdjust => '위아래로 쓸어 조정';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n번 반복',
      one: '한 번 반복',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => '반복 줄이기';

  @override
  String get repeatMore => '반복 늘리기';

  @override
  String get alertSessionDoneBody => '모두 끝났어요. 수고하셨어요!';

  @override
  String alertTaskDone(String title) {
    return '$title 완료!';
  }

  @override
  String get alertTaskFallback => '할 일';

  @override
  String get alertBreakBody => '휴식할 시간입니다.';

  @override
  String get alertNextTaskBody => '다음 할 일로 넘어갑니다.';

  @override
  String get alertBreakOver => '휴식 끝!';

  @override
  String get alertBackToWork => '다시 일할 시간이에요!';

  @override
  String get language => '언어';

  @override
  String get languageSameAsPhone => '휴대폰과 같게';

  @override
  String get extras => '추가 기능';

  @override
  String get extrasUnlocked => '잠금 해제됨';

  @override
  String get extrasOnce => '한 번만 결제하면 계속 쓸 수 있어요. 구독이 아닙니다.';

  @override
  String get extrasWidgetTitle => '홈 화면 위젯';

  @override
  String get extrasWidgetBody => '앱을 열지 않고 남은 시간을 확인하세요.';

  @override
  String get extrasWidgetNeedsIos => 'iOS 17 이상이 필요합니다.';

  @override
  String get extrasColoursTitle => '색상 테마';

  @override
  String get extrasColoursBody => '바이올렛, 로즈, 블루. 라이트와 다크 모두 지원.';

  @override
  String get extrasThanks => '추가 기능이 잠금 해제되었습니다. 감사합니다!';

  @override
  String unlockFor(String price) {
    return '$price에 잠금 해제';
  }

  @override
  String get restorePurchase => '구매 복원';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get storeUnavailable => '지금은 스토어에 연결할 수 없습니다.';

  @override
  String get purchaseFailed => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get purchasePending => '결제 확인을 기다리고 있습니다. 완료되면 바로 잠금 해제됩니다.';

  @override
  String get nothingToRestore => '이 스토어 계정에서 이전 구매를 찾을 수 없습니다.';

  @override
  String get widgetLocked => 'Flowdo에서 잠금 해제';

  @override
  String get colour => '색상';

  @override
  String get colourAmber => '앰버';

  @override
  String get colourViolet => '바이올렛';

  @override
  String get colourRose => '로즈';

  @override
  String get colourBlue => '블루';

  @override
  String get privacyPurchasesTitle => '구매';

  @override
  String get privacyPurchasesBody =>
      '추가 기능의 결제는 Apple 또는 Google이 처리합니다. Flowdo는 구매 여부만 휴대전화의 스토어에 확인하며 결제 정보를 볼 수 없습니다.';
}
