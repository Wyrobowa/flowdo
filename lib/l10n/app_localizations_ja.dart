// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get back => '戻る';

  @override
  String get settings => '設定';

  @override
  String get allow => '許可';

  @override
  String get done => '完了';

  @override
  String get quickTimer => 'クイックタイマー';

  @override
  String get tasksAndBreaks => 'タスクと休憩';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String durHours(int h) {
    return '$h時間';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '$m分$s秒';
  }

  @override
  String durMinutes(int m) {
    return '$m分';
  }

  @override
  String durSeconds(int s) {
    return '$s秒';
  }

  @override
  String get unitHours => '時間';

  @override
  String get unitMinutes => '分';

  @override
  String get unitSeconds => '秒';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n時間');
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n分');
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n秒');
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスク',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'モード';

  @override
  String get quickTimerSettingDescription => 'タスクリストなしのシンプルなカウントダウン。';

  @override
  String get tasksSettingDescription => 'タスクリストと連動した集中ブロック。';

  @override
  String get appearance => '外観';

  @override
  String get theme => 'テーマ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeSystem => 'システム';

  @override
  String get sessionDefaults => 'セッションの既定値';

  @override
  String get focusTime => '集中時間';

  @override
  String get breakAfter => 'その後の休憩';

  @override
  String get countdownWarning => '終了前の合図';

  @override
  String get soundAndNotifications => 'サウンドと通知';

  @override
  String get sounds => 'サウンド';

  @override
  String get soundsDescription => '集中や休憩の終わりにチャイムを鳴らします。';

  @override
  String get enableNotifications => '通知をオンにする';

  @override
  String get notificationsDescription => '集中や休憩が終わったときに通知します。';

  @override
  String get notificationsBlocked => '通知がブロックされています。システム設定でオンにしてください。';

  @override
  String get about => 'このアプリについて';

  @override
  String get sessionHistory => 'セッション履歴';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get aboutApp => 'アプリ';

  @override
  String get version => 'バージョン';

  @override
  String get builtWith => '開発環境';

  @override
  String get preciseTiming => '正確なタイミング';

  @override
  String get preciseTimingBody =>
      '通知が数分遅れることがあります。正確なアラームを許可すると、タイマー終了をすぐに知らせます。';

  @override
  String get phaseFocus => '集中';

  @override
  String get phaseBreak => '休憩';

  @override
  String nextTask(String title) {
    return '次：$title';
  }

  @override
  String get lastTask => 'これで最後です';

  @override
  String get timeForBreak => '休憩の時間です';

  @override
  String get markDoneEarly => '早めに完了にする';

  @override
  String get doneEarly => '早めに完了';

  @override
  String taskProgress(int current, int total) {
    return 'タスク $current/$total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'ラウンド $current/$total、$task';
  }

  @override
  String get timeUp => '時間です';

  @override
  String timeRemaining(String time) {
    return '残り$time';
  }

  @override
  String timeRemainingPaused(String time) {
    return '残り$time、一時停止中';
  }

  @override
  String phaseTimer(String phase) {
    return '$phaseタイマー';
  }

  @override
  String get paused => '一時停止中';

  @override
  String get skip => 'スキップ';

  @override
  String get pause => '一時停止';

  @override
  String get resume => '再開';

  @override
  String get stop => '停止';

  @override
  String get sessionComplete => 'セッション完了！';

  @override
  String roundsComplete(int rounds) {
    return '$roundsラウンド完了。\nお疲れさまでした！';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$tasks件のタスクを$roundsラウンド。\nお疲れさまでした！';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを完了しました。',
    );
    return '$_temp0\nお疲れさまでした！';
  }

  @override
  String timeFocused(String time) {
    return '$time集中';
  }

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String historyEntry(String time, String tasks) {
    return '$time・$tasks';
  }

  @override
  String get noSessions => 'セッションはまだありません';

  @override
  String get noSessionsBody => '完了したセッションがここに表示されます。';

  @override
  String get reset => 'リセット';

  @override
  String get addTask => 'タスクを追加';

  @override
  String tasksDone(int done, int total) {
    return '$total件中$done件完了';
  }

  @override
  String get repeatList => 'リストを繰り返す';

  @override
  String startSession(String tasks, String duration) {
    return '開始・$tasks・$duration';
  }

  @override
  String get noTasks => 'タスクはまだありません';

  @override
  String get noTasksBody => '集中時間と休憩を決めてタスクを追加し、\nフローを始めましょう。';

  @override
  String get addFirstTask => '最初のタスクを追加';

  @override
  String get focusFor => '集中する時間';

  @override
  String get thenBreakFor => 'その後の休憩';

  @override
  String get repeat => '繰り返し';

  @override
  String get startTimer => 'タイマー開始';

  @override
  String focusAmount(String time) {
    return '集中 $time';
  }

  @override
  String breakAmount(String time) {
    return '休憩 $time';
  }

  @override
  String get modeQuestion => '今日はどう進めますか？';

  @override
  String get quickTimerModeDescription => '時間を決めてすぐに集中。準備は不要です。';

  @override
  String get tasksModeDescription => '集中時間と休憩を決めてタスクを追加します。';

  @override
  String startTasks(String tasks) {
    return '開始・$tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countセッション',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days日連続';
  }

  @override
  String get onboardingFocusTitle => '気を散らさずに集中';

  @override
  String get onboardingFocusBody => 'タイマーをセットしてフローに入りましょう。邪魔は入りません。';

  @override
  String get onboardingTasksTitle => 'タスクと決まった休憩';

  @override
  String get onboardingTasksBody => '集中ブロックと自動の休憩でタスクリストを作れます。';

  @override
  String get onboardingReadyTitle => '準備はいいですか？';

  @override
  String get onboardingReadyBody => 'セッションはこのデバイスにだけ保存されます。追跡や共有はしません。';

  @override
  String get stayOnTrack => 'ペースを保つ';

  @override
  String get stayOnTrackBody => '集中や休憩が終わったときに通知を受け取れます。';

  @override
  String get notNow => '今はしない';

  @override
  String pageOf(int page, int total) {
    return '$totalページ中$pageページ';
  }

  @override
  String get getStarted => 'はじめる';

  @override
  String get continueLabel => '次へ';

  @override
  String get privacyDataTitle => 'データの保存';

  @override
  String get privacyDataBody =>
      'すべてのデータはデバイス内に保存されます。サーバーや第三者には送信されません。Google や iCloud でスマートフォンをバックアップすると、Flowdo のデータが含まれることがあります。';

  @override
  String get privacyNotificationsTitle => '通知';

  @override
  String get privacyNotificationsBody =>
      '通知はタイマーの終了を知らせるためだけに使います。通知に関するデータは収集・共有しません。';

  @override
  String get privacyAnalyticsTitle => '分析';

  @override
  String get privacyAnalyticsBody => 'なし。追跡、分析、クラッシュレポートは行いません。';

  @override
  String get privacyContactTitle => 'お問い合わせ';

  @override
  String privacyContactBody(String email, String url) {
    return 'ご質問は $email へメールするか、$url で issue を作成してください。';
  }

  @override
  String get newTask => '新しいタスク';

  @override
  String get editTask => 'タスクを編集';

  @override
  String get deleteTask => 'タスクを削除';

  @override
  String get taskTitleHint => '何に取り組みますか？';

  @override
  String get taskNoteHint => 'メモを追加（任意）';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get markDone => '完了にする';

  @override
  String get markNotDone => '未完了に戻す';

  @override
  String get reorder => '並べ替え';

  @override
  String get adjust => '調整';

  @override
  String get swipeToAdjust => '上下にスワイプして調整';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n回繰り返す',
      one: '1回繰り返す',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => '回数を減らす';

  @override
  String get repeatMore => '回数を増やす';

  @override
  String get alertSessionDoneBody => 'すべて完了。お疲れさまでした！';

  @override
  String alertTaskDone(String title) {
    return '$title 完了！';
  }

  @override
  String get alertTaskFallback => 'タスク';

  @override
  String get alertBreakBody => '休憩の時間です。';

  @override
  String get alertNextTaskBody => '次のタスクに移ります。';

  @override
  String get alertBreakOver => '休憩終了！';

  @override
  String get alertBackToWork => '作業に戻りましょう！';

  @override
  String get language => '言語';

  @override
  String get languageSameAsPhone => '端末と同じ';

  @override
  String get extras => '追加機能';

  @override
  String get extrasUnlocked => '購入済み';

  @override
  String get extrasOnce => '一度の支払いでずっと使えます。定期購入ではありません。';

  @override
  String get extrasWidgetTitle => 'ホーム画面ウィジェット';

  @override
  String get extrasWidgetBody => 'アプリを開かずに残り時間を確認できます。';

  @override
  String get extrasWidgetNeedsIos => 'iOS 17以降が必要です。';

  @override
  String get extrasColoursTitle => 'カラーテーマ';

  @override
  String get extrasColoursBody => 'バイオレット、ローズ、ブルー。ライトとダークに対応。';

  @override
  String get extrasThanks => '追加機能が使えるようになりました。ありがとうございます！';

  @override
  String unlockFor(String price) {
    return '$priceで購入';
  }

  @override
  String get restorePurchase => '購入を復元';

  @override
  String get tryAgain => '再試行';

  @override
  String get storeUnavailable => '現在ストアに接続できません。';

  @override
  String get purchaseFailed => 'うまくいきませんでした。もう一度お試しください。';

  @override
  String get purchasePending => 'お支払いの確認を待っています。完了後すぐに使えるようになります。';

  @override
  String get nothingToRestore => 'このストアアカウントに以前の購入は見つかりませんでした。';

  @override
  String get widgetLocked => 'Flowdoで購入';

  @override
  String get colour => 'カラー';

  @override
  String get colourAmber => 'アンバー';

  @override
  String get colourViolet => 'バイオレット';

  @override
  String get colourRose => 'ローズ';

  @override
  String get colourBlue => 'ブルー';

  @override
  String get privacyPurchasesTitle => '購入';

  @override
  String get privacyPurchasesBody =>
      '追加機能の支払いはAppleまたはGoogleが処理します。Flowdoは購入済みかどうかを端末のストアに確認するだけで、支払い情報を見ることはありません。';
}
