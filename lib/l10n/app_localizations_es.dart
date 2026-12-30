// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get back => 'Atrás';

  @override
  String get settings => 'Ajustes';

  @override
  String get allow => 'Permitir';

  @override
  String get done => 'Listo';

  @override
  String get quickTimer => 'Temporizador rápido';

  @override
  String get tasksAndBreaks => 'Tareas y descansos';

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
      other: '$n horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String spokenMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String spokenSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String taskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modos';

  @override
  String get quickTimerSettingDescription =>
      'Cuenta atrás simple, sin lista de tareas.';

  @override
  String get tasksSettingDescription =>
      'Bloques de concentración vinculados a una lista de tareas.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get sessionDefaults => 'Valores predeterminados';

  @override
  String get focusTime => 'Concentración';

  @override
  String get breakAfter => 'Descanso después';

  @override
  String get countdownWarning => 'Aviso final';

  @override
  String get soundAndNotifications => 'Sonido y notificaciones';

  @override
  String get sounds => 'Sonidos';

  @override
  String get soundsDescription =>
      'Reproducir un aviso al terminar la concentración o el descanso.';

  @override
  String get enableNotifications => 'Activar notificaciones';

  @override
  String get notificationsDescription =>
      'Recibe un aviso cuando termine la concentración o el descanso.';

  @override
  String get notificationsBlocked =>
      'Las notificaciones están bloqueadas: actívalas en los Ajustes del sistema.';

  @override
  String get about => 'Acerca de';

  @override
  String get sessionHistory => 'Historial de sesiones';

  @override
  String get privacyPolicy => 'Privacidad';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Versión';

  @override
  String get builtWith => 'Hecha con';

  @override
  String get preciseTiming => 'Hora exacta';

  @override
  String get preciseTimingBody =>
      'Los avisos pueden llegar unos minutos tarde. Permite las alarmas exactas para saberlo en cuanto termine el temporizador.';

  @override
  String get phaseFocus => 'Concentración';

  @override
  String get phaseBreak => 'Descanso';

  @override
  String nextTask(String title) {
    return 'Siguiente: $title';
  }

  @override
  String get lastTask => 'La última y terminas';

  @override
  String get timeForBreak => 'Hora de descansar';

  @override
  String get markDoneEarly => 'Marcar como hecha antes';

  @override
  String get doneEarly => 'Hecha antes';

  @override
  String taskProgress(int current, int total) {
    return 'Tarea $current de $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Ronda $current de $total, $task';
  }

  @override
  String get timeUp => 'Se acabó el tiempo';

  @override
  String timeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Quedan $time, en pausa';
  }

  @override
  String phaseTimer(String phase) {
    return 'Temporizador: $phase';
  }

  @override
  String get paused => 'En pausa';

  @override
  String get skip => 'Saltar';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get stop => 'Detener';

  @override
  String get sessionComplete => '¡Sesión completada!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds rondas completadas.\n¡Buen trabajo!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds rondas de $tasks tareas.\n¡Buen trabajo!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Has terminado $count tareas.',
      one: 'Has terminado 1 tarea.',
    );
    return '$_temp0\n¡Buen trabajo!';
  }

  @override
  String timeFocused(String time) {
    return '$time de concentración';
  }

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Aún no hay sesiones';

  @override
  String get noSessionsBody => 'Las sesiones terminadas aparecen aquí.';

  @override
  String get reset => 'Restablecer';

  @override
  String get addTask => 'Añadir tarea';

  @override
  String tasksDone(int done, int total) {
    return '$done de $total tareas hechas';
  }

  @override
  String get repeatList => 'Repetir lista';

  @override
  String startSession(String tasks, String duration) {
    return 'Empezar · $tasks · $duration';
  }

  @override
  String get noTasks => 'Aún no hay tareas';

  @override
  String get noTasksBody =>
      'Añade tareas con su tiempo de concentración\ny descansos, y empieza a fluir.';

  @override
  String get addFirstTask => 'Añadir la primera tarea';

  @override
  String get focusFor => 'Concentración durante';

  @override
  String get thenBreakFor => 'Luego descanso de';

  @override
  String get repeat => 'Repetir';

  @override
  String get startTimer => 'Iniciar';

  @override
  String focusAmount(String time) {
    return '$time de trabajo';
  }

  @override
  String breakAmount(String time) {
    return '$time de descanso';
  }

  @override
  String get modeQuestion => '¿Cómo quieres trabajar hoy?';

  @override
  String get quickTimerModeDescription =>
      'Elige una duración y concéntrate, sin preparativos.';

  @override
  String get tasksModeDescription =>
      'Añade tareas con su tiempo de concentración y descansos.';

  @override
  String startTasks(String tasks) {
    return 'Empezar · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days días seguidos';
  }

  @override
  String get onboardingFocusTitle => 'Concéntrate sin distracciones';

  @override
  String get onboardingFocusBody =>
      'Pon el temporizador y entra en el flow. Sin interrupciones, solo trabajo.';

  @override
  String get onboardingTasksTitle => 'Tareas y descansos';

  @override
  String get onboardingTasksBody =>
      'Crea una lista de tareas con bloques de concentración y descansos automáticos.';

  @override
  String get onboardingReadyTitle => '¿Listo para empezar?';

  @override
  String get onboardingReadyBody =>
      'Tus sesiones se quedan en tu dispositivo. Nada se rastrea ni se comparte.';

  @override
  String get stayOnTrack => 'No pierdas el ritmo';

  @override
  String get stayOnTrackBody =>
      'Recibe un aviso cuando termine la concentración o el descanso.';

  @override
  String get notNow => 'Ahora no';

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get getStarted => 'Empezar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get privacyDataTitle => 'Almacenamiento de datos';

  @override
  String get privacyDataBody =>
      'Todos los datos se quedan en tu dispositivo. No se envía nada a ningún servidor ni a terceros. Si haces una copia de seguridad del teléfono con Google o iCloud, puede incluir tus datos de Flowdo.';

  @override
  String get privacyNotificationsTitle => 'Notificaciones';

  @override
  String get privacyNotificationsBody =>
      'Las notificaciones solo avisan cuando termina un temporizador. No se recopila ni comparte ningún dato.';

  @override
  String get privacyAnalyticsTitle => 'Analítica';

  @override
  String get privacyAnalyticsBody =>
      'Ninguna: sin rastreo, sin analítica, sin informes de errores.';

  @override
  String get privacyContactTitle => 'Contacto';

  @override
  String privacyContactBody(String email, String url) {
    return '¿Dudas o comentarios? Escribe a $email o abre una incidencia en $url.';
  }

  @override
  String get newTask => 'Nueva tarea';

  @override
  String get editTask => 'Editar tarea';

  @override
  String get deleteTask => 'Eliminar tarea';

  @override
  String get taskTitleHint => '¿En qué quieres trabajar?';

  @override
  String get taskNoteHint => 'Añade una nota (opcional)';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get markDone => 'Marcar como hecha';

  @override
  String get markNotDone => 'Marcar como pendiente';

  @override
  String get reorder => 'Reordenar';

  @override
  String get adjust => 'Ajustar';

  @override
  String get swipeToAdjust => 'Desliza arriba o abajo para ajustar';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Repetir $n veces',
      one: 'Repetir una vez',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Menos repeticiones';

  @override
  String get repeatMore => 'Más repeticiones';

  @override
  String get alertSessionDoneBody => 'Todo listo. ¡Buen trabajo!';

  @override
  String alertTaskDone(String title) {
    return '¡$title hecha!';
  }

  @override
  String get alertTaskFallback => 'Tarea';

  @override
  String get alertBreakBody => 'Hora de descansar.';

  @override
  String get alertNextTaskBody => 'Pasamos a la siguiente tarea.';

  @override
  String get alertBreakOver => '¡Se acabó el descanso!';

  @override
  String get alertBackToWork => '¡A trabajar!';

  @override
  String get language => 'Idioma';

  @override
  String get languageSameAsPhone => 'Igual que el móvil';

  @override
  String get extras => 'Extras';

  @override
  String get extrasUnlocked => 'Desbloqueado';

  @override
  String get extrasOnce => 'Paga una vez y quédatelos. Sin suscripción.';

  @override
  String get extrasWidgetTitle => 'Widget de pantalla de inicio';

  @override
  String get extrasWidgetBody => 'Mira el tiempo restante sin abrir la app.';

  @override
  String get extrasWidgetNeedsIos => 'Requiere iOS 17 o posterior.';

  @override
  String get extrasColoursTitle => 'Temas de color';

  @override
  String get extrasColoursBody => 'Violeta, rosa y azul, en claro y oscuro.';

  @override
  String get extrasThanks => 'Los extras están desbloqueados. ¡Gracias!';

  @override
  String unlockFor(String price) {
    return 'Desbloquear por $price';
  }

  @override
  String get restorePurchase => 'Restaurar compra';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get storeUnavailable => 'Ahora no se puede conectar con la tienda.';

  @override
  String get purchaseFailed => 'No ha funcionado. Inténtalo de nuevo.';

  @override
  String get purchasePending =>
      'Esperando a que se confirme el pago. Los extras se desbloquearán justo después.';

  @override
  String get nothingToRestore =>
      'No hay compras anteriores en esta cuenta de la tienda.';

  @override
  String get widgetLocked => 'Desbloquear en Flowdo';

  @override
  String get colour => 'Color';

  @override
  String get colourAmber => 'Ámbar';

  @override
  String get colourViolet => 'Violeta';

  @override
  String get colourRose => 'Rosa';

  @override
  String get colourBlue => 'Azul';

  @override
  String get privacyPurchasesTitle => 'Compras';

  @override
  String get privacyPurchasesBody =>
      'Apple o Google gestiona el pago de los extras. Flowdo pregunta a la tienda de tu teléfono si los tienes y nunca ve tus datos de pago.';
}
