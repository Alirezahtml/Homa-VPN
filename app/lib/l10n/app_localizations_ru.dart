// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Homa VPN';

  @override
  String get slideToConnect => 'Проведите для подключения';

  @override
  String get slideToDisconnect => 'Проведите для отключения';

  @override
  String get navOverview => 'Обзор';

  @override
  String get navAccounts => 'Аккаунты';

  @override
  String get navSettings => 'Настройки';

  @override
  String get stateConnected => 'Подключено';

  @override
  String get stateConnecting => 'Подключение…';

  @override
  String get stateWaiting => 'Ожидание';

  @override
  String get waitingForAccount =>
      'Добавьте аккаунт Firefox на странице «Аккаунты», чтобы подключиться.';

  @override
  String get waitingForEnabledAccount =>
      'Все аккаунты выключены. Включите один на странице «Аккаунты».';

  @override
  String get stateError => 'Ошибка';

  @override
  String get stateUnknown => 'Неизвестно';

  @override
  String get restartProxy => 'Перезапустить прокси';

  @override
  String copied(String value) {
    return 'Скопировано: $value';
  }

  @override
  String get activeAccount => 'Активный аккаунт';

  @override
  String get noActiveAccount => 'Нет активного аккаунта';

  @override
  String get quotaNotRead => 'Остаток трафика ещё неизвестен';

  @override
  String get unlimited => 'Без ограничений';

  @override
  String usedOf(String used, String limit) {
    return 'использовано $used из $limit';
  }

  @override
  String resets(String date) {
    return 'обнулится $date';
  }

  @override
  String switchAt(int percent) {
    return 'Смена аккаунта при $percent%';
  }

  @override
  String get publicIp => 'Публичный IP';

  @override
  String get testConnection => 'Проверить';

  @override
  String get testing => 'Проверка…';

  @override
  String get testFailed => 'Ошибка';

  @override
  String milliseconds(int value) {
    return '$value мс';
  }

  @override
  String get justNow => 'только что';

  @override
  String minutesAgo(int n) {
    return '$n мин назад';
  }

  @override
  String hoursAgo(int n) {
    return '$n ч назад';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'в $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d д $h ч';
  }

  @override
  String durationHours(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m мин $s с';
  }

  @override
  String durationSeconds(int s) {
    return '$s с';
  }

  @override
  String accountsGuide(String size) {
    return 'У каждого Firefox Account $size трафика в месяц. Можно добавить несколько: когда один закончится, приложение само перейдёт к следующему.';
  }

  @override
  String accountsOrderNote(int percent) {
    return 'В порядке этого списка: каждый до $percent%, последний — пока не кончится трафик.';
  }

  @override
  String get addAccount => 'Добавить аккаунт';

  @override
  String lowQuotaNotice(String size) {
    return 'Трафик этого аккаунта заканчивается. Добавьте ещё один аккаунт — это ещё $size.';
  }

  @override
  String get noAccounts => 'Аккаунтов пока нет';

  @override
  String get noAccountsHint => 'Добавьте аккаунт Firefox, чтобы подключиться.';

  @override
  String get delayTestFailed =>
      'Не удалось измерить задержку серверов. Проверьте интернет.';

  @override
  String get createAccountTitle => 'Нет Firefox Account?';

  @override
  String get createAccountHint =>
      'Создайте его бесплатно на accounts.firefox.com, затем вернитесь и нажмите «Добавить аккаунт».';

  @override
  String get moveUp => 'Вверх';

  @override
  String get moveDown => 'Вниз';

  @override
  String get statusActive => 'Активен';

  @override
  String get statusReady => 'Готов';

  @override
  String get statusNeedsSignIn => 'Нужен вход';

  @override
  String get statusReserved => 'В резерве';

  @override
  String get statusUnavailable => 'Недоступен';

  @override
  String statusUnavailableUntil(String date) {
    return 'Недоступен до $date';
  }

  @override
  String get statusDisabled => 'Отключён';

  @override
  String get statusEnabled => 'Включён';

  @override
  String get useNow => 'Использовать';

  @override
  String get signInAgain => 'Войти снова';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Аккаунт израсходовал $percent% трафика, поэтому подключился следующий.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Трафик на этот месяц закончился; аккаунт снова используется после обнуления.';

  @override
  String get reasonSignInRequired =>
      'Войдите снова, чтобы использовать этот аккаунт.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla просит подтвердить вход: нажмите «Войти снова» (нужен только код).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Автоматический вход не удался ($detail). Войдите снова.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Последний автоматический вход вскоре перестал работать; следующая попытка в $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Автоматический вход не завершился ($detail); повтор в $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla отклонила этот аккаунт; повторим позже.';

  @override
  String get more => 'Ещё';

  @override
  String get refreshQuota => 'Проверить остаток трафика';

  @override
  String get remove => 'Удалить';

  @override
  String get removeTitle => 'Удалить аккаунт?';

  @override
  String removeBody(String name) {
    return '$name и сохранённые данные входа будут удалены с этого компьютера. Позже его можно добавить снова.';
  }

  @override
  String get unlimitedQuota => 'Безлимитный трафик';

  @override
  String get signInTitle => 'Вход';

  @override
  String get signInIntro => 'Войдите в аккаунт Firefox.';

  @override
  String get email => 'Эл. почта';

  @override
  String get emailInvalid => 'Введите почту аккаунта';

  @override
  String get password => 'Пароль';

  @override
  String get passwordEmpty => 'Введите пароль';

  @override
  String get show => 'Показать';

  @override
  String get hide => 'Скрыть';

  @override
  String get signIn => 'Войти';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get done => 'Готово';

  @override
  String get close => 'Закрыть';

  @override
  String get noBrowserTitle => 'На этом устройстве нет браузера';

  @override
  String get noBrowserText => 'Откройте этот адрес на телефоне или компьютере:';

  @override
  String get cancel => 'Отмена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get signingIn => 'Вход…';

  @override
  String get accountReady => 'Аккаунт готов';

  @override
  String get accountReadyHint => 'Он добавлен в конец списка аккаунтов.';

  @override
  String get captchaLabel => 'Символы на картинке';

  @override
  String get codeLabel => 'Код';

  @override
  String get captchaBroken => 'Не удалось показать CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla отправила код на $email. Введите его здесь.';
  }

  @override
  String get stepTotp => 'Введите код из приложения-аутентификатора.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla сочла этот вход подозрительным и отправила код разблокировки на $email. Введите его здесь.';
  }

  @override
  String get stepCaptcha => 'Введите символы с картинки.';

  @override
  String stepEmailLink(String email) {
    return 'Откройте ссылку подтверждения, которую Mozilla отправила на $email. Дальше вход продолжится автоматически.';
  }

  @override
  String get signInFailed => 'Аккаунт не добавлен.';

  @override
  String get signInCancelled => 'Вход отменён.';

  @override
  String get signInNoAccount => 'Firefox Account с этой почтой не существует.';

  @override
  String get signInNoAccountHint =>
      'Проверьте адрес или создайте с ним бесплатный Firefox Account на сайте Mozilla, подтвердите его из письма, а затем добавьте здесь.';

  @override
  String get createAccountButton => 'Создать Firefox Account';

  @override
  String get signInWrongPassword => 'Неверный пароль.';

  @override
  String get signInNoPassword =>
      'У этого аккаунта нет пароля: он создан через вход с Google или Apple. Задайте пароль, а затем войдите с ним здесь.';

  @override
  String get setPasswordButton => 'Задать пароль';

  @override
  String get signInTooManyAttempts =>
      'Слишком много попыток. Подождите немного и попробуйте снова.';

  @override
  String get signInUnblockRejected =>
      'Код разблокировки не принят. Используйте код из последнего письма Mozilla.';

  @override
  String get signInWrongCode =>
      'Неверный или просроченный код. Используйте код из последнего письма Mozilla; старый код перестаёт работать, когда приходит новый.';

  @override
  String get signInWrongTotp =>
      'Неверный код. Введите код, который сейчас показывает приложение-аутентификатор.';

  @override
  String get signInTooManyCodes =>
      'Слишком много неверных кодов. Начните вход заново.';

  @override
  String get signInTimedOut =>
      'Вход занял слишком много времени. Начните заново.';

  @override
  String get signInNetwork =>
      'Не удалось связаться с Mozilla. Проверьте интернет и попробуйте снова.';

  @override
  String get coreConnecting => 'Подключение к ядру…';

  @override
  String get coreLost => 'Связь с ядром потеряна. Повторная попытка…';

  @override
  String get cantReachCore => 'Нет связи с ядром';

  @override
  String get startingCore => 'Запуск ядра…';

  @override
  String get retry => 'Повторить';

  @override
  String errNoCore(String path) {
    return 'Файл ядра не найден рядом с приложением ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Ядро остановилось: $detail';
  }

  @override
  String get errNotAnswering => 'Ядро не отвечает.';

  @override
  String get errRefused =>
      'Ядро отклонило подключение приложения: возможно, оно принадлежит другой копии.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionGeneral => 'Общие';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get closeBehavior => 'При закрытии окна';

  @override
  String get closeAsk => 'Спрашивать каждый раз';

  @override
  String get closeTray => 'Свернуть в трей';

  @override
  String get closeQuit => 'Выйти из приложения';

  @override
  String get sectionConnection => 'Подключение';

  @override
  String get localProxy => 'Локальный прокси';

  @override
  String get systemProxy => 'Системный прокси';

  @override
  String get sectionRouting => 'Маршрутизация';

  @override
  String get routingDirect => 'Прямое подключение к местным сайтам';

  @override
  String get routingDirectHint =>
      'Сайты и IP выбранной страны открываются напрямую, мимо VPN: быстрее и без расхода трафика.';

  @override
  String get region => 'Страна';

  @override
  String get regionIr => 'Иран';

  @override
  String get regionCn => 'Китай';

  @override
  String get regionRu => 'Россия';

  @override
  String get regionAf => 'Афганистан';

  @override
  String get regionTr => 'Турция';

  @override
  String get regionId => 'Индонезия';

  @override
  String get regionBr => 'Бразилия';

  @override
  String get regionNone => 'Нет';

  @override
  String get saved => 'Сохранено';

  @override
  String get dataFolder => 'Папка данных';

  @override
  String get openFolder => 'Открыть папку';

  @override
  String get unofficialNote => 'Неофициальный клиент. Не связан с Mozilla.';

  @override
  String get closeTitle => 'Закрыть окно?';

  @override
  String get closeBody =>
      'Если свернуть окно в трей, VPN останется включённым. При выходе он отключится.';

  @override
  String get rememberChoice => 'Запомнить выбор';

  @override
  String get minimizeToTray => 'Свернуть в трей';

  @override
  String get quit => 'Выйти';

  @override
  String get trayOpen => 'Открыть';

  @override
  String get trayQuit => 'Выйти';

  @override
  String get trayProxyOnly => 'Только прокси-сервис';

  @override
  String get traySetSystemProxy => 'Включить системный прокси';

  @override
  String errPortInUse(String port) {
    return 'Порт $port занят другой программой, и приложение не может связаться с ядром.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Порт $port занят другой программой, и прокси не может запуститься.';
  }

  @override
  String get changePort => 'Сменить порт';

  @override
  String get portDialogTitle => 'Выбор порта';

  @override
  String portDialogBody(String port) {
    return 'Порт $port занят. Ниже предложен свободный порт; можно ввести другой.';
  }

  @override
  String get portChangeBody =>
      'Приложения подключаются к этому порту. Выберите порт от 1024 до 65535.';

  @override
  String get portLabel => 'Порт';

  @override
  String get portInvalid => 'Введите порт от 1024 до 65535';

  @override
  String get portBusy => 'Этот порт тоже занят';

  @override
  String get portInUse => 'Этот порт занят другой программой';

  @override
  String get save => 'Сохранить';

  @override
  String get proxyPort => 'Порт прокси';

  @override
  String get appPort => 'Порт приложения';

  @override
  String get welcomeTitle => 'Добро пожаловать';

  @override
  String get welcomeBody =>
      'Выберите язык и страну. Сайты вашей страны будут открываться напрямую, без VPN: так быстрее и не расходуется трафик.';

  @override
  String get start => 'Начать';

  @override
  String routingSuggestTitle(String country) {
    return 'Прямое подключение: $country?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Сайты и IP страны «$country» будут открываться напрямую, без VPN. Это можно изменить в разделе «Маршрутизация».';
  }

  @override
  String get yes => 'Да';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get navServers => 'Серверы';

  @override
  String get navLogs => 'Логи';

  @override
  String get realDelay => 'Реальная задержка';

  @override
  String get statElapsed => 'Время';

  @override
  String get statDown => 'Приём';

  @override
  String get statUp => 'Отдача';

  @override
  String noticePort(String port) {
    return 'Прокси Mozilla не подключается к порту $port. Через VPN идут только порты 80, 443, 8080 и 8443.';
  }

  @override
  String get noticeCommand => 'Этот тип подключения не поддерживается VPN.';

  @override
  String noticeTimes(int count, String time) {
    return 'Раз: $count, последний — $time';
  }

  @override
  String get dismiss => 'Скрыть';

  @override
  String get modeRecommended => 'Рекомендуемый';

  @override
  String get modeFastest => 'Самый быстрый';

  @override
  String get modeRecommendedHint => 'Mozilla выбирает локацию за вас.';

  @override
  String get modeFastestHint =>
      'При каждом подключении выбирается локация с наименьшей задержкой.';

  @override
  String get testDelay => 'Проверить задержку';

  @override
  String get testingDelay => 'Измерение…';

  @override
  String get search => 'Поиск';

  @override
  String get noAnswer => 'Нет ответа';

  @override
  String testedAgo(String ago) {
    return 'Проверено $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return 'Ответили $answered из $total';
  }

  @override
  String get noServers =>
      'Серверов пока нет. Они появятся, когда ядро свяжется с Mozilla.';

  @override
  String get levelAll => 'Все';

  @override
  String get filter => 'Фильтр';

  @override
  String get follow => 'Автопрокрутка';

  @override
  String get clear => 'Очистить';

  @override
  String get copyAll => 'Копировать всё';

  @override
  String get logsCopied => 'Логи скопированы';

  @override
  String get noLogs => 'Логов пока нет.';

  @override
  String get logsCoreOff =>
      'Ядро не отвечает — его журнал живёт, только пока стоит туннель. Показаны последние строки сеанса.';

  @override
  String get logsShare => 'Поделиться';

  @override
  String get sectionAccounts => 'Автосмена аккаунтов';

  @override
  String get switchThreshold => 'Менять аккаунт при';

  @override
  String get switchThresholdHint =>
      'Когда израсходована эта доля трафика, включается следующий аккаунт.';

  @override
  String get signInMethod => 'Способ входа';

  @override
  String get signInMethodBrowser => 'Вход через браузер';

  @override
  String get signInMethodApi => 'Прямой вход';

  @override
  String get browserSignInBroken => 'Не удалось открыть страницу входа.';

  @override
  String get browserSignInBlocked =>
      'Mozilla не завершила последний шаг добавления аккаунта (HTTP 406).';

  @override
  String get browserSignInFallback => 'Вход с почтой и паролем';

  @override
  String get backupExport => 'Сохранить резервную копию';

  @override
  String get backupImport => 'Импортировать резервную копию';

  @override
  String backupSaved(String name) {
    return 'Сохранено: $name';
  }

  @override
  String get backupImportTitle => 'Добавить эти аккаунты?';

  @override
  String get backupAccountExists => 'Уже добавлен; вход будет взят из файла';

  @override
  String get backupImportAction => 'Добавить';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count аккаунта',
      many: 'Добавлено $count аккаунтов',
      few: 'Добавлено $count аккаунта',
      one: 'Добавлен $count аккаунт',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS-серверы';

  @override
  String get dnsSystem => 'Системные';

  @override
  String get dnsAuto => 'Авто (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Свои';

  @override
  String get dnsCustomHint =>
      'По одному на строку: https://…/dns-query, tls://… или IP-адрес.';

  @override
  String get dnsFallback => 'Системный DNS как запасной';

  @override
  String get testDns => 'Проверить DNS';

  @override
  String get transport => 'Протокол';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Версия IP';

  @override
  String get ipVersionAuto => 'Авто (сначала IPv4, затем IPv6)';

  @override
  String get ipVersionDual => 'Оба сразу (dual-stack)';

  @override
  String get ipVersionV6First => 'Сначала IPv6, затем IPv4';

  @override
  String get ipVersionV4 => 'Только IPv4';

  @override
  String get ipVersionV6 => 'Только IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Размер пакета интерфейса VPN, от 1280 до 9000. Пусто: автоматически.';

  @override
  String get tunMtuInvalid => 'Число от 1280 до 9000 или пусто';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Напрямую';

  @override
  String get directRulesHint =>
      'Сайты и адреса из этого списка открываются без VPN, напрямую через ваш интернет. Правила выбранной страны уже здесь: добавляйте, меняйте или удаляйте строки. Выбор другой страны заменит их её правилами.';

  @override
  String get restoreRegionRules => 'Вернуть правила страны';

  @override
  String get blockRules => 'Блокировать';

  @override
  String get blockRulesHint =>
      'Сайты и адреса из этого списка не открываются вообще — ни напрямую, ни через VPN: для рекламы или сайтов, которые не должны открываться никогда.';

  @override
  String get rulesTitle => 'Правила';

  @override
  String get ruleSyntaxTitle => 'Как написать правило';

  @override
  String get resolveDomains => 'Применять IP-правила к доменам';

  @override
  String get routingLists => 'Geo-файлы';

  @override
  String get listSource => 'Источник списков';

  @override
  String get listSourceCustom => 'Задано вручную';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Обновлено $ago';
  }

  @override
  String get updateLists => 'Обновить geo-файлы';

  @override
  String get listsUpdated => 'Geo-файлы обновлены.';

  @override
  String get testDestination => 'Проверить маршрут';

  @override
  String get destinationHint => 'Домен, IP-адрес или URL';

  @override
  String get check => 'Проверить';

  @override
  String get routeDirect => 'Напрямую';

  @override
  String get routeProxy => 'Через VPN';

  @override
  String get routeBlock => 'Заблокировано';

  @override
  String ruleMatched(String rule) {
    return 'Правило: $rule';
  }

  @override
  String get portRefusedNote => 'Прокси Mozilla не подключается к этому порту.';

  @override
  String get sectionAdvanced => 'Дополнительно';

  @override
  String get tlsFragment => 'Фрагментация TLS';

  @override
  String get tlsFragmentOff => 'Выключено';

  @override
  String get tlsFragmentFirstByte => 'Первый байт';

  @override
  String get tlsFragmentSni => 'Имя сервера (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Разделяет заголовок TLS на первом байте (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Разбивает имя сервера (SNI) на несколько TCP-пакетов';

  @override
  String get tlsFragmentRecord => 'Запись TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Разбивает имя сервера (SNI) на две записи TLS';

  @override
  String get tlsFragmentOffHint => 'Обычное подключение TLS';

  @override
  String get sectionBypass => 'Если Mozilla заблокирована';

  @override
  String get sharedRelay => 'Общий ретранслятор';

  @override
  String get sharedRelayHint =>
      'Использовать общие ретрансляторы приложения, если Mozilla блокирует ваш регион. Включённый личный ретранслятор имеет приоритет.';

  @override
  String get personalRelay => 'Личный ретранслятор';

  @override
  String get apiRelay => 'Сервер-ретранслятор';

  @override
  String get apiRelayUse => 'Использовать сервер-ретранслятор';

  @override
  String get apiRelayHint =>
      'Ваш собственный Cloudflare Worker или relay.php на вашем хостинге.\nИспользуется, только когда Mozilla не отвечает напрямую: через него идут вход, аккаунты и список серверов, а не трафик VPN.';

  @override
  String get upstreamProxy => 'Вышестоящий прокси';

  @override
  String get upstreamProxyOn => 'Вышестоящий прокси включён';

  @override
  String get upstreamProxyAddress => 'Адрес прокси';

  @override
  String get upstreamProxyPort => 'Порт';

  @override
  String get upstreamProxyHint =>
      'Подключение к Mozilla идёт через этот прокси: для сетей, которые блокируют или замедляют Mozilla.\nЕсли прокси работает на этом устройстве, исключите его из VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Введите адрес прокси, например 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Введите порт от 1 до 65535.';

  @override
  String get upstreamProxyOwn =>
      'Это прокси самого приложения. Введите другой.';

  @override
  String get apiRelayInvalid => 'Должен быть адрес https://.';

  @override
  String get listenAddress => 'Доступ к прокси';

  @override
  String get listenLocal => '127.0.0.1 · только это устройство';

  @override
  String get listenAll => '0.0.0.0 · все сети (LAN)';

  @override
  String get proxyUsername => 'Имя пользователя прокси';

  @override
  String get proxyPassword => 'Пароль прокси';

  @override
  String get proxyLoginHint =>
      'Приложениям нужно будет указать эти данные. Оставьте оба поля пустыми, чтобы прокси работал без пароля.';

  @override
  String get loginBothOrNone => 'Заполните оба поля или оставьте оба пустыми.';

  @override
  String get proxyLogin => 'Логин и пароль прокси';

  @override
  String get idleSleep => 'Спящий режим после простоя';

  @override
  String get sleepNever => 'Никогда';

  @override
  String sleepMinutes(int count) {
    return '$count мин';
  }

  @override
  String get sleepHour => '1 час';

  @override
  String get showPublicIp => 'Показывать публичный IP';

  @override
  String get hapticFeedback => 'Вибрация при изменении соединения';

  @override
  String get keepScreenOn => 'Не гасить экран, пока включено подключение';

  @override
  String get showTraffic =>
      'Показывать трафик в реальном времени на главном экране';

  @override
  String get speedInNotification => 'Показывать скорость в уведомлении';

  @override
  String get liveTraffic => 'Текущая скорость';

  @override
  String get totalTraffic => 'Всего трафика';

  @override
  String get verboseLogs => 'Подробные логи';

  @override
  String get webDashboard => 'Веб-панель';

  @override
  String get webDashboardOpen => 'Открыть';

  @override
  String get webDashboardHint => 'Расширенные настройки и другие инструменты';

  @override
  String numberInvalid(int min, int max) {
    return 'Введите число от $min до $max';
  }

  @override
  String get notifySwitchedTitle => 'Аккаунт сменён';

  @override
  String notifySwitchedBody(String name) {
    return 'Теперь используется $name.';
  }

  @override
  String get notifySignInTitle => 'Нужен вход';

  @override
  String get notifySignInBody =>
      'Войдите снова в один из аккаунтов на странице «Аккаунты».';

  @override
  String get navAbout => 'О программе';

  @override
  String get appVersionLabel => 'Версия приложения';

  @override
  String get coreVersionLabel => 'Версия ядра';

  @override
  String get checkUpdates => 'Проверить обновления';

  @override
  String get checkingUpdates => 'Проверка…';

  @override
  String get upToDate => 'У вас последняя версия.';

  @override
  String updateAvailable(String version) {
    return 'Доступна версия $version.';
  }

  @override
  String updateRequired(String version) {
    return 'Обновите приложение до версии $version. Это обновление необходимо.';
  }

  @override
  String get download => 'Скачать';

  @override
  String updateCheckFailed(String error) {
    return 'Не удалось проверить обновления: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Не удалось связаться с GitHub. Проверьте подключение к интернету и попробуйте ещё раз.';

  @override
  String get updateNow => 'Обновить';

  @override
  String updateDownloading(String version) {
    return 'Загрузка версии $version…';
  }

  @override
  String updateReady(String version) {
    return 'Версия $version готова к установке.';
  }

  @override
  String updateInstalling(String version) {
    return 'Установка версии $version. Приложение закроется и откроется снова.';
  }

  @override
  String updateFailed(String version) {
    return 'Не удалось обновиться до версии $version.';
  }

  @override
  String updateDone(String version) {
    return 'Обновлено до версии $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'Обновление до версии $version не завершилось, поэтому приложение вернулось к предыдущей версии.';
  }

  @override
  String get repoNotSet => 'Репозиторий GitHub ещё не указан.';

  @override
  String get sourceCode => 'Исходный код';

  @override
  String get tapToConnect => 'Нажмите, чтобы подключиться';

  @override
  String get tapToDisconnect => 'Нажмите, чтобы отключиться';

  @override
  String get startOnBoot => 'Запускать при включении';

  @override
  String get connectOnStartup => 'Подключаться при включении';

  @override
  String get proxyServiceActive => 'Прокси-служба работает';

  @override
  String get navHome => 'Главная';

  @override
  String get groupApp => 'Приложение';

  @override
  String get groupNetwork => 'Сеть';

  @override
  String get stateOff => 'Отключено';

  @override
  String get tapToConnectPhone => 'Нажмите, чтобы подключиться';

  @override
  String get tapToDisconnectPhone => 'Нажмите, чтобы отключиться';

  @override
  String get tapToConnectTv => 'Нажмите OK, чтобы подключиться';

  @override
  String get tapToDisconnectTv => 'Нажмите OK, чтобы отключиться';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Рекомендуемая локация';

  @override
  String dataLeftOf(String limit) {
    return 'из $limit';
  }

  @override
  String get homeLocation => 'Локация';

  @override
  String get connectedTo => 'Подключено к';

  @override
  String get vpnNotAllowed =>
      'Для VPN нужно ваше разрешение. Нажмите кнопку ещё раз и разрешите подключение.';

  @override
  String get dataUsedTitle => 'Использовано';

  @override
  String get bypassApps => 'Раздельное туннелирование';

  @override
  String get connectRetrying => 'Не удалось подключиться. Проверьте интернет.';

  @override
  String get failUnreachable =>
      'Не удалось связаться с серверами Mozilla. Попробуйте другое подключение к интернету.';

  @override
  String get failUpstreamProxy =>
      'Не удалось связаться с Mozilla через вышестоящий прокси. Проверьте, что он работает.';

  @override
  String get failInsideVpn =>
      'Этот интернет уже идёт через VPN. Отключите его.';

  @override
  String get failRefused =>
      'Сервер Mozilla отклонил подключение. Попробуйте снова через несколько минут.';

  @override
  String get failLocationRefused =>
      'Эта страна недоступна для вашего аккаунта. Выберите другую страну.';

  @override
  String get useRecommendedLocation => 'Использовать рекомендуемую локацию';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Выбрано: $chosen, но ваш IP определяется как $exit.';
  }

  @override
  String get failSignIn =>
      'Сеанс этого аккаунта истёк. Войдите снова на странице «Аккаунты».';

  @override
  String get failQuota =>
      'Трафик этого месяца исчерпан. Добавьте другой аккаунт.';

  @override
  String get failNotEntitled =>
      'Mozilla не разрешает этому аккаунту пользоваться VPN. Добавьте другой аккаунт.';

  @override
  String get failRegion => 'Mozilla не предоставляет сервис в вашей стране.';

  @override
  String get failServer =>
      'Временная проблема в сервисе Mozilla. Приложение само попробует снова.';

  @override
  String get failNoAccount =>
      'Нет готового аккаунта. Откройте страницу «Аккаунты».';

  @override
  String get failTestSite =>
      'Подключено к серверу, но сайты не открываются. Попробуйте другую страну.';

  @override
  String get failOther => 'Не удалось подключиться. Попробуйте снова.';

  @override
  String get failNoInternet =>
      'Нет интернета. Проверьте Wi-Fi или мобильный интернет.';

  @override
  String get waitingForNetwork => 'Ожидание подключения к интернету…';

  @override
  String proxyStartFailed(String port) {
    return 'Прокси не удалось запустить на порту $port. Выберите другой порт.';
  }

  @override
  String get connectionSettings => 'Настройки подключения';

  @override
  String get appModeExclude => 'Выбранные приложения — напрямую';

  @override
  String get appModeInclude => 'Только выбранные — через VPN';

  @override
  String get appModeExcludeHint =>
      'Выбранные приложения подключаются напрямую, не через VPN: например, банковские, которые не пускают с зарубежных IP.';

  @override
  String get appModeIncludeHint =>
      'Через VPN идут только выбранные приложения; остальные подключаются напрямую.';

  @override
  String fromRegionList(String region) {
    return 'Рекомендуется: есть в списке «$region»';
  }

  @override
  String get modeProxy => 'Прокси';

  @override
  String get connectionMode => 'Режим подключения';

  @override
  String get modeProxyHint =>
      'Через прокси идут только приложения, в которых он настроен.';

  @override
  String get modeSystemProxyHint =>
      'Через прокси идут Windows и большинство приложений.';

  @override
  String get modeSystemProxyHintOther =>
      'Через прокси идут браузеры и большинство приложений.';

  @override
  String get suggestedApps => 'Рекомендуемые приложения';

  @override
  String get showSystemApps => 'Показывать системные приложения';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count рекомендуемых приложений',
      few: 'Выбрано $count рекомендуемых приложения',
      one: 'Выбрано $count рекомендуемое приложение',
      zero: 'Рекомендуемые приложения уже выбраны',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Автоматически';

  @override
  String get locationsSection => 'Локации';

  @override
  String get dnsSummaryOk => 'Шифрованный DNS работает';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось разрешить $count имён',
      few: 'Не удалось разрешить $count имени',
      one: 'Не удалось разрешить $count имя',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'через $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'DNS вашей сети вернул адрес фильтра для $count имён. Приложение такие ответы не использует.',
      one:
          'DNS вашей сети вернул адрес фильтра для $count имени. Приложение такие ответы не использует.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Ответ:';

  @override
  String get dnsNetworkAnswer => 'DNS сети:';

  @override
  String get dnsFiltered => 'фильтруется';

  @override
  String get rulesSyntaxTitle => 'По одному правилу в строке';

  @override
  String get ruleDomain => 'Сайт и его поддомены';

  @override
  String get ruleFull => 'Только этот домен';

  @override
  String get ruleKeyword => 'Домены, содержащие слово';

  @override
  String get ruleGeosite => 'Сайты с тегом из geo-файлов';

  @override
  String get ruleGeoip => 'IP-адреса страны из geo-файлов';

  @override
  String get ruleIp => 'IP-адрес или подсеть';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Только прокси';

  @override
  String get noNetwork =>
      'Нет подключения к интернету. Включите Wi-Fi или мобильные данные.';

  @override
  String get blockAds => 'Блокировать рекламу';

  @override
  String systemProxyTakenBy(String address) {
    return 'Другая программа переключила системный прокси на $address, поэтому трафик идёт не через VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Другая программа выключила системный прокси, поэтому трафик идёт не через VPN.';

  @override
  String get setSystemProxyAgain => 'Настроить снова';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Весь трафик $os идёт через VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'Ожидание разрешения на установку службы TUN…';

  @override
  String get tunInstallCancelled =>
      'Режиму TUN один раз нужно разрешение администратора. Оно не было дано, поэтому режим не изменился.';

  @override
  String tunInstallFailed(String error) {
    return 'Не удалось установить службу TUN: $error';
  }

  @override
  String get tunStarting => 'Включение режима TUN…';

  @override
  String get tunFailed => 'Режим TUN не включился. Повторная попытка…';

  @override
  String get tunLost => 'Режим TUN неожиданно выключился. Повторная попытка…';

  @override
  String get tunNotRunning => 'Служба TUN не запущена. Повторная попытка…';

  @override
  String get tunMissing => 'Служба TUN не установлена.';

  @override
  String get tunOutdated =>
      'Служба TUN старше этого приложения. Установите её снова, чтобы пользоваться режимом TUN.';

  @override
  String get tunAppOutdated =>
      'Служба TUN новее этого приложения. Обновите приложение, чтобы пользоваться режимом TUN.';

  @override
  String get tunBusy => 'Режимом TUN пользуется другая копия Homa VPN.';

  @override
  String get tunNoDriver =>
      'Драйвер TUN в системе недоступен. Перезагрузите компьютер и повторите попытку.';

  @override
  String get tunInstall => 'Установить';

  @override
  String get tunInstallAgain => 'Установить снова';

  @override
  String get trayTunMode => 'Режим TUN (все приложения)';

  @override
  String get removeTunService => 'Удалить службу TUN';

  @override
  String get removeTunServiceHint =>
      'Удаляет системную службу, которую использует режим TUN. Если снова выбрать TUN, она установится заново.';

  @override
  String get tunServiceRemoved => 'Служба TUN удалена.';

  @override
  String get tunInstallPrompt =>
      'Homa VPN хочет установить службу для режима TUN.';

  @override
  String get tunRemovePrompt => 'Homa VPN хочет удалить службу режима TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'Не удалось удалить службу TUN: $error';
  }

  @override
  String get sectionTun => 'Настройки TUN';

  @override
  String get tunPrograms => 'Программы в обход VPN';

  @override
  String get tunProgramsHint =>
      'Подключаются напрямую, не через Mozilla. Только для программ, которые работают без VPN.';

  @override
  String get tunProgramsEmpty => 'Программ пока нет.';

  @override
  String get addProgram => 'Добавить программу';

  @override
  String get programFiles => 'Программы';

  @override
  String get tunProgramAll => 'Весь трафик';

  @override
  String get tunProgramAllHint => 'Вся программа подключается напрямую.';

  @override
  String get tunProgramUdp => 'Только UDP';

  @override
  String get tunProgramUdpHint =>
      'Напрямую идёт только её UDP; остальное — через VPN.';

  @override
  String get udpNoticeSetting => 'Уведомление о заблокированном UDP';

  @override
  String udpNoticeBody(String program) {
    return 'UDP-трафик программы $program не идёт через VPN.';
  }

  @override
  String get dontShowAgain => 'Больше не показывать';

  @override
  String get addRunningProgram => 'Из запущенных программ';

  @override
  String get addProgramFile => 'Выбрать файл…';

  @override
  String get addProgramName => 'Ввести имя…';

  @override
  String get programNameHint =>
      'Имя файла программы, например steam.exe; * означает любой текст (steam* — все программы Steam).';

  @override
  String get runningProgramsEmpty => 'Других запущенных программ нет.';

  @override
  String get tabLog => 'Лог';

  @override
  String get tabConnections => 'Подключения';

  @override
  String get connectionsEmpty => 'Подключений пока нет.';

  @override
  String connectionsOpen(int count) {
    return 'Открыто: $count';
  }

  @override
  String get connTime => 'Время';

  @override
  String get connRoute => 'Правило';

  @override
  String get connDestination => 'Назначение';

  @override
  String get connInbound => 'Вход';

  @override
  String get connProtocol => 'Протокол';

  @override
  String get connColumns => 'Столбцы';

  @override
  String get connTraffic => 'Трафик';

  @override
  String get connDuration => 'Длительность';

  @override
  String get connRouteVpn => 'Прокси';

  @override
  String get connRouteDirect => 'Напрямую';

  @override
  String get connRouteBlocked => 'Заблокировано';

  @override
  String get connRoutePort => 'Порт отклонён';

  @override
  String get connRouteFailed => 'Ошибка';

  @override
  String get testRelay => 'Проверить реле';

  @override
  String get relayTestTitle => 'Проверка реле';

  @override
  String get relayTestHint =>
      'Проверяется только реле. Запросы к Mozilla и данные аккаунта не отправляются.';

  @override
  String get relayTestPassed => 'Реле готово';

  @override
  String get relayTestFailed => 'Не удалось подтвердить исправность реле';

  @override
  String get relayTestCopy => 'Копировать отчёт';

  @override
  String get relayTestInterrupted =>
      'Проверка завершилась до получения полного результата.';

  @override
  String get searchLocations => 'Поиск локаций';

  @override
  String locationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count локации',
      many: '$count локаций',
      few: '$count локации',
      one: '1 локация',
    );
    return '$_temp0';
  }

  @override
  String get autoInstallApk => 'Автообновление';

  @override
  String get autoInstallApkHint =>
      'Новые версии скачиваются сами; перед установкой установщик спросит.';

  @override
  String get installNow => 'Установить';

  @override
  String get updateAllowInstall =>
      'Чтобы установить обновление, разрешите приложению установку приложений.';

  @override
  String get allowInstall => 'Разрешить';

  @override
  String get noResults => 'Нет локаций по этому запросу.';

  @override
  String get accentColor => 'Акцентный цвет';

  @override
  String get accentMono => 'Монохром (по умолчанию)';

  @override
  String get accentCustom => 'Свой цвет';

  @override
  String get accentEmber => 'Пламя';

  @override
  String get accentGold => 'Золото';

  @override
  String get accentEmerald => 'Изумруд';

  @override
  String get accentSapphire => 'Сапфир';

  @override
  String get accentAmethyst => 'Аметист';

  @override
  String get accentRose => 'Роза';

  @override
  String get autoReconnect => 'Автопереподключение';

  @override
  String get autoReconnectHint =>
      'Сам возвращает соединение, если оно оборвалось без вашего участия.';

  @override
  String get androidOnlyHint => 'Только на телефоне.';

  @override
  String get idleDisconnect => 'Отключать при простое';

  @override
  String get idleDisconnectHint => 'Завершает сеанс, если трафика долго нет.';

  @override
  String get idleTimeout => 'Порог простоя';

  @override
  String get minutes5 => '5 минут';

  @override
  String get minutes10 => '10 минут';

  @override
  String get minutes15 => '15 минут';

  @override
  String get minutes30 => '30 минут';

  @override
  String get minutes60 => '1 час';

  @override
  String get dataLimit => 'Лимит данных сеанса';

  @override
  String get dataLimitHint =>
      'Завершает сеанс, когда его трафик доходит до лимита.';

  @override
  String get dataLimitAmount => 'Лимит';

  @override
  String get dataLimitClose => 'Близко к лимиту трафика';

  @override
  String dataLimitCloseHint(int percent) {
    return 'Использовано ${percent}% лимита — при достижении лимита сессия завершится сама';
  }

  @override
  String get pausedTitle => 'Туннель на паузе';

  @override
  String pausedResumeHint(String duration) {
    return 'Соединится снова через ${duration}';
  }

  @override
  String get pauseHint => 'Отключится сейчас и соединится снова, когда пауза закончится';

  @override
  String pauseMinutes(int minutes) {
    return '${minutes} мин';
  }

  @override
  String get pauseTitle => 'Пауза туннеля';

  @override
  String get resumeNow => 'Подключить сейчас';

  @override
  String get mb256 => '256 МБ';

  @override
  String get mb512 => '512 МБ';

  @override
  String get mb1024 => '1 ГБ';

  @override
  String get mb2048 => '2 ГБ';

  @override
  String get mb5120 => '5 ГБ';

  @override
  String get mb10240 => '10 ГБ';

  @override
  String autoStoppedIdle(int minutes) {
    return 'Трафика не было $minutes минут, поэтому соединение отключено.';
  }

  @override
  String autoStoppedData(int mb) {
    return 'Сеанс достиг лимита $mb МБ, поэтому соединение отключено.';
  }

  @override
  String get protection => 'Защита';

  @override
  String get killSwitch => 'Kill Switch';

  @override
  String get killSwitchHint =>
      'Если VPN оборвался, трафик удерживается — без утечек — пока связь не восстановится.';

  @override
  String get alwaysOnVpn => 'Постоянный VPN';

  @override
  String get alwaysOnVpnHint =>
      'Собственная защита Android: без VPN не проходит ни одно соединение.';

  @override
  String get floatingIsland => 'Плавающий остров';

  @override
  String get floatingIslandHint =>
      'Показывает состояние соединения поверх других приложений, пока приложение закрыто.';

  @override
  String whatsNewTitle(String version) {
    return 'Новое в версии $version';
  }

  @override
  String get whatsNewContinue => 'Понятно';

  @override
  String get whatsNewMenu => 'Что нового';

  @override
  String get whatsNewView => 'Показать снова';

  @override
  String get updateServers => 'Обновить серверы';

  @override
  String get updatingServers => 'Обновление…';

  @override
  String serversUpdated(int count) {
    return '$count локаций из официального списка Mozilla';
  }

  @override
  String get serversUpdateFailed =>
      'Не удалось обновить список серверов; прежний список сохранён.';

  @override
  String get smartPickTitle => 'Быстрейший сейчас';

  @override
  String get smartPickUse => 'Выбрать';

  @override
  String get connectAtBoot => 'Подключаться при включении телефона';

  @override
  String get connectAtBootHint =>
      'Сам подключается при загрузке, если разрешение VPN уже выдано.';

  @override
  String get gamingProfile => 'Игровой профиль';

  @override
  String get gamingProfileHint =>
      'Показывает живой пинг и качество связи; вместе с самым быстрым измеренным сервером.';

  @override
  String get diagnosticsRun => 'Запустить диагностику';

  @override
  String get diagnosticsHint => 'Соединение, DNS и туннель одним касанием';

  @override
  String get diagnosticsTunnel => 'Туннель';

  @override
  String get diagnosticsTunnelUp => 'Поднят и передаёт трафик';

  @override
  String get diagnosticsTunnelDown => 'Не работает';

  @override
  String get diagnosticsExit => 'Страна выхода';

  @override
  String get diagnosticsMismatch => 'Страна выхода отличается от выбора';

  @override
  String get diagnosticsConnection => 'Тест соединения';

  @override
  String get diagnosticsPassed => 'Пройден';

  @override
  String get diagnosticsFailed => 'Не пройден';

  @override
  String get diagnosticsDnsFiltered => 'Ответ заблокирован или отфильтрован';

  @override
  String get diagnosticsDnsOk => 'Отвечает';

  @override
  String get diagnosticsPrivacy =>
      'Ничего из этого не сохраняется; результаты остаются в этом окне и в журнале ядра.';

  @override
  String get diagnosticsAgain => 'Запустить снова';

  @override
  String get whatsNewAdded => 'Новое';

  @override
  String get whatsNewImproved => 'Улучшено';

  @override
  String get whatsNewFixed => 'Исправлено';

  @override
  String get wnWheelImproved =>
      'Колесо стран перерисовано: выбранный флаг крупнее, в стеклянной рамке с тонким свечением и мягким ореолом света позади, остальные флаги мельче и глубже, а название под ними выезжает плавно.';

  @override
  String get wnLiveImproved =>
      'Во время подключения уведомление просит Android 16 продвинуть его как Live Update, как это делает эталонная реализация; время продолжает идти, скорости живут.';

  @override
  String get wnL10nFixed =>
      'Эта страница теперь говорит на языке приложения — на всех его пятнадцати языках, а не только на английском.';

  @override
  String get wnMarkFixed =>
      'Знак Mozilla аккуратно расположен на своей плитке, со скруглением, как у флагов.';

  @override
  String get designTitle => 'Оформление главной';

  @override
  String get designHint => 'Как устроена главная страница';

  @override
  String get designWheel => 'Колесо';

  @override
  String get designWheelDesc => 'Флаги в стеклянном колесе, кнопка под ним';

  @override
  String get designBento => 'Бенто';

  @override
  String get designBentoDesc =>
      'Дизайн самой коробки бенто: флаги на своей доске плиток, плитка подключения, числа и место — плитки одной тёплой коробки';

  @override
  String get designPixel => 'Material You';

  @override
  String get designPixelDesc =>
      'Material You: тональные поверхности, большие заполненные карточки, панель с пилюлей и крупные заголовки — голос самого Android';

  @override
  String get notifFlag => 'Флаг страны в уведомлении';

  @override
  String get notifFlagHint => 'Флаг самой страны рядом с её названием';

  @override
  String get wnDesignAdded =>
      'Настройка оформления главной: колесо, плитки или компактная карточка';

  @override
  String get wnMapAdded =>
      'Настоящая векторная карта мира за главной страницей, выбранная страна подсвечена';

  @override
  String get wnWheelAdded =>
      'Колесо флагов перерисовано: глубже стекло, плавнее движение';

  @override
  String get wnFlagNotifAdded =>
      'Уведомление может показывать SVG-флаг страны, и его можно выключить';

  @override
  String get wnColorRemoved =>
      'Страница своего цвета удалена; список акцентов сохраняет код HEX';

  @override
  String get whatsNewRemoved => 'Удалено';

  @override
  String get wnCrashFixed =>
      'Приложение больше не останавливается само на телефонах с Android 16: уведомление просило у системы то, чего в телефоне ещё не было.';

  @override
  String get wnFlagArtFixed =>
      'Приложение больше не выкидывает само себя при открытии: картинка флага в уведомлении возвращала значение, которое отказывается принимать системный канал сообщений.';

  @override
  String get statSession => 'Сессия';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get wnTotalsAdded =>
      'Главная показывает суммарный объём данных за сессию, а касание копирует публичный IP.';

  @override
  String get wnPolishImproved =>
      'Колесо флагов и страница серверов стали аккуратнее; тексты компактнее, а туннель Android несёт трафик быстрее.';

  @override
  String get valueSmart => 'Умный';

  @override
  String get wnSmartAdded =>
      'Умное подключение: MTU, протокол и версия IP следуют за сетью — по реальным ответам и ради скорости.';

  @override
  String get wnToastAdded =>
      'Подтверждения приходят мягкой заметкой в стиле iOS, с значком, который рисует себя сам.';

  @override
  String get wnFlagsImproved =>
      'Колесо флагов смотрится чисто: ни один флаг не обрезается краем экрана, флаги видны целиком, а выбор приземляется мягко.';

  @override
  String get wnMapImproved =>
      'Карта мира рисуется крупнее и чётче: без сжатых континентов, с гладкими берегами и светящимся ореолом у точки.';

  @override
  String get dnsManual => 'DNS вручную';

  @override
  String get dnsManualHint =>
      'Один адрес на строку: обычный IP, https:// (DNS over HTTPS) или tls://host (DNS over TLS). Побеждает первый ответ.';

  @override
  String get dnsManualInvalid =>
      'Одна из строк — не адрес, который ядро сможет использовать: обычный IP, https://… или tls://host.';

  @override
  String get killSwitchGuarded =>
      'Под стражей: пока туннель лежит, из телефона не уходит ничего.';

  @override
  String get accountsUsageTitle => 'В этом месяце';

  @override
  String get accountsCountLabel => 'аккаунтов';

  @override
  String get accountsUsageAverage => 'средняя израсходованная доля аккаунтов';

  @override
  String get wnDesignsAdded =>
      'Дизайны приложения: всё приложение может носить Мягкий неоморфизм или Стекло северного сияния — каждая страница, каждая карточка — в Настройках → Общие.';

  @override
  String get wnWheelFixed =>
      'Половина флага у колеса исчезла: полка под выбранным флагом — лужица света, а не второй флаг, и у края экрана ничего не обрезается.';

  @override
  String get wnMapReal =>
      'Карта мира перерисована по официальным границам стран — каждый берег, остров и анклав, точно и в настоящих пропорциях.';

  @override
  String get wnGlobeAdded =>
      'Мир стал глобусом: серебряный шар поворачивается к выбранной стране, светящийся пин и плавающая карточка отмечают её, а дороги соединения тянутся к хабам.';

  @override
  String get wnWheelGlowImproved =>
      'Выбранный флаг стоит крупнее — в стеклянной раме со своим синим ореолом, соседи заметно меньше, а метки под колесом показывают, где вы.';

  @override
  String get wnDesignsRemoved =>
      'Выбор дизайна приложения ушёл: приложение снова носит собственный монохромный облик — ваш акцент и тема остались прежними.';

  @override
  String get wnDnsAdded =>
      'DNS вручную: обычные IP, DNS over HTTPS и DNS over TLS — тип каждой строки виден и проверяется по мере ввода.';

  @override
  String get wnSmartImproved =>
      'Умное подключение теперь показывает ответ сети: выбранный транспорт и удержанную версию IP — вживую.';

  @override
  String get wnProtectionImproved =>
      'Аварийный выключатель говорит, когда стража на посту, а страница приложений — сколько приложений выбрано.';

  @override
  String get wnWelcomeImproved =>
      'Приветствие открывается щитом, что дышит над плывущим сиянием, а страница аккаунтов сводит месяц в один взгляд.';

  @override
  String bypassAppsCount(String n) {
    return 'Выбрано: $n';
  }

  @override
  String get sectionAppearance => 'Внешний вид';

  @override
  String get mapStyle => 'Стиль карты';

  @override
  String get mapStyleHint =>
      'Глобус домашней страницы красится, как вы выберете. Свет подключения остаётся тем же.';

  @override
  String get mapSilver => 'Серебро';

  @override
  String get mapMidnight => 'Полночь';

  @override
  String get mapOcean => 'Океан';

  @override
  String get mapMono => 'Моно';

  @override
  String get mapAurora => 'Аврора';

  @override
  String get batterySaver => 'Экономия батареи';

  @override
  String get batterySaverHint =>
      'Оставляет движение карты в покое, пока идёт подключение — дыхание глобуса, свечение колеса. Само подключение остаётся ровно тем же.';

  @override
  String get connectOnOpen => 'Подключать при открытии приложения';

  @override
  String get connectOnOpenHint =>
      'Поднимает VPN, как только приложение открылось, с последним выбранным местом.';

  @override
  String get speedTitle => 'Скорость';

  @override
  String get parallelTunnels => 'Параллельные туннели';

  @override
  String get parallelTunnelsHint =>
      'Открывает сразу несколько туннелей к Mozilla и делит трафик между ними, чтобы один медленный туннель больше не ставил потолок скорости. Восемь — самый тяжёлый для батареи.';

  @override
  String get tunnels1 => 'Один — самый стабильный';

  @override
  String get tunnels2 => 'Два';

  @override
  String get tunnels4 => 'Четыре — быстрее на медленных сетях';

  @override
  String get tunnels8 => 'Восемь — самый быстрый';

  @override
  String get connectionCap => 'Лимит подключений';

  @override
  String get connectionCapHint =>
      'Сколько приложений могут говорить через VPN одновременно; меньший предел экономит батарею и трафик на занятом телефоне. По умолчанию — без лимита.';

  @override
  String get capNone => 'Без лимита';

  @override
  String get verboseLogging => 'Подробная диагностика';

  @override
  String get verboseLoggingHint =>
      'Записывает каждый шаг в журнал — помогает при сообщении о проблеме, чуть тяжелее для батареи.';

  @override
  String get wn38MapStylesAdded =>
      'Пять образов карты: серебро, полночь, океан, моно и аврора — выбирает новая страница «Внешний вид» в настройках, с превью каждого.';

  @override
  String get wn38ZoomAdded =>
      'Карту можно приблизить: сведите пальцы или коснитесь дважды, чтобы подойти ближе и вернуться.';

  @override
  String get wn38OptionsAdded =>
      'Практичные опции: параллельные туннели для большей скорости, лимит подключений, экономия батареи, подключение при открытии приложения и подробная диагностика.';

  @override
  String get wn38SocialAdded =>
      'Instagram и Telegram теперь живут и внизу этой страницы.';

  @override
  String get wn38FlightImproved =>
      'Выбор страны — это маленький полёт: камера отъезжает, шар поворачивается, булавка падает с отскоком, а дороги сами прочерчиваются к узлам.';

  @override
  String get wn38EffectsImproved =>
      'Карта читается богаче: звёзды за шаром, координатная сетка, собственные огни узлов, ореол по краю и тень суши.';

  @override
  String get wn38SpeedImproved =>
      'Опция скорости настоящая: параллельные туннели открывают сразу несколько соединений, и ядро делит трафик между ними.';

  @override
  String get wn38NameFixed =>
      'Имя выбранной страны показывается один раз — на парящей карточке карты; копия под флагами ушла.';

  @override
  String get mapKind => 'Тип карты';

  @override
  String get mapKindHint =>
      'Как показывается мир главной страницы: плоская карта, как всегда (по умолчанию), её современный вид, ночная Земля, Земля рельефа, металлический шар или спутниковая Земля. Границы в каждом виде — настоящие, официальные.';

  @override
  String get mapKindClassic => 'Классическая';

  @override
  String get mapKindGlobe => '3D-шар';

  @override
  String get mapKindSatellite => 'Спутник';

  @override
  String get mapKindFlat => 'Плоская 2D';

  @override
  String get mapKindHud => 'Радар';

  @override
  String get mapStyleGlobeHint =>
      'Цвета, в которые одет 3D-шар. Спутник несёт свою Землю, а плоские карты — свой цвет.';

  @override
  String get aboutVersions => 'Версия';

  @override
  String get aboutChannels => 'Страницы связи';

  @override
  String get checkUpdatesHint =>
      'Искать версию новее; найденная скачается, и установщик спросит.';

  @override
  String get speedTestTitle => 'Тест скорости';

  @override
  String get speedTestRun => 'Измерить';

  @override
  String get speedTestFailed => 'Измерение не завершилось.';

  @override
  String get speedTestThrough => 'Измерено через туннель.';

  @override
  String get speedTestDirect => 'Измерено напрямую (прокси выключен).';

  @override
  String get speedTestHint =>
      'Одна загрузка и одна выгрузка через туннель говорят, что он на самом деле несёт. График на главном экране тоже открывает это.';

  @override
  String get speedGraphHint =>
      'Последняя минута туннеля · коснитесь для замера';

  @override
  String get favoritePinned => 'Закреплено. Долгое нажатие снова — убрать.';

  @override
  String get favoriteUnpinned => 'Убрано.';

  @override
  String get shareReport => 'Поделиться отчётом';

  @override
  String get shareReportCopied => 'Отчёт в буфере обмена.';

  @override
  String get batteryWizardTitle => 'Остаться живым на батарее';

  @override
  String get batteryWizardBody =>
      'Xiaomi, Samsung, Huawei и подобные убивают VPN-приложения после блокировки экрана. Выведите приложение из оптимизации батареи, чтобы туннель горел.';

  @override
  String get batteryWizardSteps =>
      'В собственных настройках производителя разрешите автозапуск и поставьте приложение в «Без ограничений» (Xiaomi), «Удалить из спящих» (Samsung) или «Запуск — вручную» (Huawei).';

  @override
  String get batteryWizardState =>
      'Оптимизация батареи может остановить туннель.';

  @override
  String get batteryWizardPermit => 'Разрешить';

  @override
  String get batteryWizardOk => 'Туннель защищён от батареи.';

  @override
  String get batteryWizardOpen => 'Настройки батареи';

  @override
  String get usageTitle => 'Использование по приложениям';

  @override
  String get usageRowHint => 'Сколько потратило каждое приложение';

  @override
  String get usageGrant => 'Открыть доступ к использованию';

  @override
  String get usageGrantHint =>
      'Android держит расход данных каждого приложения за разрешением «Доступ к данным об использовании». Страница, которую открывает кнопка, принадлежит системе; приложение читает только числа.';

  @override
  String get usageRestrictedStepTitle =>
      'Шаг 1 — разрешить ограниченную настройку';

  @override
  String get usageRestrictedStepBody =>
      'Android отклоняет разрешения приложений, установленных не из магазина, пока вы один раз не разрешите их. Откройте страницу информации о приложении, коснитесь меню из трёх точек вверху справа и выберите «Разрешить ограниченную настройку».';

  @override
  String get usageAccessStepTitle => 'Шаг 2 — включить доступ к использованию';

  @override
  String get usageAccessStepBody =>
      'В открывшемся списке коснитесь Homa VPN и включите переключатель. Как только вы вернётесь, страница сама прочитает разрешение.';

  @override
  String get usageOpenAppInfo => 'Открыть информацию о приложении';

  @override
  String get usageGrantReturn =>
      'Когда доступ будет выдан, список откроется сам — страница перечитывает разрешение при каждом возвращении.';

  @override
  String get usageEmpty => 'За этот период использование не записано.';

  @override
  String get usageToday => 'Сегодня';

  @override
  String get usageWeek => 'Последние 7 дней';

  @override
  String get usageMonth => 'Последние 30 дней';

  @override
  String get usageTotal => 'Всего трафика';

  @override
  String usageAppsCount(int count) {
    return 'Приложений: $count';
  }

  @override
  String get playProtectTitle => 'Google Play Protect';

  @override
  String get playProtectBody =>
      'Приложение устанавливается не из Google Play, поэтому Play Protect может предложить проверку при первой установке. Нажмите «Проверить приложение» один раз — проверка запомнится, и обновления после неё устанавливаются без этого запроса.';

  @override
  String get smartLocation => 'Быстрейшая локация';

  @override
  String get smartLocationHint =>
      'Каждый запуск садится на сервер, который собственный тест задержки ядра зовёт быстрым.';

  @override
  String get quicPass => 'Пропуск QUIC';

  @override
  String get quicPassHint =>
      'QUIC приложений (UDP 443) идёт через туннель: звонки и игры сохраняют скорость вместо отката к TCP.';

  @override
  String get accountRename => 'Переименовать аккаунт';

  @override
  String get accountRenameLabel => 'Имя аккаунта';

  @override
  String get accountProfile => 'Аватар профиля';

  @override
  String get avatarReset => 'Вернуть простую метку';

  @override
  String get accountSecurity => 'Пароль приложения';

  @override
  String get appPasswordOn => 'Приложение открывается за паролем.';

  @override
  String get appPasswordOff =>
      'Без пароля: кто откроет приложение, тот войдёт.';

  @override
  String get appPasswordSet => 'Задать пароль';

  @override
  String get appPasswordChange => 'Сменить пароль';

  @override
  String get appPasswordRemove => 'Убрать пароль';

  @override
  String get appPasswordCurrent => 'Текущий пароль';

  @override
  String get appPasswordNew => 'Новый пароль (4+ символов)';

  @override
  String get appPasswordConfirm => 'Повторите новый пароль';

  @override
  String get appPasswordShort => 'Не меньше 4 символов.';

  @override
  String get appPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get appPasswordWrong => 'Неверный пароль';

  @override
  String get appPasswordSetDone =>
      'Пароль стоит — приложение спросит его со следующего запуска.';

  @override
  String get appPasswordRemoved =>
      'Пароля больше нет; приложение открывается свободно.';

  @override
  String get appPasswordUnlock => 'Приложение заперто';

  @override
  String get appPasswordUnlockHint =>
      'Введите пароль приложения, чтобы продолжить.';

  @override
  String get wn39MapKinds =>
      'У карты снова есть типы: плоская, как всегда (по умолчанию), 3D-шар, спутниковая Земля и современная плоская 2D.';

  @override
  String get wn39EyeIp =>
      'У карточки локации есть глаз: коснитесь, увидите адрес выхода трафика и скопируете его.';

  @override
  String get wn39Profile =>
      'У аккаунтов свои имя и аватар, а приложение может открываться за паролем.';

  @override
  String get wn39Smart =>
      'Умное подключение выросло: быстрейшая локация по реальной задержке и пропуск QUIC для звонков и игр.';

  @override
  String get wn39Flight =>
      'Смена страны летит плавнее — камера идёт по большой окружности — и метки колеса флагов ближе к флагам.';

  @override
  String get wn39ToastEverywhere =>
      'Динамическая заметка теперь везде: каждое сохранение, копия и ошибка носят ту же анимированную стеклянную капсулу.';

  @override
  String get wn39Updates =>
      'Обновления держат хранилище чистым: установщик заменяет старую версию, и пакетов не остаётся.';

  @override
  String get mapKindNight => 'Ночь';

  @override
  String get mapKindTerrain => 'Рельеф';

  @override
  String get wn40MapKindsNew =>
      'Два новых вида карты: ночная Земля и Земля рельефа.';

  @override
  String get wn40Flight =>
      '3D-шар плавно поворачивается к новой стране — никаких резких скачков.';

  @override
  String get wn40Mercator =>
      'Плоские карты рисуются в стандартной проекции Меркатора: настоящие пропорции, стандартные границы, без искажений.';

  @override
  String get wn40NameBack =>
      'Имя выбранной страны вернулось под флагами на плоских картах.';

  @override
  String get wn40Speed =>
      'Туннель теперь по умолчанию открывает две параллельные сессии — линия сильнее и стабильнее.';

  @override
  String get wn40LockFixed =>
      'Замок кнопки подключения больше не мигает между состояниями.';

  @override
  String get wn40IpRemoved => 'Окно IP на карточке места убрано.';

  @override
  String get soundFeedback => 'Звуковые эффекты';

  @override
  String get soundFeedbackHint =>
      'Мягкие звуки касаний, переключателей, включения и выключения подключения';

  @override
  String get rateUnit => 'Единица скорости';

  @override
  String get lockInBackground => 'Блокировка после ухода';

  @override
  String get lockBgNever => 'Никогда';

  @override
  String get lockBgNow => 'Сразу же';

  @override
  String get lockBgMin5 => 'Через 5 минут';

  @override
  String get lockBgMin15 => 'Через 15 минут';

  @override
  String get mb25600 => '25 ГБ';

  @override
  String get mb51200 => '50 ГБ';

  @override
  String get mb102400 => '100 ГБ';

  @override
  String get wn41Sound =>
      'К вибрации добавился звук подключения: VPN коротко звучит при включении и выключении (Настройки → Общие).';

  @override
  String get wn41RateUnit =>
      'Скорость читается в выбранной единице: привычные КБ/с или родные Мбит/с.';

  @override
  String get wn41BackgroundLock =>
      'Приложение может запереть себя в ваше отсутствие: пароль спрашивают снова сразу, через 5 или через 15 минут.';

  @override
  String get wn41BiggerLimits =>
      'Лимит данных сессии поднимается до 25, 50 или 100 ГБ.';

  @override
  String get wn41Motion =>
      'Новые движения: подключённый шар дышит, галочка рисует себя сама, слово состояния скользит между своими значениями, а неверный пароль встряхивает поле.';

  @override
  String get wn41AboutFixed =>
      'Страница «О приложении» выровнялась: две страницы рядом, каждая подсказка на своей строке, без сжатия.';

  @override
  String get wn41HapticFixed =>
      'Настройка вибрации снова слушается: включение и выключение каждого подключения следует ей, а не только ползунку.';

  @override
  String get copyIp => 'Копировать IP';

  @override
  String get wn42Fonts =>
      'Каждый язык читается шрифтами самого приложения: Noto Sans для двух китайских и бенгальского, Inter для латиницы и кириллицы — ни один язык больше не зависит от шрифтов телефона.';

  @override
  String get wn42Sounds =>
      'Звуки приложения теперь настоящие: мягкое касание в каждом разделе, две ноты для переключателей, восходящая и нисходящая нота при включении и выключении подключения, звонок для блокировки — звуковой переключатель управляет всеми.';

  @override
  String get wn42AboutFixed =>
      'Страница «О приложении» центрирует логотип, имя и примечание, а контактные адреса остаются целыми на одной строке при любой ширине телефона.';

  @override
  String get wn42Gaming =>
      'Игровой профиль теперь настоящий: страница серверов заново измеряет задержки каждые полминуты и выделяет самый быстрый акцентом.';

  @override
  String get avatarPhoto => 'Своя фотография';

  @override
  String get avatarPhotoFailed => 'Это изображение не удалось использовать';

  @override
  String get tlsFragmentAuto => 'Авто';

  @override
  String get tlsFragmentAutoHint =>
      'Сначала целое hello; сеть, что режет TLS без конца, сама режет имя на полчаса';

  @override
  String get accentDesign => 'Собственный свет оформления';

  @override
  String get wn45Designs =>
      'Четыре новых облика главной — Огни, Неон, Закат и Шалфей — каждый одевает все страницы в свою палитру';

  @override
  String get wn45HelloAuto =>
      'Разделитель TLS научился: сеть, что убивает рукопожатие без конца, сама режет имя — и туннель проходит';

  @override
  String get wn45RelayRace =>
      'Восстановление реле теперь проверяет три края разом, и фильтрованная сеть быстрее находит дорогу';

  @override
  String get wn45AccentFixed =>
      'Выбор цвета снова освещает приложение — его цвет переставал доходить до страниц';

  @override
  String get wn45WhatsNewFixed =>
      'Страница «Что нового» вновь показывает свои слова — она открывалась пустой';

  @override
  String get wn46Designs =>
      'Два новых облика из эталонных дизайнов: карточка статуса iOS у эфира и градиентная сфера у зеда — каждый одевает всё приложение целиком, а четыре прежних облика ушли.';

  @override
  String get wn46Sounds =>
      'У звуков появился профессиональный набор: волна для начинающегося подключения, аккорд когда туннель встал, нисходящая мелодия когда он лёг и глухая нота для закрытого пути — один голос за раз.';

  @override
  String get wn47Designs =>
      'Два образа-эталона теперь одевают всё приложение — каждую страницу, а не только главную: эфир носит iOS-структуру первого эталона (изогнутая планка с выемкой, сгруппированные таблицы, цветные значки, собственные цвета состояния системы), а зед — выразительную структуру второго (плавучий док, очень круглые карточки, перетаскиваемые пузыри инструментов).';

  @override
  String get wn47Fixes =>
      'Строка настроек, которая выходила за края на узких экранах, теперь читается до конца.';

  @override
  String get wn48Bars =>
      'Нижние панели обоих дизайнов встали на свои места: синий круг эфира отдыхает в вырезе своей вкладки, а круг зеда больше не накрывает имя под ним.';

  @override
  String get wn48Fit =>
      'Домашние страницы снова умещаются на своих экранах: карточка эфира дочитывает Disconnected до конца, сфера зеда делает шаг вниз, когда страница тесна, и пока подключение идёт, ни дорожка не просит сдвинуть для подключения, ни подсказка не говорит об отключении разом.';

  @override
  String get wn48Wheel =>
      'Колесо флагов растворяет карточку прежде, чем край экрана разрежет её, рекомендуемое место носит знак Mozilla в читаемом размере, а южный край плоской карты тает в страницу, не обрываясь линией.';

  @override
  String get wn49States =>
      'Оба эталонных оформления носят детали, с которыми были нарисованы: карточка aether показывает скорости сессии, как у AetherST, её кнопка питания дышит свечением эталона и проседает под пальцем, а капля zed перетекает между своими формами, пока её центр сменяется крест-растворением.';

  @override
  String get wn49Words =>
      'У «Подключения» теперь есть слово везде: пока туннель строится, дорожка переключателя несёт «Подключение…», знак ручки тает между своими состояниями, и дорожка дышит ритмом самого соединения — ничего не исчезает из-под пальца.';

  @override
  String get wn49Sooner =>
      'Движок подключения снова оригинальный: пул ретрансляторов, запасные маршруты и их память, и страж повторных запросов несут туннель — поднимается раньше и держится.';

  @override
  String get wn49Mark =>
      'Рекомендуемое место носит настоящую метку Mozilla VPN, а кнопки обновления — собственный глиф обновления.';

  @override
  String get wn50Notch =>
      'Одежда обоих дизайнов выходит из беспорядка, который она хранила: планка с выемкой aether читает центр самого круга, имя выбранной вкладки носит чернила страницы в обоих образах, а свечение круга остаётся у круга и больше не смывает имя.';

  @override
  String get wn50Cards =>
      'Дом зеда складывает свои скорости в бенто: карточка скоростей встаёт в две ячейки бенто и строку сессии, последние карточки страницы освобождают место дока, и ничто не остаётся наполовину под доком, когда страница долистывается до конца.';

  @override
  String get wn50Veil =>
      'Полоса состояния носит свою вуаль: содержимое тает под часами вместо того чтобы сталкиваться с ними, открытые страницы зеда больше не начинаются под часами, а его плавающие инструменты держатся подальше от места дока.';

  @override
  String get wn50Ping =>
      'Плашка пинга aether снова измеряет по касанию, как отвечает плашка самого эталона.';

  @override
  String get tapToChangeServer => 'Нажмите, чтобы сменить сервер';

  @override
  String get wn51Smooth =>
      'Колесо и лента флагов движутся, как должно двигаться колесо: перетаскивание и смена страны теперь едут в композиторе — ничто не перестраивается и ни одно свечение не перерисовывается, пока флаги крутятся, поэтому колесо вращается плавно и страница скользит вместе с ним.';

  @override
  String get wn51Zed =>
      'Дом зеда носит структуру самого эталона: две карточки скоростей стоят под маркой (в покое — на своих нулях, когда туннель отдыхает), слово состояния приходит большим лицом display под каплей, а место живёт на яркой карточке сервера над доком — маленькая плашка и повторяющееся имя ушли.';

  @override
  String get wn51Aether =>
      'Дом эфира говорит место один раз: повторяющаяся строка имени на ленте отдыхает, карточка состояния и кнопка питания держат свои места, и страница читается как один чистый столбец.';

  @override
  String get wn51Veil =>
      'Вуаль часов выросла на дыхание и держит свой цвет через всю полосу часов: содержимое, скользящее под ней, тает целиком, и его слова больше не встречаются с часами.';

  @override
  String get wn52Speed =>
      'Туннель снова бежит на собственной скорости сети: интерфейс VPN говорит размером пакета линии (MTU 1500) вместо раздутого — загрузки возвращают себе полную скорость, звонки остаются ровными, особенно на мобильном интернете.';

  @override
  String get wn52Smart =>
      '«Самое быстрое место» и рекомендуемый сервис снова выбирают честно: при каждом запуске места измеряются заново и берётся лучшее из нынешних — вместо того чтобы молча ехать на выбранном прежде.';

  @override
  String get wn52Motion =>
      'Тридцать новых анимаций по всему приложению: каждая страница и карточка приземляется мягко, нажатые плитки проседают и возвращаются, точка подключения дышит, открытые страницы плавно въезжают — всё замирает, когда система просит меньше движения.';

  @override
  String get wn52Pages =>
      'Открытые страницы приезжают мягким скольжением, заголовок — со своего края; при сохранении настройки по разделу бежит тихая линия.';

  @override
  String get wn56Button =>
      'Ползунок подключения держит своё слово всю дорогу — больше нет пустого мгновения между «подключением» и «подключено»: слово теперь плавно переходит между своими состояниями, и рабочее приглушение приходит мягко.';

  @override
  String get wn56Capsule =>
      'Дом колеса говорит каждое состояние один раз: повторное слово состояния над ползунком ушло — несёт его сама дорожка, и страница читается на строку спокойнее.';

  @override
  String get wn56Door =>
      'У теста скорости свой вход на главном экране: одна строка, одно касание — и измерение открыто, даже до первого подключения, не только пока несёт туннель.';

  @override
  String get wn56Wheel =>
      'Колесо флагов скользит: один бросок приносит одну страну, и посадка устраивается на место вместо стука — тяга читается тяжёлой и ровной, как у хорошего регулятора.';

  @override
  String get designGazette => 'Газета';

  @override
  String get designGazetteDesc =>
      'Передовица: шапка, колонки с линейками и чернильный штамп — спокойствие газеты, из бумаги и чернил';

  @override
  String get speedTestSizesTitle => 'Размер теста';

  @override
  String get wn61Gta =>
      'Дизайн GTA: HUD самой игры — колесо оружия для флагов, зелёный радарный туннель, янтарные панели, тяжёлый шрифт и его собственный звук';

  @override
  String get wn61Sound =>
      'Тик колеса: каждое гнездо, которое проходит диск, отвечает и в ухе';

  @override
  String get wn62Wheel =>
      'Колесо оружия пересобрано: сектора держат шаг игры при любом числе стран, выбранный сектор несёт подсвеченный клин колеса, а рывок бросает диск';

  @override
  String get wn62Map =>
      'Карта дома теперь носит цвета каждого дизайна — вода, суша и сетка следуют за дизайном страницы';

  @override
  String get wn62HudMap =>
      'Собственная карта дизайна GTA: HUD-плита игры — глубокая вода, неоновый берег, янтарная сетка радара и развёртка, идущая по миру, пока туннель работает';

  @override
  String get wn62Aether =>
      'Кнопка питания дизайна Aether пересобрана: диск стоит в тонком кольце, дуга соединения идёт по кольцу, а шлифованная грань ловит свет';

  @override
  String get wn62Gta =>
      'Панель подключения GTA отвечает руке — вся панель чуть проседает при нажатии, а знак питания отходит, пока идёт соединение';

  @override
  String get speedTestSizeLight => 'Лёгкий';

  @override
  String get speedTestSizeStandard => 'Обычный';

  @override
  String get speedTestSizeFull => 'Полный';

  @override
  String get speedTestJitter => 'Джиттер';

  @override
  String gazetteEdition(int n) {
    return '№ $n';
  }

  @override
  String get gazetteBulletin => 'Бюллетень безопасности';

  @override
  String get gazetteLiveWire => 'Прямая лента';

  @override
  String get wn56Speed =>
      'Тест скорости снова жив: каждое направление меряет на своём соединении и говорит на простом HTTP/1.1, отправка больше не умирает при закрытии окна загрузки — а панель добавляет задержку пути, джиттер и выбор размера.';

  @override
  String get wn56Gazette =>
      'Новый вид дома: газета — передовица с шапкой, колонками с линейками, бегущей строкой и чернильным штампом, который впечатывается, когда туннель держит.';

  @override
  String get designIos => 'iOS';

  @override
  String get designIosDesc =>
      'Стиль системы: сгруппированные таблицы, волосок панели вкладок, карточка состояния и кнопка-капсула — ясность голосом системы';

  @override
  String get gazetteSection => 'РУБРИКА';

  @override
  String get wn58Lock =>
      'Замок на кнопке хранит свой цвет, когда туннель держит: знак теперь читает поверхность под собой — тёмный на светлой кнопке, белый на тёмной — иконка больше не тонет.';

  @override
  String get wn58Enter =>
      'Секция соединения дышит: числа проявляются и поднимаются, пока под ними отводится место, и так же уходят — карточки больше не появляются рывком между двумя кадрами.';

  @override
  String get wn58Speed =>
      'Тест скорости бежит легче: панель перерисовывается не чаще десяти раз в секунду, стрелка хода идёт короткой прямой, а лица перетекают друг в друга вместо рывка.';

  @override
  String get wn58Ios =>
      'Новый дизайн: iOS — стиль самой системы, от сгруппированных таблиц и волоска панели вкладок до карточки состояния с кнопкой-капсулой. Каждая страница, карточка, диалог и значок голосом системы, в обоих режимах.';

  @override
  String get wn58Pixel =>
      'Новый дизайн: Pixel — стиль Material You, тональные поверхности, большие заполненные карточки, панель с пилюлей-индикатором и крупные заголовки. Каждая страница, карточка, диалог и значок голосом самого Android, в обоих режимах.';

  @override
  String get wn58Paper =>
      'Газета теперь целая газета: своя полоса разделов с типографским маркером и подчёркиванием, заголовок раздела для каждой открытой страницы и разлинованный бумажный блок для каждой группы настроек — типографские линейки дошли до всего приложения.';

  @override
  String get wn59Flags =>
      'Флаги носят срез каждого дизайна: круглая медаль в iOS и aether, скьюэрл в zed, линейная пластина в gazette, большие мягкие углы pixel — колесо, лента и малый флаг каждой строки следуют им.';

  @override
  String get wn59Map =>
      'Карта мира нарисована чернилами своего дизайна: тёплый коричневый бумаги в gazette, серый фиолетовой ночи в zed, тональный сине-серый в pixel — мир каждого дизайна принадлежит его странице.';

  @override
  String get wn59Buttons =>
      'Кнопки подключения говорят голосом своего дизайна: большая тональная пилюля Material You в pixel, дышащая капсула iOS, пока связь устанавливается, и вход карточек каждой страницы в его собственном движении.';

  @override
  String get wn59Scroll =>
      'Колёса и ленты прокручиваются физикой своего дизайна: отскок системы, быстрая остановка Material и вес бумаги, умирающий на сгибе.';

  @override
  String get flagAllPlaces => 'Все места';

  @override
  String get gazetteRegions => 'Направления';

  @override
  String get wn60Flags =>
      'Каждый дизайн теперь показывает страны по-своему: доска плиток бенто, фильтр-чипы пикселя, капсульные варианты эфира, колода медалей iOS, постраничная доска зед и печатный указатель направлений газеты — колесо сохраняет своё колесо.';

  @override
  String get wn60Bento =>
      'Дизайн бенто стоит целиком: своя тёплая палитра фарфора и угля, мандариновый свет, док плиток, сквиркл-заголовки страниц, тонированные карточки и доска флагов — каждая страница, в обоих режимах.';

  @override
  String get wn60Spacing =>
      'Главные страницы идут в одном ритме: мёртвые полосы между разделами ушли, закрывающие карточки заполняют свои ряды, и каждый зазор дышит тем шагом, который хранит дизайн.';

  @override
  String get wn63Retired =>
      'Дизайны aether и zed вышли на пенсию: их пользователи переходят к дизайнам, носящим их структуру — таблицы aether к iOS, бенто zed к Bento';

  @override
  String get wn63Map =>
      'Карта GTA читается как карта самой игры: каждая граница как дорога, янтарная метка на каждой стране-сервере, выбранное место как путевая точка со своим лучом и именем на табличке, компас в углу';

  @override
  String get wn63Servers =>
      'Страница серверов носит список каждого дизайна — сгруппированная таблица iOS, разлинованный указатель газеты, слоты HUD GTA, тональные карточки pixel, доска bento';

  @override
  String get wn63Accounts =>
      'Страница аккаунтов тоже носит дизайн: карточки в собственном скруглении дизайна, кнопка добавления голосом дизайна, заголовки диалогов лицом дисплея, поля в рамке дизайна';

  @override
  String get wn63Wheel =>
      'Колесо оружия перестроено по мерке игры: полный круг линий-разделителей, двухслойный освещённый сектор, дуга счётчика, прыжок открытия и собственный пульс выбора';

  @override
  String get wn63Ios =>
      'Дизайн iOS стоит полнее: смыв состояния на карточке статуса, точки страниц колоды медалей, тик каждого щелчка';

  @override
  String get wn64Wheel =>
      'Медали колеса GTA теперь сидят внутри диска — двенадцать мест в собственном ритме игры, ни одной медали на ободе и за краем экрана, и ни одна не касается соседней';

  @override
  String get wn64Glass =>
      'Колесо носит стекло игры: мир мягко тает под циферблатом, пластина чуть прозрачна, и её блеск собран сверху';

  @override
  String get wn64Groups =>
      'Группы самого домашнего экрана iOS: таблица сессии — адрес туннеля одним касанием в буфер обмена — и быстрые действия: тест скорости, настройки соединения, аккаунты';

  @override
  String get wn64Headers =>
      'Заголовок каждой страницы снова тянется на всю страницу — стрелка назад стоит у края, а не в середине экрана';

  @override
  String get wn64Pill =>
      'Надпись таблетки Material You держит свой воздух внутри скруглённых концов';

  @override
  String get wn64Map =>
      'Границы карты GTA вернулись к своему первому наряду — берег хранит свой неон, суша — тонкую чернильную кромку';

  @override
  String get wn64Name =>
      'Дизайн Pixel откликается на собственное имя: Material You';

  @override
  String get wn65Gone =>
      'Дизайн GTA ушёл: его дом, его страницы, его палитра — остаются пять дизайнов, а файл настроек, который всё ещё называет его, попадает на колесо';

  @override
  String get wn65Tight =>
      'Главная стала плотнее в каждом дизайне: голые полосы, которые остаток экрана открывал между карточками, исчезли — колесо, плитки, газета, медали и чипы идут друг за другом на расстоянии вдоха, а страница прокручивается там, где раньше растягивалась';

  @override
  String get wn65Radar =>
      'Карта, которую нёс дизайн GTA, теперь стоит под своим именем: радар — та же глубокая вода, янтарная сетка и развёртка, уже под собственным именем в выборщике карт';

  @override
  String get wn67Port =>
      'Настройка порта подключения уходит: серверы отвечают только на порту, который даёт им сам список серверов — навязанный порт закрывал все подключения, и конфигурация, что ещё носит его, сбрасывает его при первом запуске';

  @override
  String get wn67Back =>
      'Подключение снова на своём месте — всё остальное стоит там, где оставил 1.0.65: пять дизайнов, карта-радар и устойчивый туннель';

  @override
  String get designUr => 'URnetwork';

  @override
  String get designUrDesc =>
      'Облик URnetwork: круглая кнопка подключения, карточка локации и выдвижная панель живой статистики';

  @override
  String get urConnect => 'Подключить';

  @override
  String get urDisconnect => 'Отключить';

  @override
  String get urChangeLocation => 'Сменить';

  @override
  String get urStatsTitle => 'Статистика в реальном времени';

  @override
  String get urStatsHint => 'Потяните вверх';

  @override
  String get urSpeedUp => 'Отдача';

  @override
  String get urSpeedDown => 'Приём';

  @override
  String get urSessionTime => 'В сети';

  @override
  String get urSessionData => 'Данные сеанса';

  @override
  String get urExitLocation => 'Точка выхода';

  @override
  String get urLastTest => 'Последний тест';

  @override
  String get urNoData => 'Данных пока нет';

  @override
  String get wn68Ur =>
      'Дизайн URnetwork входит в выбор: круглая кнопка подключения, чьи точки собираются с приходом туннеля, карточка локации и широкая «Подключить» — выберите его в «Оформлении»';

  @override
  String get wn68Stats =>
      'Потяните вверх нижний край главной страницы: живые скорости, график сеанса, точка выхода, IP и последний тест — ничего, чего ядро уже не сообщает';

  @override
  String get wn68Toast =>
      'Плавающие заметки отказываются от размытия: на один тяжёлый эффект меньше в каждом уведомлении, слабые телефоны сохраняют кадры';

  @override
  String get changeUi => 'Сменить интерфейс';

  @override
  String get urReadyToConnect => 'Готов к подключению';

  @override
  String get urConnectFailed => 'Не удалось подключиться';

  @override
  String get wn69Ur =>
      'Экран URnetwork перенесён как есть: квадратное лицо подключения со ступенчатыми углами, пульс «Коснитесь для подключения», сетка провайдеров, пока туннель строится, и цветные поля, которые опускаются, когда он держится';

  @override
  String get wn69Stats =>
      'Панель сохраняет геометрию оригинала: строка локации и «Подключить» на краю, а под сгибом — живые скорости, цифры сеанса, точка выхода и последний тест';

  @override
  String get urSectionGeneral => 'Общее';

  @override
  String get urSectionConnections => 'Подключения';

  @override
  String get urSectionAppearance => 'Оформление';

  @override
  String get urSectionAbout => 'О программе';

  @override
  String get urBatterySaverNote =>
      'Успокаивает движение главной страницы, пока есть подключение.';

  @override
  String get urUsageTitle => 'Трафик сеанса';

  @override
  String get urUsageTotal => 'Всего';

  @override
  String get urWhatsNew => 'Что нового';

  @override
  String get urAboutUpdates => 'Приложение и обновления';

  @override
  String get wn70UrNav =>
      'Навигация URnetwork присоединяется к оформлению: плавающая панель-морфинг, чья подсветка скользит между вкладками, неоновое свечение, пузыри и капсула — выберите вид в Настройки → Оформление';

  @override
  String get wn70UrCards =>
      'Экран настроек URnetwork: разделы и карточки, язык, стиль навигации и полоса трафика сеанса в выдвижной панели';

  @override
  String get urQuickTitle => 'Быстрые настройки';

  @override
  String get urShare => 'Раздача через hotspot';

  @override
  String get urShareDesc =>
      'Превратите этот телефон в шлюз: устройства его hotspot могут пользоваться VPN через него. Включите hotspot, подключите другое устройство и задайте его прокси на адрес ниже.';

  @override
  String get urShareProxy => 'Адрес прокси';

  @override
  String get urShareCopied => 'Скопировано';

  @override
  String get urShareOpenHotspot => 'Открыть настройки hotspot';

  @override
  String get urShareOn => 'Раздача включена — прокси отвечает в hotspot.';

  @override
  String get urShareNeedsVpn =>
      'Сначала подключите VPN; раздаваемые устройства идут через его туннель.';

  @override
  String get urShareSteps =>
      '1. Включите hotspot телефона\n2. Подключите другое устройство к hotspot\n3. На нём откройте прокси сети Wi-Fi и выберите «Вручную»\n4. Введите адрес выше как сервер — тот же адрес отвечает и по SOCKS5';

  @override
  String get urShareNote =>
      'Работает, пока подключён VPN. Прокси ядра отвечает HTTP и SOCKS5 на одном порту; при выключении раздачи порт снова слушает только на самом устройстве.';

  @override
  String get wn71Nav =>
      'Навигация теперь — только классическая нижняя панель: морфирующая пилюля, неоновое свечение, пузыри и капсула уходят вместе со своим переключателем.';

  @override
  String get wn71Stats =>
      'Статистика панели говорит с точностью оригинала: график передачи зеркально отражён по центральной оси, пик каждого направления подписан на своём месте, каждая скорость читается как 2.50 KiB/s.';

  @override
  String get wn71Drawer =>
      'Вытяжная панель останавливается под навигацией и получает быстрые настройки: kill switch, скорость и флаг уведомления, маршрутизацию по приложениям и раздчу через hotspot.';

  @override
  String get wn71Share =>
      'Раздача через hotspot: превратите телефон в VPN-шлюз для устройств его hotspot — один переключатель открывает прокси, страница даёт адрес и шаги.';

  @override
  String get wn72Sheet =>
      'Чёрная полоса между выдвижной шторкой и нижней панелью ушла: шторка теперь доходит до панели, а карточка места стоит целиком на своём месте, не прячась за краем.';

  @override
  String get wn72Settings =>
      'Страница настроек теперь несёт все опции: строки защиты (аварийный выключатель и always-on системы), подключение при включении телефона и автоустановку, единицу скорости, отключение в простое и лимит данных, диагностику, разделы сети и обхода, расход по приложениям и гид по батарее.';

  @override
  String get wn73Appearance =>
      'В настройках теперь есть раздел «Внешний вид»: дизайн главной страницы — классические раскладки и облик URnetwork, каждый в одном касании от другого —, режим темы, акцентный цвет, а также тип и стиль карты.';

  @override
  String get wn73Notifications =>
      'Свои переключатели уведомления тоже вошли в настройки: живая скорость в уведомлении и флаг страны рядом с названием.';

  @override
  String get publicEngine =>
      'Публичное подключение';

  @override
  String get publicEngineHint =>
      'Подключайтесь через свои серверы вместо реле Mozilla: добавьте ссылку на подписку или вставьте ссылки на серверы (ss, vmess, vless, trojan) и выберите одну.';

  @override
  String get pubEngineFirefox =>
      'Firefox';

  @override
  String get pubEnginePublic =>
      'Публичный';

  @override
  String get pubServersEmpty =>
      'Серверов пока нет: добавьте подписку или вставьте ссылки.';

  @override
  String get pubAddSubscription =>
      'Добавить подписку';

  @override
  String get pubPasteLinks =>
      'Вставить ссылки';

  @override
  String get pubPingAll =>
      'Проверить все';

  @override
  String get pubProbe =>
      'Проверить подключение';

  @override
  String get pubProbePass =>
      'Трафик проходит через сервер.';

  @override
  String get pubAdd =>
      'Добавить';

  @override
  String get pubImportHint =>
      'Одна ссылка в строке: ss://… vmess://… vless://… trojan://…';

  @override
  String get pubSubscriptionUrl =>
      'https://example.com/subscription';

  @override
  String get pubDeleteServer =>
      'Удалить этот сервер';

  @override
  String get pubDown =>
      'недоступен';

  @override
  String get xrayTitle =>
      'X-ray';

  @override
  String get xrayEntryHint =>
      'Отдельная страница публичного подключения: источник по умолчанию готов — добавьте свои подписки или ссылки, проверьте серверы и выберите самый быстрый.';

  @override
  String get engineFirefoxNote =>
      'Соединение теперь идёт через «Общий» движок; параметры этого раздела настраивают только подключение Firefox и на общий движок не влияют.';

  @override
  String get urTransports => 'Транспорты';

  @override
  String get urTransportUnused => 'Не используется';

  @override
  String get urIpFamilyDual => 'Двустек';

  @override
  String get urIpFamilyV4 => 'IPv4';

  @override
  String get urIpFamilyV6 => 'IPv6';

  @override
  String get urSplitStarter => '0 раздельных приложений';

  @override
  String urSplitRulesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правил разделения',
      one: '1 правило разделения',
    );
    return '$_temp0';
  }

  @override
  String get urStatsLocal => 'Локальная статистика';

  @override
  String get urDirectTraffic => 'Прямой трафик';

  @override
  String get urDnsCard => 'Свой DNS';

  @override
  String get urDnsRowDoh => 'DNS over HTTPS';

  @override
  String get urDnsRowDot => 'DNS over TLS';

  @override
  String get urDnsRowPlain => 'Незашифрованный DNS';

  @override
  String get urDnsRowLocal => 'Локальный DNS';

  @override
  String get urOn => 'Вкл';

  @override
  String get urOff => 'Выкл';

  @override
  String get urDnsAdguard => 'AdGuard (блокировка рекламы)';

  @override
  String get urDnsBlocker => 'Блокировщик рекламы и трекеров';

  @override
  String get urDnsBlockerNote =>
      'Сверяет каждое имя со списком блокировки, рядом с любым выбором DNS.';

  @override
  String get wn74 =>
      'Шторка несёт секции статистики оригинала: полосу транспортов и семейства адресов под живым графиком, строку раздельных приложений, карточку локального трафика и карточку своего DNS с собственной страницей — пресеты, ручной список и блокировщик рекламы.';

  @override
  String get urNotConnectedMap => 'Нет подключения';

  @override
  String get urProfile => 'Аккаунт';

  @override
  String get urUsageUsed => 'Использовано';

  @override
  String get urUsageAvailable => 'Доступно';

  @override
  String get wn75 =>
      'Дизайн ur становится собственным лицом приложения: плавающая стеклянная капсула ведёт навигацию по умолчанию, рядом в настройках — скользящая капсула и классическая панель; глобус поворачивается к стране, где стоит туннель; ящик носит аккаунт с его шкалой расхода; и текст каждой карточки читается целиком — больше никаких обрезанных слов.';

  @override
  String get wn76Mark =>
      'Новый знак приложения: пиксельный глобус — мир на квадратной сетке, как рисует его стиль ur, с синим пикселем там, где стоит туннель — на иконке запуска, значках рабочего стола и странице «О программе».';

  @override
  String get wn76Nav =>
      'Навигация возвращается к классической панели, чище прежнего: тонкая розовая чёрточка скользит под верхним краем панели к выбранной вкладке. Плавающие виды ушли — вместе со своей строкой настроек.';

  @override
  String get wn76Button =>
      'Кнопка подключения сохраняет форму и получает детали: проблеск света по верхнему краю заливки, мягкое свечение под ней, плавный переход между состояниями и живая зелёная точка у слова, пока туннель стоит.';

  @override
  String get wn77Mark =>
      'Собственная иконка приложения вернулась: логотип на её ночной плитке, где один выпуск стоял пиксельный глобус — на лаунчере, иконках рабочих столов и в документации.';

  @override
  String get wn77Notes =>
      'Записки приложения снова читаются как записки: знак в своём тихом диске, слова по центру шрифтом самого приложения, и ни подчёркивания, ни чужой гарнитуры не просачивается со страницы под ними.';

  @override
  String get wn77Button =>
      'Кнопка подключения отвечает в тот миг, когда туннель встал: больше не ждёт за подтверждающей проверкой. Путь, вернувшийся заблокированным, всё ещё говорит «подключение».';

  @override
  String get wn77Globe =>
      'Глобус теперь ведёт свою камеру к стране туннеля: маленькая подходит глубоко, широкая остаётся на месте, и камера отступает, когда туннель спит.';

  @override
  String get wn77Bar =>
      'Свет классической панели идёт за выбранной вкладкой: мягкий свет скользит за иконкой, и иконка поднимается в собственном свечении.';

  @override
  String get wn78Globe =>
      'Глобус снова сам собой: целый шар, страна туннеля под его точкой в кольце — ушло глубокое приближение, сплющившее его в карту.';

  @override
  String get wn78Sections =>
      'Каждый раздел домашней шторки приходит своим шагом: каждая карточка поднимается на своё место на такт позже той, что над ней.';

  @override
  String get wn78Servers =>
      'Страница серверов носит карточки самого дизайна: почти чёрные плитки с волосяной кромкой, выбранная страна в розовом кольце, и два автоматических выбора — чистыми векторными знаками.';

  @override
  String get wn78Notes =>
      'Плавающие заметки получили ещё два рисующих себя знака: догоняющие стрелки обновления и стрелка, что опускается в лоток сохранения.';

  @override
  String get wn78Nav =>
      'Свет панели дышит: сияние выбранного места вздувается и стихает, иконка отдаёт свой контур заливке, а розовый волос скользит на мягкой пружине.';

  @override
  String get urWifiGuard => 'Страж Wi-Fi';

  @override
  String get urWifiGuardDesc =>
      'Туннель следует за сетями самого телефона: сам подключается там, где вы разрешили, и отступает на сетях, которым доверяете.';

  @override
  String get urWifiGuardNow => 'Сеть сейчас';

  @override
  String get urWifiGuardNetCell => 'Мобильные данные';

  @override
  String get urWifiGuardHidden => 'Имя скрыто системой';

  @override
  String get urWifiGuardTunnelOn => 'Туннель включён';

  @override
  String get urWifiGuardTunnelOff => 'Туннель выключен';

  @override
  String get urWifiGuardWillConnect => 'Страж подключится здесь сам.';

  @override
  String get urWifiGuardOn => 'Туннель стоит здесь.';

  @override
  String get urWifiGuardLeaving => 'Страж выключит туннель здесь.';

  @override
  String get urWifiGuardStaysOff => 'Туннель держится в стороне от этой сети.';

  @override
  String get urWifiGuardIdle => 'Здесь ни одно правило ничего не просит.';

  @override
  String get urWifiGuardRules => 'Правила';

  @override
  String get urWifiRuleWifi => 'Подключаться на Wi-Fi';

  @override
  String get urWifiRuleWifiHint =>
      'Когда телефон входит в Wi-Fi, не помеченный доверенным, туннель поднимается сам.';

  @override
  String get urWifiRuleCell => 'Подключаться на мобильных данных';

  @override
  String get urWifiRuleCellHint =>
      'Когда телефон возвращается на мобильные данные, туннель поднимается сам.';

  @override
  String get urWifiRuleLeave => 'Отступать на доверенных сетях';

  @override
  String get urWifiRuleLeaveHint =>
      'На сети, помеченной ниже как доверенная, туннель отступает — дом есть дом.';

  @override
  String get urWifiGuardTrusted => 'Доверенные сети';

  @override
  String get urWifiGuardTrustedEmpty =>
      'Доверенных пока нет. Войдите в Wi-Fi, которому доверяете, и отметьте его здесь.';

  @override
  String get urWifiGuardAdd => 'Доверять этой сети';

  @override
  String get urWifiGuardLocation =>
      'Android прячет имя сети, пока нет разрешения на местоположение — стражу оно нужно, чтобы различать сети. Позиция никогда не читается.';

  @override
  String get urWifiGuardAllow => 'Разрешить местоположение';

  @override
  String get urWifiGuardNote =>
      'Страж слушает, пока приложение живо: с включённым туннелем он всегда на страже, с выключенным отвечает, пока приложение открыто или в недавних. Следующий запуск приложения применит правила к сети, в которой стоит телефон. Ручное выключение самим приложением полчаса держит правила подключения тихо на той же сети.';

  @override
  String get wn79Guard =>
      'Страж Wi-Fi: туннель следует за сетями самого телефона — сам подключается на не помеченном Wi-Fi, поднимается на мобильных данных по вашей просьбе и отступает на доверенных сетях.';

  @override
  String get wn79Nav =>
      'Панель мчит: волосок выбора покидает своё место кометой — розовая лента, что растягивается с дорогой и приземляется аккуратным волоском — домашняя вкладка несёт собственную точку туннеля (зелёная, пока сессия стоит, янтарная, пока в пути), и страницы теперь входят с той стороны, какую выбрал палец.';

  @override
  String get wn80Charts =>
      'Графики сессии снова движутся: окно отправки и приёма и график прямого трафика теперь идут вместе с секундами, хотя прежде застывали на первом кадре.';

  @override
  String get wn80Home =>
      'Главная читается легче и едет мягче: точка состояния дышит, пока связь устанавливается, живые скорости скользят между своими отметками, полоса квоты идёт к своему месту, у графиков — тающий залив и светящийся край, и каждая страница открывается одним мягким движением.';

  @override
  String get wn81Fixes =>
      'Гид по батарее и расход по приложениям теперь слышат возвращение: дайте разрешение, вернитесь — и страница скажет об этом сразу, без переоткрытия. Страница журнала говорит, когда ядра нет, вместо пустой коробки, хранит последние строки сеанса, и журналом можно поделиться целиком с телефона.';

  @override
  String get wn81Nav =>
      'Планка получила искру посадки: когда комета выбора касается выбранного места, маленькое кольцо с лучами раскрывается и тает. А в языках справа налево комета теперь садится под то место, которое палец и выбрал — волосина и свет там расходились.';

  @override
  String get wn81About =>
      'Страница «О программе» носит свою комнату: логотип дышит в кольце цвета темы, имя читается голосом дисплейного начертания, версия сидит плашкой, а заметка Play Protect стоит за собственным щитом.';

  @override
  String get wn81Font =>
      'Слова носят новый голос: Rubik, округлый начерк, несёт латинские языки и русский, а Lalezar — голос плаката — несёт персидские и арабские заголовки. Каждый язык по-прежнему читается целиком начерком, который приложение несёт с собой.';

  @override
  String get urShareFailed =>
      'Не удалось включить общий доступ — ядро не ответило. Подключите VPN и попробуйте снова.';

  @override
  String get urWifiGuardLocationOff =>
      'Разрешение есть, но службы определения местоположения системы выключены — Android скрывает имя сети Wi-Fi, пока они не включены. Включите определение местоположения и вернитесь.';

  @override
  String get urWifiGuardOpenLocation => 'Открыть настройки местоположения';

  @override
  String get wn82Fixes =>
      'Страница использования теперь стоит в самом списке системы: манифест объявляет разрешение на доступ к статистике, поэтому приложение появляется в «Приложениях с доступом к использованию», и переключатель наконец можно включить. Общий доступ через точку доступа и страж Wi-Fi говорят словами вместо текстов исключений, а страж открывает дверь к службам определения местоположения, когда имя сети прячется за ними. Страница использования теперь ведёт по шагам — стена ограниченных настроек Android для приложений, установленных не из магазина, получает собственное руководство из двух шагов, и двери системы на расстоянии касания. Заметки стража Wi-Fi читаются во всю ширину карточки, а не в сжатом столбце, кольцо выбора плавает между вкладками, а лист главного экрана держится от него на расстоянии, и страница «О приложении» носит по одной тихой карточке на каждую вещь.';

  @override
  String get wn82Improved =>
      'Страница «О приложении» носит раскладку самого создателя: логотип на его белой пластине — кольцо ореола исчезло — имя, плашка версии и заметка в одном чистом столбце. Навигация теперь парит: док над низом экрана, а выбранное место носит кольцо градиента самого приложения.';

  @override
  String get wn82Added =>
      'Светлый режим добирается до каждой страницы: день дизайна ur — это его ночь, перечитанная на бумаге: белые карточки на бледном фоне, тот же розовый и синий, углублённые ровно настолько, чтобы оставаться читаемыми. Выбор «Светлая» в настройках темы теперь делает то, что говорит.';

  @override
  String get urShareHint => 'Передайте туннель устройствам вашей точки доступа';

  @override
  String get urShareHotspotOn => 'Точка доступа включена';

  @override
  String get urShareHotspotOff => 'Точка доступа выключена';

  @override
  String get urShareNoAddress =>
      'Включите точку доступа — адрес появится здесь, как только она заработает';

  @override
  String get urSharePort => 'Порт';

  @override
  String get urShareQr => 'Наведите сюда камеру другого устройства';

  @override
  String get urShareCopySocks => 'Копировать как SOCKS5';

  @override
  String get urShareSend => 'Поделиться адресом';

  @override
  String get accountsGuideUnlimited =>
      'У аккаунтов Firefox сейчас безлимитный трафик.';

  @override
  String get delayFromLastTest => 'Из прошлой проверки';

  @override
  String get signInDns =>
      'DNS не ответил. Включите системный DNS в настройках или сбросьте настройки.';

  @override
  String get settingsNoMatch => 'Ничего не найдено';

  @override
  String get noLocationAnswered =>
      'Серверы заблокированы в этом интернете. Нажмите кнопку подключения на главной странице: приложение само найдёт путь в обход блокировки. Затем проверьте снова.';

  @override
  String get dataUsage => 'Расход трафика';

  @override
  String get usageYesterday => 'Вчера';

  @override
  String get usageNone => 'Пока ничего не израсходовано.';

  @override
  String get usageDown => 'Загрузка';

  @override
  String get usageUp => 'Отправка';

  @override
  String get usageVpn => 'Трафик VPN';

  @override
  String get usageDirect => 'Прямой трафик';

  @override
  String get usageReset => 'Сбросить расход трафика';

  @override
  String get usageResetTitle => 'Сбросить расход трафика';

  @override
  String get usageResetBody =>
      'Статистика расхода за все дни будет удалена без возможности восстановления.';

  @override
  String get usageResetConfirm => 'Сбросить';

  @override
  String get usageAll => 'Всё время';

  @override
  String usagePage(int page, int pages) {
    return 'Страница $page из $pages';
  }

  @override
  String get usageNewer => 'Более новые дни';

  @override
  String get usageOlder => 'Более старые дни';

  @override
  String delayProgress(int done, int total) {
    return 'Проверено $done из $total';
  }

  @override
  String get stopDelayTest => 'Остановить';

  @override
  String get showAppModeSwitch => 'Быстрое переключение режима VPN';

  @override
  String get autostartShowsWindow => 'Показывать окно приложения';

  @override
  String get monthlyData => 'Трафик';

  @override
  String get appClipboardImport => 'Импорт из буфера обмена';

  @override
  String get appClipboardExport => 'Экспорт в буфер обмена';

  @override
  String get appClipboardUnavailable =>
      'Не удалось получить доступ к буферу обмена.';

  @override
  String get appClipboardNoMatches =>
      'Имена пакетов в буфере обмена не совпадают ни с одним установленным приложением.';

  @override
  String get appClipboardMerge => 'Объединить';

  @override
  String get appClipboardReplace => 'Заменить';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Найдено совпадений среди установленных приложений: $count. Добавить их к текущему списку или заменить его?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано приложений: $count.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопировано имён пакетов: $count.',
    );
    return '$_temp0';
  }

  @override
  String get modeAllApps => 'Все приложения';

  @override
  String get modeAllAppsHint => 'Все приложения идут через VPN';

  @override
  String get modeSelectedApps => 'Выбранные приложения';

  @override
  String get modeSelectedAppsHint => 'Только выбранные приложения';

  @override
  String selectedAppsCount(String count) {
    return 'Выбранные приложения  $count';
  }

  @override
  String get autoSelectApps => 'Автовыбор иранских приложений';

  @override
  String get autoSelectTitle => 'Найдены иранские приложения';

  @override
  String get autoSelectExplain => 'Это похоже на иранские сервисы: известные имена, пакеты под иранским .ir и приложения с персидскими именами. Снимите отметку с ненужных.';

  @override
  String autoSelectConfirm(int count) {
    return 'Выбрать $count';
  }

  @override
  String get autoSelectNone => 'На этом телефоне иранских приложений не найдено';

  @override
  String autoSelectSelected(int count) {
    return 'Выбрано иранских приложений: $count';
  }

  @override
  String get wn241Bar => 'Полоса приложений на главной, как в исходном приложении: все приложения, выбранные и прокси; их число открывает их страницу.';

  @override
  String get wn241Auto => 'Автовыбор: иранские приложения находятся и выбираются одним касанием.';

  @override
  String get wn241Cards => 'Раскладка и появление карточек легче и чище во всех дизайнах; тексты несут свои слова целиком.';

  @override
  String get wn241Lag => 'Приложение ходит легче: ушли холостые опросы и перерисовки, что тянули его назад.';

  @override
  String get wn241Engine => 'Раздел общего движка ушёл; приложение ходит только через релей Mozilla.';

  @override
  String get allTrafficThroughVpn => 'Весь трафик телефона идёт через VPN.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Когда ваша сеть блокирует Mozilla, подключение идёт через WARP от Cloudflare.';

  @override
  String get warpUnavailable => 'WARP не входит в эту версию.';

  @override
  String get warpServer => 'Сервер WARP';

  @override
  String get warpSitesSee => 'Сайты видят';

  @override
  String get warpLog => 'Журнал WARP';

  @override
  String get warpHelped => 'Подключено через WARP';

  @override
  String get warpNetwork => 'Ваша сеть';

  @override
  String get warpTest => 'Проверить WARP';

  @override
  String get warpTesting => 'Проверка…';

  @override
  String get warpTestFailed => 'Не сработало';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Собственный выход WARP';

  @override
  String get warpLogCopy => 'Скопировать журнал';

  @override
  String get warpLogClear => 'Очистить журнал';

  @override
  String get warpPath => 'Путь подключения';

  @override
  String get warpOnlyWarnTitle => 'Использовать только WARP?';

  @override
  String get warpOnlyWarn =>
      'Mozilla не будет использоваться, все подключения пойдут через WARP. Вы уверены?';

  @override
  String get warpOnlyConfirm => 'Включить';

  @override
  String get failWarp => 'WARP ищет путь для подключения. Подождите.';

  @override
  String get upstreamProxyTest => 'Проверить';

  @override
  String get upstreamProxyWorks => 'Прокси работает';

  @override
  String get upstreamProxyNoAnswer =>
      'Через этот прокси ответ не пришёл. Проверьте адрес, порт и логин.';

  @override
  String get warpMode => 'Режим WARP';

  @override
  String get warpModeAuto => 'Автоматически';

  @override
  String get warpModeAutoHint =>
      'Сначала подключается к Mozilla напрямую, а если не выходит — через WARP.';

  @override
  String get warpModeAlways => 'Всегда через WARP';

  @override
  String get warpModeAlwaysHint =>
      'Подключение к Mozilla всегда идёт через WARP.';

  @override
  String get warpModeOnly => 'Только WARP';

  @override
  String get warpModeOnlyHint =>
      'Mozilla не используется, всё идёт через WARP.';

  @override
  String get warpModeOff => 'Выключено';

  @override
  String get warpModeOffHint => 'WARP не используется.';

  @override
  String get failWarpGaveUp =>
      'WARP не удалось подключиться. Попробуйте ещё раз.';

  @override
  String get resetSettings => 'Сбросить настройки';

  @override
  String get resetSettingsText =>
      'Вы уверены, что хотите вернуться к настройкам по умолчанию?';

  @override
  String get reset => 'Сбросить';

  @override
  String get resetSettingsDone => 'Настройки сброшены';

  @override

  @override

  @override
  String get profileTitle => 'Профиль подключения';

  @override
  String get profileCustom => 'Свой';

  @override
  String get profileStandard => 'Обычный';

  @override
  String get profileStandardHint => 'Собственные настройки приложения — всё сбалансировано';

  @override
  String get profileGaming => 'Игры';

  @override
  String get profileGamingHint => 'Живая задержка на главном экране, свежие пинги и включённый экран';

  @override
  String get profileStability => 'Максимальная стабильность';

  @override
  String get profileStabilityHint => 'Туннель переподключается сам, пинги остаются свежими';

  @override
  String get profileSaver => 'Экономия батареи';

  @override
  String get profileSaverHint => 'Анимации и пульсации снижаются, батарея живёт дольше';

  @override
  String get urSectionNotifications => 'Уведомления и отклик';

  @override
  String get urSectionSession => 'Сеанс';

  @override

  @override
  String get wn243Profiles => 'Профили подключения: обычный, игры, максимальная стабильность и экономия батареи — каждый набор в одно касание';

  @override

  @override
  String get wn243UrSections => 'Порядок в настройках: общие переключатели расходятся по разделам — уведомления и отклик, сеанс — переподключение встаёт к защите';

  @override
  String get wn244Pause => 'Пауза туннеля: 15 минут, 30 или час — соединение отключается и само возвращается, когда время истекает; перезапуск паузу не отменяет';

  @override
  String get wn244HeadsUp => 'Предупреждение о лимите: одна мягкая строка, когда сессия проходит 85% лимита — ещё есть время решить';

  @override
  String get wn244Map => 'Выбранная страна на карте читается по одной линии границы — флаг убран, под линией мягко дышит свечение цвета состояния';

  @override
  String get wn244Arrival => 'Свой свет соединения: слово ожидания несёт бегущее мерцание, подтверждённое соединение расходится кольцом из капсулы, а карточки дома отвечают нажатию пружиной';

  @override
  String get wn244Look => 'Вид «Экспрессивный» ушёл: он повторял Material You дизайна pixel, и его носители теперь носят pixel';

}
