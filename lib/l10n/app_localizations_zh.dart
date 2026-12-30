// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get back => '返回';

  @override
  String get settings => '设置';

  @override
  String get allow => '允许';

  @override
  String get done => '完成';

  @override
  String get quickTimer => '快速计时';

  @override
  String get tasksAndBreaks => '任务与休息';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h小时$m分';
  }

  @override
  String durHours(int h) {
    return '$h小时';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '$m分$s秒';
  }

  @override
  String durMinutes(int m) {
    return '$m分钟';
  }

  @override
  String durSeconds(int s) {
    return '$s秒';
  }

  @override
  String get unitHours => '时';

  @override
  String get unitMinutes => '分';

  @override
  String get unitSeconds => '秒';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n小时');
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n分钟');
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
      other: '$count个任务',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => '模式';

  @override
  String get quickTimerSettingDescription => '简单的倒计时，无需任务列表。';

  @override
  String get tasksSettingDescription => '与任务列表关联的专注时段。';

  @override
  String get appearance => '外观';

  @override
  String get theme => '主题';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get sessionDefaults => '默认设置';

  @override
  String get focusTime => '专注时长';

  @override
  String get breakAfter => '之后休息';

  @override
  String get countdownWarning => '结束前提醒';

  @override
  String get soundAndNotifications => '声音与通知';

  @override
  String get sounds => '声音';

  @override
  String get soundsDescription => '专注或休息结束时播放提示音。';

  @override
  String get enableNotifications => '开启通知';

  @override
  String get notificationsDescription => '专注或休息结束时提醒你。';

  @override
  String get notificationsBlocked => '通知已被阻止，请在系统设置中开启。';

  @override
  String get about => '关于';

  @override
  String get sessionHistory => '专注记录';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get aboutApp => '应用';

  @override
  String get version => '版本';

  @override
  String get builtWith => '开发框架';

  @override
  String get preciseTiming => '精确计时';

  @override
  String get preciseTimingBody => '提醒可能会延迟几分钟。允许精确闹钟，计时结束时即可立刻收到提醒。';

  @override
  String get phaseFocus => '专注';

  @override
  String get phaseBreak => '休息';

  @override
  String nextTask(String title) {
    return '下一个：$title';
  }

  @override
  String get lastTask => '最后一个，完成就结束了';

  @override
  String get timeForBreak => '该休息了';

  @override
  String get markDoneEarly => '提前标记为完成';

  @override
  String get doneEarly => '提前完成';

  @override
  String taskProgress(int current, int total) {
    return '任务 $current/$total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return '第 $current/$total 轮，$task';
  }

  @override
  String get timeUp => '时间到';

  @override
  String timeRemaining(String time) {
    return '剩余$time';
  }

  @override
  String timeRemainingPaused(String time) {
    return '剩余$time，已暂停';
  }

  @override
  String phaseTimer(String phase) {
    return '$phase计时';
  }

  @override
  String get paused => '已暂停';

  @override
  String get skip => '跳过';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get stop => '停止';

  @override
  String get sessionComplete => '专注完成！';

  @override
  String roundsComplete(int rounds) {
    return '完成了$rounds轮。\n干得好！';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds轮，每轮$tasks个任务。\n干得好！';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你完成了$count个任务。',
    );
    return '$_temp0\n干得好！';
  }

  @override
  String timeFocused(String time) {
    return '专注$time';
  }

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => '还没有记录';

  @override
  String get noSessionsBody => '完成的专注会显示在这里。';

  @override
  String get reset => '重置';

  @override
  String get addTask => '添加任务';

  @override
  String tasksDone(int done, int total) {
    return '已完成$done/$total个任务';
  }

  @override
  String get repeatList => '重复列表';

  @override
  String startSession(String tasks, String duration) {
    return '开始 · $tasks · $duration';
  }

  @override
  String get noTasks => '还没有任务';

  @override
  String get noTasksBody => '添加带有专注时长和休息的任务，\n然后进入心流。';

  @override
  String get addFirstTask => '添加第一个任务';

  @override
  String get focusFor => '专注时长';

  @override
  String get thenBreakFor => '然后休息';

  @override
  String get repeat => '重复';

  @override
  String get startTimer => '开始计时';

  @override
  String focusAmount(String time) {
    return '专注$time';
  }

  @override
  String breakAmount(String time) {
    return '休息$time';
  }

  @override
  String get modeQuestion => '今天想怎么工作？';

  @override
  String get quickTimerModeDescription => '设定时长即可开始专注，无需设置。';

  @override
  String get tasksModeDescription => '添加带有专注时长和休息的任务。';

  @override
  String startTasks(String tasks) {
    return '开始 · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count次专注',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '连续$days天';
  }

  @override
  String get onboardingFocusTitle => '专注，不被打扰';

  @override
  String get onboardingFocusBody => '设好计时器，进入心流。没有干扰，只管去做。';

  @override
  String get onboardingTasksTitle => '任务与定时休息';

  @override
  String get onboardingTasksBody => '创建任务列表，自定义专注时段并自动安排休息。';

  @override
  String get onboardingReadyTitle => '准备好了吗？';

  @override
  String get onboardingReadyBody => '你的记录只保存在设备上，不会被追踪或分享。';

  @override
  String get stayOnTrack => '保持节奏';

  @override
  String get stayOnTrackBody => '专注或休息结束时收到通知。';

  @override
  String get notNow => '以后再说';

  @override
  String pageOf(int page, int total) {
    return '第$page页，共$total页';
  }

  @override
  String get getStarted => '开始使用';

  @override
  String get continueLabel => '继续';

  @override
  String get privacyDataTitle => '数据存储';

  @override
  String get privacyDataBody =>
      '所有数据都保存在你的设备上，不会发送到任何服务器或第三方。如果你使用 Google 或 iCloud 备份手机，备份中可能包含 Flowdo 的数据。';

  @override
  String get privacyNotificationsTitle => '通知';

  @override
  String get privacyNotificationsBody => '通知仅用于提醒计时结束，不会收集或分享任何通知数据。';

  @override
  String get privacyAnalyticsTitle => '数据分析';

  @override
  String get privacyAnalyticsBody => '无。不追踪、不分析、不收集崩溃报告。';

  @override
  String get privacyContactTitle => '联系方式';

  @override
  String privacyContactBody(String email, String url) {
    return '有问题或建议？请发邮件至 $email，或在 $url 提交 issue。';
  }

  @override
  String get newTask => '新任务';

  @override
  String get editTask => '编辑任务';

  @override
  String get deleteTask => '删除任务';

  @override
  String get taskTitleHint => '你想做什么？';

  @override
  String get taskNoteHint => '添加备注（可选）';

  @override
  String get saveChanges => '保存更改';

  @override
  String get markDone => '标记为完成';

  @override
  String get markNotDone => '标记为未完成';

  @override
  String get reorder => '调整顺序';

  @override
  String get adjust => '调整';

  @override
  String get swipeToAdjust => '上下滑动以调整';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '重复$n次',
      one: '重复1次',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => '减少重复';

  @override
  String get repeatMore => '增加重复';

  @override
  String get alertSessionDoneBody => '全部完成，干得好！';

  @override
  String alertTaskDone(String title) {
    return '$title 完成！';
  }

  @override
  String get alertTaskFallback => '任务';

  @override
  String get alertBreakBody => '该休息了。';

  @override
  String get alertNextTaskBody => '进入下一个任务。';

  @override
  String get alertBreakOver => '休息结束！';

  @override
  String get alertBackToWork => '回去工作吧！';

  @override
  String get language => '语言';

  @override
  String get languageSameAsPhone => '跟随手机';

  @override
  String get extras => '附加功能';

  @override
  String get extrasUnlocked => '已解锁';

  @override
  String get extrasOnce => '一次付费，永久使用，无需订阅。';

  @override
  String get extrasWidgetTitle => '主屏幕小组件';

  @override
  String get extrasWidgetBody => '无需打开应用即可查看剩余时间。';

  @override
  String get extrasWidgetNeedsIos => '需要 iOS 17 或更高版本。';

  @override
  String get extrasColoursTitle => '颜色主题';

  @override
  String get extrasColoursBody => '紫色、玫瑰色和蓝色，支持浅色与深色。';

  @override
  String get extrasThanks => '附加功能已解锁。谢谢！';

  @override
  String unlockFor(String price) {
    return '以 $price 解锁';
  }

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get tryAgain => '重试';

  @override
  String get storeUnavailable => '目前无法连接商店。';

  @override
  String get purchaseFailed => '操作未成功，请重试。';

  @override
  String get purchasePending => '正在等待付款确认，完成后将立即解锁。';

  @override
  String get nothingToRestore => '在此商店账户中未找到以往的购买记录。';

  @override
  String get widgetLocked => '在 Flowdo 中解锁';

  @override
  String get colour => '颜色';

  @override
  String get colourAmber => '琥珀色';

  @override
  String get colourViolet => '紫色';

  @override
  String get colourRose => '玫瑰色';

  @override
  String get colourBlue => '蓝色';

  @override
  String get privacyPurchasesTitle => '购买';

  @override
  String get privacyPurchasesBody =>
      '附加功能的付款由 Apple 或 Google 处理。Flowdo 只向手机上的商店查询您是否已购买，绝不会看到您的付款信息。';
}
