// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get back => 'Wstecz';

  @override
  String get settings => 'Ustawienia';

  @override
  String get allow => 'Zezwól';

  @override
  String get done => 'Gotowe';

  @override
  String get quickTimer => 'Szybki minutnik';

  @override
  String get tasksAndBreaks => 'Zadania i przerwy';

  @override
  String durHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durHours(int h) {
    return '$h h';
  }

  @override
  String durMinutesSeconds(int m, int s) {
    return '$m min $s s';
  }

  @override
  String durMinutes(int m) {
    return '$m min';
  }

  @override
  String durSeconds(int s) {
    return '$s s';
  }

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 's';

  @override
  String spokenHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n godziny',
      many: '$n godzin',
      few: '$n godziny',
      one: '1 godzina',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minuty',
      many: '$n minut',
      few: '$n minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sekundy',
      many: '$n sekund',
      few: '$n sekundy',
      one: '1 sekunda',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadania',
      many: '$count zadań',
      few: '$count zadania',
      one: '1 zadanie',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Tryby';

  @override
  String get quickTimerSettingDescription =>
      'Proste odliczanie bez listy zadań.';

  @override
  String get tasksSettingDescription =>
      'Bloki skupienia powiązane z listą zadań.';

  @override
  String get appearance => 'Wygląd';

  @override
  String get theme => 'Motyw';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get sessionDefaults => 'Domyślne ustawienia sesji';

  @override
  String get focusTime => 'Czas skupienia';

  @override
  String get breakAfter => 'Przerwa po';

  @override
  String get countdownWarning => 'Ostrzeżenie przed końcem';

  @override
  String get soundAndNotifications => 'Dźwięk i powiadomienia';

  @override
  String get sounds => 'Dźwięki';

  @override
  String get soundsDescription =>
      'Odtwarzaj dźwięk, gdy kończy się skupienie lub przerwa.';

  @override
  String get enableNotifications => 'Włącz powiadomienia';

  @override
  String get notificationsDescription =>
      'Otrzymuj powiadomienie, gdy kończy się czas skupienia lub przerwy.';

  @override
  String get notificationsBlocked =>
      'Powiadomienia są zablokowane — włącz je w Ustawieniach systemu.';

  @override
  String get about => 'Informacje';

  @override
  String get sessionHistory => 'Historia sesji';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get aboutApp => 'Aplikacja';

  @override
  String get version => 'Wersja';

  @override
  String get builtWith => 'Zbudowano w';

  @override
  String get preciseTiming => 'Dokładny czas';

  @override
  String get preciseTimingBody =>
      'Powiadomienia mogą przychodzić z kilkuminutowym opóźnieniem. Zezwól na dokładne alarmy, aby wiedzieć od razu, gdy minutnik się skończy.';

  @override
  String get phaseFocus => 'Skupienie';

  @override
  String get phaseBreak => 'Przerwa';

  @override
  String nextTask(String title) {
    return 'Następne: $title';
  }

  @override
  String get lastTask => 'Ostatnie — potem koniec';

  @override
  String get timeForBreak => 'Czas na przerwę';

  @override
  String get markDoneEarly => 'Oznacz jako ukończone wcześniej';

  @override
  String get doneEarly => 'Gotowe wcześniej';

  @override
  String taskProgress(int current, int total) {
    return 'Zadanie $current z $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Runda $current z $total, $task';
  }

  @override
  String get timeUp => 'Czas minął';

  @override
  String timeRemaining(String time) {
    return 'Pozostało: $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Pozostało: $time, wstrzymano';
  }

  @override
  String phaseTimer(String phase) {
    return 'Minutnik: $phase';
  }

  @override
  String get paused => 'Wstrzymano';

  @override
  String get skip => 'Pomiń';

  @override
  String get pause => 'Pauza';

  @override
  String get resume => 'Wznów';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get sessionComplete => 'Sesja ukończona!';

  @override
  String roundsComplete(int rounds) {
    return 'Ukończone rundy: $rounds.\nŚwietna robota!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return 'Rundy: $rounds, zadania w każdej: $tasks.\nŚwietna robota!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ukończono $count zadania.',
      many: 'Ukończono $count zadań.',
      few: 'Ukończono $count zadania.',
      one: 'Ukończono 1 zadanie.',
    );
    return '$_temp0\nŚwietna robota!';
  }

  @override
  String timeFocused(String time) {
    return '$time skupienia';
  }

  @override
  String get today => 'Dziś';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Brak sesji';

  @override
  String get noSessionsBody => 'Tu pojawią się ukończone sesje.';

  @override
  String get reset => 'Resetuj';

  @override
  String get addTask => 'Dodaj zadanie';

  @override
  String tasksDone(int done, int total) {
    return 'Ukończono $done z $total';
  }

  @override
  String get repeatList => 'Powtarzaj listę';

  @override
  String startSession(String tasks, String duration) {
    return 'Start · $tasks · $duration';
  }

  @override
  String get noTasks => 'Brak zadań';

  @override
  String get noTasksBody =>
      'Dodaj zadania z własnym czasem skupienia\ni przerwami, a potem zacznij działać.';

  @override
  String get addFirstTask => 'Dodaj pierwsze zadanie';

  @override
  String get focusFor => 'Skupienie przez';

  @override
  String get thenBreakFor => 'Potem przerwa na';

  @override
  String get repeat => 'Powtórz';

  @override
  String get startTimer => 'Uruchom minutnik';

  @override
  String focusAmount(String time) {
    return '$time skupienia';
  }

  @override
  String breakAmount(String time) {
    return '$time przerwy';
  }

  @override
  String get modeQuestion => 'Jak chcesz dziś pracować?';

  @override
  String get quickTimerModeDescription =>
      'Ustaw czas i zacznij — bez przygotowań.';

  @override
  String get tasksModeDescription =>
      'Dodaj zadania z własnym czasem skupienia i przerwami.';

  @override
  String startTasks(String tasks) {
    return 'Start · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesji',
      many: '$count sesji',
      few: '$count sesje',
      one: '1 sesja',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days dni z rzędu';
  }

  @override
  String get onboardingFocusTitle => 'Skupienie bez rozpraszaczy';

  @override
  String get onboardingFocusBody =>
      'Ustaw minutnik i wejdź w rytm. Bez przerywania, tylko praca.';

  @override
  String get onboardingTasksTitle => 'Zadania i przerwy';

  @override
  String get onboardingTasksBody =>
      'Zbuduj listę zadań z własnymi blokami skupienia i automatycznymi przerwami.';

  @override
  String get onboardingReadyTitle => 'Gotowe do działania?';

  @override
  String get onboardingReadyBody =>
      'Twoje sesje zostają na urządzeniu. Nic nie jest śledzone ani udostępniane.';

  @override
  String get stayOnTrack => 'Trzymaj się planu';

  @override
  String get stayOnTrackBody =>
      'Otrzymuj powiadomienie, gdy kończy się czas skupienia lub przerwy.';

  @override
  String get notNow => 'Nie teraz';

  @override
  String pageOf(int page, int total) {
    return 'Strona $page z $total';
  }

  @override
  String get getStarted => 'Zaczynamy';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get privacyDataTitle => 'Przechowywanie danych';

  @override
  String get privacyDataBody =>
      'Wszystkie dane zostają na urządzeniu. Nic nie jest wysyłane na serwer ani do podmiotów trzecich. Jeśli tworzysz kopię zapasową telefonu w Google lub iCloud, może ona zawierać dane Flowdo.';

  @override
  String get privacyNotificationsTitle => 'Powiadomienia';

  @override
  String get privacyNotificationsBody =>
      'Powiadomienia służą tylko do informowania o końcu minutnika. Żadne dane o powiadomieniach nie są zbierane ani udostępniane.';

  @override
  String get privacyAnalyticsTitle => 'Analityka';

  @override
  String get privacyAnalyticsBody =>
      'Brak — bez śledzenia, analityki i raportów o awariach.';

  @override
  String get privacyContactTitle => 'Kontakt';

  @override
  String privacyContactBody(String email, String url) {
    return 'Pytania lub uwagi? Napisz na $email albo zgłoś problem na $url.';
  }

  @override
  String get newTask => 'Nowe zadanie';

  @override
  String get editTask => 'Edytuj zadanie';

  @override
  String get deleteTask => 'Usuń zadanie';

  @override
  String get taskTitleHint => 'Nad czym chcesz pracować?';

  @override
  String get taskNoteHint => 'Dodaj notatkę (opcjonalnie)';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get markDone => 'Oznacz jako ukończone';

  @override
  String get markNotDone => 'Oznacz jako nieukończone';

  @override
  String get reorder => 'Zmień kolejność';

  @override
  String get adjust => 'Dostosuj';

  @override
  String get swipeToAdjust => 'Przesuń w górę lub w dół, aby zmienić';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Powtórz $n razy',
      one: 'Powtórz raz',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Mniej powtórzeń';

  @override
  String get repeatMore => 'Więcej powtórzeń';

  @override
  String get alertSessionDoneBody => 'Wszystko gotowe. Świetna robota!';

  @override
  String alertTaskDone(String title) {
    return '$title — gotowe!';
  }

  @override
  String get alertTaskFallback => 'Zadanie';

  @override
  String get alertBreakBody => 'Czas na przerwę.';

  @override
  String get alertNextTaskBody => 'Przechodzimy do następnego zadania.';

  @override
  String get alertBreakOver => 'Koniec przerwy!';

  @override
  String get alertBackToWork => 'Wracamy do pracy!';

  @override
  String get language => 'Język';

  @override
  String get languageSameAsPhone => 'Jak w telefonie';

  @override
  String get extras => 'Dodatki';

  @override
  String get extrasUnlocked => 'Odblokowane';

  @override
  String get extrasOnce => 'Płacisz raz i zostają z Tobą. Bez subskrypcji.';

  @override
  String get extrasWidgetTitle => 'Widżet na ekranie głównym';

  @override
  String get extrasWidgetBody =>
      'Zobacz, ile czasu zostało, bez otwierania aplikacji.';

  @override
  String get extrasWidgetNeedsIos => 'Wymaga iOS 17 lub nowszego.';

  @override
  String get extrasColoursTitle => 'Motywy kolorystyczne';

  @override
  String get extrasColoursBody =>
      'Fioletowy, różowy i niebieski, w wersji jasnej i ciemnej.';

  @override
  String get extrasThanks => 'Dodatki są odblokowane. Dziękujemy!';

  @override
  String unlockFor(String price) {
    return 'Odblokuj za $price';
  }

  @override
  String get restorePurchase => 'Przywróć zakup';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get storeUnavailable => 'Nie można teraz połączyć się ze sklepem.';

  @override
  String get purchaseFailed => 'Nie udało się. Spróbuj ponownie.';

  @override
  String get purchasePending =>
      'Czekamy na potwierdzenie płatności. Dodatki odblokują się zaraz potem.';

  @override
  String get nothingToRestore =>
      'Nie znaleziono wcześniejszego zakupu na tym koncie w sklepie.';

  @override
  String get widgetLocked => 'Odblokuj we Flowdo';

  @override
  String get colour => 'Kolor';

  @override
  String get colourAmber => 'Bursztynowy';

  @override
  String get colourViolet => 'Fioletowy';

  @override
  String get colourRose => 'Różowy';

  @override
  String get colourBlue => 'Niebieski';

  @override
  String get privacyPurchasesTitle => 'Zakupy';

  @override
  String get privacyPurchasesBody =>
      'Płatność za Dodatki obsługuje Apple lub Google. Flowdo pyta sklep w telefonie, czy je masz, i nigdy nie widzi danych płatności.';
}
