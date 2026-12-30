// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get back => 'Voltar';

  @override
  String get settings => 'Ajustes';

  @override
  String get allow => 'Permitir';

  @override
  String get done => 'Concluir';

  @override
  String get quickTimer => 'Timer rápido';

  @override
  String get tasksAndBreaks => 'Tarefas e pausas';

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
      other: '$count tarefas',
      one: '1 tarefa',
    );
    return '$_temp0';
  }

  @override
  String get settingsModes => 'Modos';

  @override
  String get quickTimerSettingDescription =>
      'Contagem regressiva simples, sem lista de tarefas.';

  @override
  String get tasksSettingDescription =>
      'Blocos de foco ligados a uma lista de tarefas.';

  @override
  String get appearance => 'Aparência';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get sessionDefaults => 'Padrões da sessão';

  @override
  String get focusTime => 'Tempo de foco';

  @override
  String get breakAfter => 'Pausa depois';

  @override
  String get countdownWarning => 'Aviso final';

  @override
  String get soundAndNotifications => 'Som e notificações';

  @override
  String get sounds => 'Sons';

  @override
  String get soundsDescription =>
      'Tocar um som quando o foco ou a pausa terminar.';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get notificationsDescription =>
      'Receba um alerta quando o foco ou a pausa terminar.';

  @override
  String get notificationsBlocked =>
      'As notificações estão bloqueadas — ative-as nos Ajustes do sistema.';

  @override
  String get about => 'Sobre';

  @override
  String get sessionHistory => 'Histórico de sessões';

  @override
  String get privacyPolicy => 'Privacidade';

  @override
  String get aboutApp => 'App';

  @override
  String get version => 'Versão';

  @override
  String get builtWith => 'Feito com';

  @override
  String get preciseTiming => 'Horário exato';

  @override
  String get preciseTimingBody =>
      'Os alertas podem atrasar alguns minutos. Permita alarmes exatos para saber assim que o timer terminar.';

  @override
  String get phaseFocus => 'Foco';

  @override
  String get phaseBreak => 'Pausa';

  @override
  String nextTask(String title) {
    return 'A seguir: $title';
  }

  @override
  String get lastTask => 'A última, e pronto';

  @override
  String get timeForBreak => 'Hora da pausa';

  @override
  String get markDoneEarly => 'Marcar como concluída antes';

  @override
  String get doneEarly => 'Concluída antes';

  @override
  String taskProgress(int current, int total) {
    return 'Tarefa $current de $total';
  }

  @override
  String roundProgress(int current, int total, String task) {
    return 'Rodada $current de $total, $task';
  }

  @override
  String get timeUp => 'Tempo esgotado';

  @override
  String timeRemaining(String time) {
    return 'Faltam $time';
  }

  @override
  String timeRemainingPaused(String time) {
    return 'Faltam $time, pausado';
  }

  @override
  String phaseTimer(String phase) {
    return 'Timer: $phase';
  }

  @override
  String get paused => 'Pausado';

  @override
  String get skip => 'Pular';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Retomar';

  @override
  String get stop => 'Parar';

  @override
  String get sessionComplete => 'Sessão concluída!';

  @override
  String roundsComplete(int rounds) {
    return '$rounds rodadas concluídas.\nÓtimo trabalho!';
  }

  @override
  String roundsOfTasks(int rounds, int tasks) {
    return '$rounds rodadas de $tasks tarefas.\nÓtimo trabalho!';
  }

  @override
  String tasksFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você concluiu $count tarefas.',
      one: 'Você concluiu 1 tarefa.',
    );
    return '$_temp0\nÓtimo trabalho!';
  }

  @override
  String timeFocused(String time) {
    return '$time de foco';
  }

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String historyEntry(String time, String tasks) {
    return '$time · $tasks';
  }

  @override
  String get noSessions => 'Nenhuma sessão ainda';

  @override
  String get noSessionsBody => 'As sessões concluídas aparecem aqui.';

  @override
  String get reset => 'Redefinir';

  @override
  String get addTask => 'Adicionar tarefa';

  @override
  String tasksDone(int done, int total) {
    return '$done de $total tarefas concluídas';
  }

  @override
  String get repeatList => 'Repetir lista';

  @override
  String startSession(String tasks, String duration) {
    return 'Iniciar · $tasks · $duration';
  }

  @override
  String get noTasks => 'Nenhuma tarefa ainda';

  @override
  String get noTasksBody =>
      'Adicione tarefas com tempo de foco\ne pausas, e entre no ritmo.';

  @override
  String get addFirstTask => 'Adicionar primeira tarefa';

  @override
  String get focusFor => 'Foco por';

  @override
  String get thenBreakFor => 'Depois pausa de';

  @override
  String get repeat => 'Repetir';

  @override
  String get startTimer => 'Iniciar timer';

  @override
  String focusAmount(String time) {
    return '$time de foco';
  }

  @override
  String breakAmount(String time) {
    return '$time de pausa';
  }

  @override
  String get modeQuestion => 'Como você quer trabalhar hoje?';

  @override
  String get quickTimerModeDescription =>
      'Escolha um tempo e foque — sem configurar nada.';

  @override
  String get tasksModeDescription =>
      'Adicione tarefas com tempo de foco e pausas.';

  @override
  String startTasks(String tasks) {
    return 'Iniciar · $tasks';
  }

  @override
  String sessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '1 sessão',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    return '$days dias seguidos';
  }

  @override
  String get onboardingFocusTitle => 'Foco sem distrações';

  @override
  String get onboardingFocusBody =>
      'Ajuste o timer e entre no ritmo. Sem interrupções, só trabalho.';

  @override
  String get onboardingTasksTitle => 'Tarefas e pausas';

  @override
  String get onboardingTasksBody =>
      'Monte uma lista de tarefas com blocos de foco e pausas automáticas.';

  @override
  String get onboardingReadyTitle => 'Pronto para começar?';

  @override
  String get onboardingReadyBody =>
      'Suas sessões ficam no seu aparelho. Nada é rastreado ou compartilhado.';

  @override
  String get stayOnTrack => 'Mantenha o ritmo';

  @override
  String get stayOnTrackBody =>
      'Receba um aviso quando o foco ou a pausa terminar.';

  @override
  String get notNow => 'Agora não';

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get getStarted => 'Começar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get privacyDataTitle => 'Armazenamento de dados';

  @override
  String get privacyDataBody =>
      'Todos os dados ficam no seu aparelho. Nada é enviado a servidores ou terceiros. Se você faz backup do celular no Google ou no iCloud, ele pode incluir seus dados do Flowdo.';

  @override
  String get privacyNotificationsTitle => 'Notificações';

  @override
  String get privacyNotificationsBody =>
      'As notificações servem apenas para avisar quando um timer termina. Nenhum dado é coletado ou compartilhado.';

  @override
  String get privacyAnalyticsTitle => 'Análises';

  @override
  String get privacyAnalyticsBody =>
      'Nenhuma — sem rastreamento, sem análises, sem relatórios de falhas.';

  @override
  String get privacyContactTitle => 'Contato';

  @override
  String privacyContactBody(String email, String url) {
    return 'Dúvidas ou sugestões? Escreva para $email ou abra uma issue em $url.';
  }

  @override
  String get newTask => 'Nova tarefa';

  @override
  String get editTask => 'Editar tarefa';

  @override
  String get deleteTask => 'Apagar tarefa';

  @override
  String get taskTitleHint => 'No que você quer trabalhar?';

  @override
  String get taskNoteHint => 'Adicione uma nota (opcional)';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get markDone => 'Marcar como concluída';

  @override
  String get markNotDone => 'Marcar como pendente';

  @override
  String get reorder => 'Reordenar';

  @override
  String get adjust => 'Ajustar';

  @override
  String get swipeToAdjust => 'Deslize para cima ou para baixo para ajustar';

  @override
  String repeatTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Repetir $n vezes',
      one: 'Repetir uma vez',
    );
    return '$_temp0';
  }

  @override
  String get repeatFewer => 'Menos repetições';

  @override
  String get repeatMore => 'Mais repetições';

  @override
  String get alertSessionDoneBody => 'Tudo pronto. Ótimo trabalho!';

  @override
  String alertTaskDone(String title) {
    return '$title concluída!';
  }

  @override
  String get alertTaskFallback => 'Tarefa';

  @override
  String get alertBreakBody => 'Hora da pausa.';

  @override
  String get alertNextTaskBody => 'Indo para a próxima tarefa.';

  @override
  String get alertBreakOver => 'Fim da pausa!';

  @override
  String get alertBackToWork => 'De volta ao trabalho!';

  @override
  String get language => 'Idioma';

  @override
  String get languageSameAsPhone => 'Igual ao celular';

  @override
  String get extras => 'Extras';

  @override
  String get extrasUnlocked => 'Desbloqueado';

  @override
  String get extrasOnce => 'Pague uma vez e fique com eles. Sem assinatura.';

  @override
  String get extrasWidgetTitle => 'Widget da tela de início';

  @override
  String get extrasWidgetBody => 'Veja o tempo restante sem abrir o app.';

  @override
  String get extrasWidgetNeedsIos => 'Requer o iOS 17 ou mais recente.';

  @override
  String get extrasColoursTitle => 'Temas de cor';

  @override
  String get extrasColoursBody => 'Violeta, rosa e azul, no claro e no escuro.';

  @override
  String get extrasThanks => 'Os extras estão desbloqueados. Obrigado!';

  @override
  String unlockFor(String price) {
    return 'Desbloquear por $price';
  }

  @override
  String get restorePurchase => 'Restaurar compra';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get storeUnavailable => 'Não é possível acessar a loja agora.';

  @override
  String get purchaseFailed => 'Não deu certo. Tente de novo.';

  @override
  String get purchasePending =>
      'Aguardando a confirmação do pagamento. Os extras serão desbloqueados em seguida.';

  @override
  String get nothingToRestore =>
      'Nenhuma compra anterior encontrada nesta conta da loja.';

  @override
  String get widgetLocked => 'Desbloquear no Flowdo';

  @override
  String get colour => 'Cor';

  @override
  String get colourAmber => 'Âmbar';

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
      'A Apple ou o Google processa o pagamento dos extras. O Flowdo pergunta à loja do seu celular se você os tem e nunca vê seus dados de pagamento.';
}
