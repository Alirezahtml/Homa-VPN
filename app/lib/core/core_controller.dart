import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../app_settings.dart';
import 'android_core.dart';
import 'core_api.dart';
import 'remote_flags.dart';
import 'models.dart';
import 'ports.dart';
import 'tun_service.dart';

/// Connects to the core, polls its status and accounts, and runs the
/// user's actions. It holds no VPN logic: every decision is the core's —
/// except the quiet caretaker ([_caretake]), which only follows the app's
/// own switches.
class CoreController extends ChangeNotifier {
  CoreController(
    this._connect, {
    this.pollInterval = const Duration(seconds: 2),
    this.moveStoppedCore,
    this.retryStoppedCore,
    this.turnOn,
    this.tunService,
    this.appSettings,
  });

  /// The app's own preferences; the caretaker reads its switches. Null in
  /// the tests that build a controller alone. (`settings` is the core's
  /// own settings read, so this one takes the app's name.)
  final AppSettings? appSettings;

  /// Installs and removes the TUN mode's service (Windows); null elsewhere.
  final TunService? tunService;

  /// The TUN service is being installed or removed: Windows may be showing
  /// its administrator prompt.
  bool installingTun = false;
  bool removingTun = false;

  /// Turns the proxy on or off where the app has a switch for the whole
  /// proxy (Android, which has no system proxy); null elsewhere.
  final Future<void> Function(bool on)? turnOn;

  /// Moves a core that could not start to another API port (it edits the
  /// core's config.json, since the core is not there to ask); null where
  /// the app does not start the core.
  final Future<void> Function(int port)? moveStoppedCore;

  /// Lets a core that stopped right after starting start again.
  final Future<void> Function()? retryStoppedCore;

  /// Opens a client; it throws [CoreUnavailable] while there is no core.
  final Future<CoreApi> Function() _connect;
  final Duration pollInterval;

  CoreApi? _api;
  Timer? _timer;

  /// A quick retry while the core is starting, so the app shows it as soon
  /// as its API answers rather than at the next poll.
  Timer? _quick;
  bool _polling = false;
  int _tick = 0;

  /// Failed reads in a row while the core answered before; the first one
  /// is retried at once instead of showing the core as lost.
  int _failures = 0;
  bool _disposed = false;

  CoreStatus? status;
  AccountList? accounts;

  /// Why the core cannot be reached; null while it answers.
  CoreUnavailable? unavailable;

  /// The system proxy mode, or the proxy's power, is being changed.
  bool switchingProxy = false;
  bool testing = false;

  /// The app is on the screen (main.dart): what it does for the user to see
  /// waits while it is not.
  bool onScreen = true;

  /// The latest connection test, ours or the core's automatic one.
  ConnectionTest? get lastTest => _test ?? status?.lastTest;
  ConnectionTest? _test;

  /// When the phone may test the connection again (_retestUnconfirmed).
  DateTime? _retestAt;

  /// The wait before the next unconfirmed test: it doubles from 5 seconds
  /// to a minute while tests keep failing, so an unreachable Mozilla is not
  /// asked for a pass every few seconds.
  Duration _retestDelay = _retestFirst;
  static const _retestFirst = Duration(seconds: 5);
  static const _retestMax = Duration(minutes: 1);

  /// What the last poll showed of the connection: a new one (the proxy
  /// started again, the network changed, the phase came back to running)
  /// is tested soon again, not after an old backoff.
  String? _seenConnection;

  /// The last log entry the logs page had read when it was cleared, and
  /// when: the page starts after that entry and leaves out anything logged
  /// before the moment, for as long as the app runs.
  int logsClearedAfter = 0;
  DateTime? logsClearedAt;

  /// The last connection the Connections tab listed when it was cleared:
  /// it lists only later ones, for as long as the app runs.
  int connectionsClearedAfter = 0;

  /// Accounts with an action in progress.
  final Set<String> busyAccounts = {};

  /// Whether the session has walked past 85% of the data limit: the
  /// home page's own heads-up — one soft row that says the session is
  /// close to the stop, while there is still time to decide. It clears
  /// with the session (a new connection, the limit off, the stop itself).
  bool dataLimitNearly = false;

  /// The share of the data limit the session has carried, as a whole
  /// percent — the heads-up row reads it while [dataLimitNearly] stands.
  int dataLimitPercent = 0;

  /// Why the caretaker ended the session by itself: '' (it never did),
  /// 'idle' (no traffic moved for the idle wait) or 'data' (the session
  /// reached the data limit). The home page says it in the user's words;
  /// the user's next connect clears it.
  String autoStopReason = '';

  /// The pause, the home page's own hold: the tunnel hangs up for the
  /// window the user picked (15/30/60 minutes) and comes back when the
  /// window ends. The window lives in the app's settings (so it survives
  /// a restart), and its copy rides to the service (the boot's own
  /// connect reads it, so a paused phone does not reconnect at boot).
  /// The user's own power-off clears it — a hand that says off wins.
  Timer? _pause;

  /// The pause's deadline from the settings, or null when none stands.
  DateTime? get pauseEnd {
    final s = appSettings;
    if (s == null || s.pauseUntil.isEmpty) return null;
    return DateTime.tryParse(s.pauseUntil);
  }

  /// Whether the pause window is running now.
  bool get paused {
    final end = pauseEnd;
    return end != null && end.isAfter(DateTime.now());
  }

  /// Whether the last poll had the connection on (the caretaker's drop
  /// detector needs the poll before the drop).
  bool _wasOn = false;

  /// When the user last turned the power off by hand: the caretaker never
  /// puts the connection back behind their back.
  DateTime? _userOffAt;

  /// When the session last moved traffic, and the counters it started at,
  /// for the idle wait and the data limit.
  DateTime _lastMove = DateTime.now();
  int _baseUp = 0;
  int _baseDown = 0;
  String? _sessionKey;
  Timer? _reconnect;

  CoreApi? get api => _api;
  bool get connected => _api != null && unavailable == null;

  void start() {
    _timer ??= Timer.periodic(pollInterval, (_) => refresh());
    // A pause that outlived the app keeps its word: the window still
    // running schedules its own resume, and one already past is over.
    final end = pauseEnd;
    if (end != null) _armPause(end);
    refresh();
  }

  /// Reads the status, and the accounts every third tick (the core reads
  /// them from disk). [accountsToo] reads them now.
  Future<void> refresh({bool accountsToo = false}) async {
    if (_polling || _disposed) return;
    _polling = true;
    try {
      final api = _api ??= await _connect();
      // Flags the app does not carry come from this core.
      RemoteFlags.use(api);
      final next = await api.status();
      final readAccounts = accountsToo || accounts == null || _tick % 3 == 0;
      _tick++;
      status = next;
      _caretake(next);
      // The phone's VPN while on; the computer's proxy, which always runs,
      // in either mode.
      if (turnOn != null || next.systemProxySupported) {
        _retestUnconfirmed(next);
      }
      _refreshDelay(next);
      if (_test != null &&
          next.lastTest?.at != null &&
          _test!.at != null &&
          next.lastTest!.at!.isAfter(_test!.at!)) {
        _test = null;
      }
      if (readAccounts) accounts = await api.accounts();
      unavailable = null;
      _failures = 0;
    } on CoreUnavailable catch (e) {
      // One failed read while the core answered is tried again at once:
      // Android closes the app's open connections, the one to the core
      // included, when the phone's network goes away.
      if (unavailable == null && status != null && _failures == 0) {
        _failures++;
      } else {
        _lost(e);
      }
    } on CoreApiException catch (e) {
      // 401/403: the token changed (another core took the address); find
      // the core again. Other errors are passing.
      if (e.statusCode == 401 || e.statusCode == 403) {
        _lost(CoreUnavailable(CoreProblem.refused, e.message));
      }
    } finally {
      _polling = false;
      if (!_disposed) {
        notifyListeners();
        if ((unavailable?.problem == CoreProblem.starting || _failures > 0) &&
            _timer != null) {
          _quick?.cancel();
          _quick = Timer(const Duration(milliseconds: 250), refresh);
        }
      }
    }
  }

  void _lost(CoreUnavailable problem) {
    _failures = 0;
    _api?.close();
    _api = null;
    unavailable = problem;
  }

  /// The quiet caretaker, following only the app's own switches: it puts
  /// the phone's connection back up after an unexpected drop, and ends the
  /// session itself at the data limit or after the idle wait. The user's
  /// own power-off is never second-guessed, and a failed connect (the core
  /// has said why) is left alone — the app's connect flow owns that.
  void _caretake(CoreStatus next) {
    final s = appSettings;
    if (s == null || _disposed) return;
    final on = next.proxyOn;
    if (turnOn != null) {
      // The phone: a connection that dropped without the user asking goes
      // back up after a short wait, once — never while the pause holds
      // the tunnel down on purpose.
      if (!on &&
          _wasOn &&
          s.autoReconnect &&
          !paused &&
          !_recentUserOff() &&
          next.connectFailure.isEmpty) {
        _reconnect ??= Timer(const Duration(seconds: 3), () {
          _reconnect = null;
          final now = status;
          if (now != null &&
              !now.proxyOn &&
              s.autoReconnect &&
              now.connectFailure.isEmpty &&
              !_recentUserOff()) {
            unawaited(setOn(true));
          }
        });
      } else if (on || !s.autoReconnect) {
        _reconnect?.cancel();
        _reconnect = null;
      }
      _wasOn = on || next.connectPending;
    }
    // The session watch: per connection, from the first running poll.
    final running = on && next.state.phase == Phase.running;
    final key = next.proxy?.startedAt?.toIso8601String();
    if (running && key != _sessionKey) {
      _sessionKey = key;
      _baseUp = next.traffic?.up ?? 0;
      _baseDown = next.traffic?.down ?? 0;
      _lastMove = DateTime.now();
    }
    if (!running) {
      _sessionKey = null;
      dataLimitNearly = false;
      dataLimitPercent = 0;
      return;
    }
    final t = next.traffic;
    final session =
        math.max(0, (t?.up ?? 0) - _baseUp) +
        math.max(0, (t?.down ?? 0) - _baseDown);
    if ((t?.upRate ?? 0) + (t?.downRate ?? 0) > 2048) {
      _lastMove = DateTime.now();
    }
    // The heads-up first: 85% of the limit says the stop is close — one
    // soft row, before the stop itself comes and says the rest.
    final limitBytes = s.dataLimitMb * 1024 * 1024;
    dataLimitPercent = s.dataLimit
        ? ((session * 100) ~/ limitBytes).clamp(0, 100)
        : 0;
    dataLimitNearly = s.dataLimit && session * 100 >= limitBytes * 85;
    if (s.dataLimit && session >= limitBytes) {
      autoStopReason = 'data';
      unawaited(
        turnOn != null
            ? setOn(false, caretaker: true)
            : setSystemProxy('clear', caretaker: true),
      );
      return;
    }
    if (s.idleDisconnect &&
        DateTime.now().difference(_lastMove) >
            Duration(minutes: s.idleTimeoutMin)) {
      autoStopReason = 'idle';
      unawaited(
        turnOn != null
            ? setOn(false, caretaker: true)
            : setSystemProxy('clear', caretaker: true),
      );
    }
  }

  /// The user's own power-off in the last half minute: the caretaker does
  /// not put the connection back behind their back.
  bool _recentUserOff() =>
      _userOffAt != null &&
      DateTime.now().difference(_userOffAt!) < const Duration(seconds: 30);

  Future<void> runTest() => _act(() async {
    testing = true;
    notifyListeners();
    try {
      _test = await _require().test();
    } finally {
      testing = false;
      // Any test, the user's too, puts the next unconfirmed one off by the
      // current step, counted from its end: a slow failing test is not
      // followed by another at once.
      _retestAt = DateTime.now().add(
        _retestAt == null ? _retestFirst : _retestDelay ~/ 2,
      );
    }
  });

  Future<void> restartProxy() => _act(() => _require().restartProxy());

  /// Sets the system proxy mode: set (Windows uses the VPN) or clear. A
  /// caretaker clear ([caretaker]) keeps its own reason on the record.
  Future<void> setSystemProxy(String mode, {bool caretaker = false}) =>
      _act(() async {
        if (!caretaker) {
          if (mode != 'set') _userOffAt = DateTime.now();
          autoStopReason = '';
        }
        switchingProxy = true;
        notifyListeners();
        try {
          await _require().setSystemProxy(mode);
        } finally {
          switchingProxy = false;
        }
      });

  /// Installs the TUN service, with the system's administrator prompt;
  /// [prompt] is its reason on macOS.
  Future<TunServiceResult> installTunService({String? prompt}) =>
      _tunService(() => tunService!.install(prompt: prompt), installing: true);

  /// Removes the TUN service; [prompt] is the reason macOS' administrator
  /// prompt shows when the service does not run.
  Future<TunServiceResult> removeTunService({String? prompt}) => _tunService(
    () => tunService!.uninstall(prompt: prompt),
    installing: false,
  );

  Future<TunServiceResult> _tunService(
    Future<TunServiceResult> Function() run, {
    required bool installing,
  }) async {
    if (tunService == null) {
      return const TunServiceFailed('the TUN mode is not available here');
    }
    if (installing) {
      installingTun = true;
    } else {
      removingTun = true;
    }
    notifyListeners();
    try {
      return await run();
    } finally {
      installingTun = removingTun = false;
      if (!_disposed) {
        notifyListeners();
        unawaited(refresh());
      }
    }
  }

  /// Turns the proxy on or off ([turnOn] on the phone, the core's API on the
  /// computer) and waits, briefly, until the core reports it. A caretaker
  /// stop ([caretaker]) clears neither the user-off mark nor its own reason.
  Future<void> setOn(bool on, {bool caretaker = false}) => _act(() async {
    if (!caretaker) {
      if (!on) _userOffAt = DateTime.now();
      autoStopReason = '';
      // The user's own power-off ends the pause too: a hand that says
      // off wins over a hold that was waiting to connect again.
      if (!on) _endPause();
    }
    switchingProxy = true;
    notifyListeners();
    try {
      await (turnOn ?? _require().setPower)(on);
      final api = _require();
      for (var i = 0; i < 20; i++) {
        final next = await api.status();
        status = next;
        if (next.proxyOn == on || (on && next.connectFailure.isNotEmpty)) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 150));
      }
    } finally {
      switchingProxy = false;
    }
  });

  /// Pauses the tunnel for [d]: hangs up now (when it runs) and puts the
  /// connection back when the window ends. The window is kept in the app's
  /// settings and mirrored to the service, so both the app's own resumes
  /// and the phone's boot agree on it.
  Future<void> pauseFor(Duration d) async {
    final end = DateTime.now().add(d);
    _endPause(write: false);
    appSettings?.update(pauseUntil: end.toIso8601String());
    unawaited(AndroidPauseMirror.write(end));
    if (status?.proxyOn == true) {
      await setOn(false, caretaker: true);
    }
    _armPause(end);
    notifyListeners();
  }

  /// Ends the pause at once and puts the tunnel back up.
  Future<void> resumeNow() async {
    _endPause();
    if (status != null && !status!.proxyOn) {
      await setOn(true);
    }
    notifyListeners();
  }

  /// Schedules the auto-resume at [end]: when the window ends, the tunnel
  /// comes back, unless the user's own hand has already said off (which
  /// cleared the pause) or the tunnel is up again.
  void _armPause(DateTime end) {
    _pause?.cancel();
    final wait = end.difference(DateTime.now());
    if (wait <= Duration.zero) {
      _endPause();
      return;
    }
    _pause = Timer(wait, () {
      _pause = null;
      appSettings?.update(pauseUntil: '');
      unawaited(AndroidPauseMirror.write(null));
      if (!(status?.proxyOn ?? false)) {
        unawaited(setOn(true));
      }
      notifyListeners();
    });
  }

  /// Clears the pause record — settings, mirror, timer — so nothing
  /// resumes behind the user's back. [write] keeps the settings write
  /// off while [pauseFor] lays its own window down.
  void _endPause({bool write = true}) {
    _pause?.cancel();
    _pause = null;
    if (write && (appSettings?.pauseUntil.isNotEmpty ?? false)) {
      appSettings?.update(pauseUntil: '');
      unawaited(AndroidPauseMirror.write(null));
    }
  }

  /// The user is looking (the app came to the front): the core tries the
  /// next connection at once instead of waiting after a failure. At most
  /// every few seconds.
  Future<void> retryNow() async {
    _cameToFront = true;
    final now = DateTime.now();
    if (_retriedAt != null && now.difference(_retriedAt!) < _retryGap) return;
    _retriedAt = now;
    try {
      await _api?.retry();
    } on Exception {
      // Not answering: the next poll says so.
    }
  }

  DateTime? _retriedAt;
  static const _retryGap = Duration(seconds: 5);

  /// Turns the proxy on by itself, for an app started with the computer.
  Future<void> autoConnect() => _act(() => _require().autoConnect());

  /// Starts downloading [version] of the app (the Windows app's core).
  Future<void> downloadUpdate(String version, {Map<String, Object?>? source}) =>
      _act(() => _require().downloadUpdate(version, source: source));

  /// Installs the downloaded [version]; the app ([pid]) quits once this
  /// returns, and starts again with [args].
  Future<void> installUpdate(String version, int pid, List<String> args) =>
      _act(() => _require().installUpdate(version, pid, args));

  /// The core's config.json as raw JSON.
  Future<Map<String, Object?>> settings() => _require().settings();

  /// Changes the core's config: [edit] changes the raw JSON in place.
  Future<void> editSettings(void Function(Map<String, Object?> config) edit) =>
      _act(() async {
        final api = _require();
        final config = await api.settings();
        edit(config);
        await api.saveSettings(config);
      });

  Future<void> openFolder() => _act(() => _require().openFolder());

  /// A fresh sign-in link to the web dashboard.
  Future<Uri> dashboardLink() => _require().loginLink();

  /// Tries the core again at once, also one that stopped right after
  /// starting.
  Future<void> retry() async {
    await retryStoppedCore?.call();
    await refresh(accountsToo: true);
  }

  /// Moves the core's API to [port]: through the core while it runs, or in
  /// its config.json when it could not start.
  Future<void> setAppPort(int port) async {
    if (_api != null) {
      await editSettings((config) {
        final dashboard = config['dashboard'];
        if (dashboard is Map<String, Object?>) {
          dashboard['listen'] = withPort(
            dashboard['listen'] as String? ?? '',
            port,
          );
        }
      });
      return;
    }
    await moveStoppedCore?.call(port);
    await refresh(accountsToo: true);
  }

  /// Moves the proxy (SOCKS5 and HTTP) to [port]; the core restarts it.
  Future<void> setProxyPort(int port) => editSettings((config) {
    final proxy = config['proxy'];
    if (proxy is Map<String, Object?>) {
      proxy['listen'] = withPort(proxy['listen'] as String? ?? '', port);
    }
  });

  /// Runs a request for a page (servers, logs, routing tools) with the
  /// connection's error handling; errors reach the caller.
  Future<T> call<T>(Future<T> Function(CoreApi api) request) async {
    try {
      return await request(_require());
    } on CoreUnavailable catch (e) {
      _lost(e);
      if (!_disposed) notifyListeners();
      rethrow;
    }
  }

  /// Chooses the location (a country code, `fastest`, or empty for the
  /// recommended one); the proxy restarts on it.
  Future<void> setLocation(String country) =>
      _act(() => _require().setLocation(country));

  /// Stops polling, before the app quits.
  void stopPolling() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> activate(Account a) =>
      _account(a.id, () => _require().activateAccount(a.id));

  Future<void> setEnabled(Account a, bool enabled) =>
      _account(a.id, () => _require().setAccountEnabled(a.id, enabled));

  Future<void> refreshQuota(Account a) =>
      _account(a.id, () => _require().refreshAccount(a.id));

  /// Reads the quota again for every account whose figure is [after] old or
  /// more, which the accounts page asks for when it opens. An account that is
  /// not in use is never read otherwise, so its figure keeps the limit that
  /// was in force when it was last used, long after that limit changed.
  /// Failures are passed over: this runs on its own, with nobody to tell.
  Future<void> refreshStaleQuotas({
    Duration after = const Duration(days: 1),
  }) async {
    if (_refreshingQuotas) return;
    _refreshingQuotas = true;
    try {
      final now = DateTime.now();
      for (final a in [...?accounts?.accounts]) {
        if (_disposed) return;
        // An account that needs its user to sign in again, or that has a
        // problem, would only fail and spin its card. One turned off is
        // read like any other: its figure still shows.
        if (a.status == AccountStatus.reauthRequired ||
            a.status == AccountStatus.unavailable) {
          continue;
        }
        final checked = a.usage?.checkedAt;
        if (checked != null && now.difference(checked) < after) continue;
        try {
          await refreshQuota(a);
        } catch (_) {
          // An account that cannot be read keeps the figure it had.
        }
      }
    } finally {
      _refreshingQuotas = false;
    }
  }

  bool _refreshingQuotas = false;

  Future<void> remove(Account a) =>
      _account(a.id, () => _require().removeAccount(a.id));

  /// Moves [a] by [delta] places in the priority order.
  Future<void> move(Account a, int delta) {
    final list = [...?accounts?.accounts];
    final from = list.indexWhere((x) => x.id == a.id);
    final to = from + delta;
    if (from < 0 || to < 0 || to >= list.length) return Future.value();
    list.insert(to, list.removeAt(from));
    return _act(() => _require().setAccountOrder([for (final x in list) x.id]));
  }

  Future<void> _account(String id, Future<void> Function() action) async {
    busyAccounts.add(id);
    notifyListeners();
    try {
      await _act(action);
    } finally {
      busyAccounts.remove(id);
      if (!_disposed) notifyListeners();
    }
  }

  /// Runs [action], then reads the status and accounts again. Errors reach
  /// the caller, which shows them.
  Future<void> _act(Future<void> Function() action) async {
    try {
      await action();
    } on CoreUnavailable catch (e) {
      _lost(e);
      rethrow;
    } finally {
      if (!_disposed) {
        notifyListeners();
        unawaited(refresh(accountsToo: true));
      }
    }
  }

  /// The home page shows "Connecting" until a test confirms the connection
  /// (CoreStatus.confirmedBy); until then it tests again after 5 seconds,
  /// then less often (up to once a minute) while tests keep failing.
  void _retestUnconfirmed(CoreStatus s) {
    final connection = s.state.phase == Phase.running
        ? '${s.proxy?.startedAt}|${s.networkChangedAt}'
        : null;
    if (connection != _seenConnection) {
      _seenConnection = connection;
      _retestAt = null;
      _retestDelay = _retestFirst;
    }
    if (!s.proxyOn ||
        s.state.phase != Phase.running ||
        testing ||
        switchingProxy) {
      return;
    }
    if (s.noNetwork) return;
    // The core owns both kinds of connection attempts.
    if (s.autoConnecting || s.connectPending) return;
    if (s.confirmedBy(lastTest)) {
      _retestAt = null;
      _retestDelay = _retestFirst;
      return;
    }
    final now = DateTime.now();
    if (_retestAt != null && now.isBefore(_retestAt!)) return;
    _retestAt = now.add(_retestDelay);
    final doubled = _retestDelay * 2;
    _retestDelay = doubled > _retestMax ? _retestMax : doubled;
    unawaited(runTest().catchError((Object _) {}));
  }

  /// The delay on the home page is one moment's, and stays until the next
  /// test: one that is high may be a passing queue, such as the apps' rush
  /// when the VPN comes on, so it is measured again while the app is on the
  /// screen; another one when the app comes back to the front.
  void _refreshDelay(CoreStatus s) {
    final looked = _cameToFront;
    _cameToFront = false;
    final test = lastTest;
    final at = test?.at;
    if (!onScreen || _measuringDelay || testing || switchingProxy) return;
    if (at == null || !s.confirmedBy(test)) return;
    final age = DateTime.now().difference(at);
    final due = test!.responseMs >= delayGoodMs
        ? age >= _highDelayAgain
        : looked && age >= _oldDelay;
    if (!due) return;
    _measuringDelay = true;
    unawaited(_measureDelay());
  }

  Future<void> _measureDelay() async {
    try {
      await _require().delay();
    } on Exception {
      // The next poll says what is wrong.
    } finally {
      _measuringDelay = false;
    }
  }

  bool _cameToFront = false;
  bool _measuringDelay = false;

  static const _highDelayAgain = Duration(seconds: 10);
  static const _oldDelay = Duration(minutes: 1);

  CoreApi _require() {
    final api = _api;
    if (api == null) {
      throw unavailable ?? const CoreUnavailable(CoreProblem.notAnswering);
    }
    return api;
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _quick?.cancel();
    _pause?.cancel();
    _api?.close();
    super.dispose();
  }
}

/// The pause's copy on the service side: the boot's own connect reads it
/// (the receiver decides before it starts anything), so a paused phone
/// does not reconnect because it restarted. The channel is the app's own
/// Android one; a miss keeps the pause only where it was written.
abstract final class AndroidPauseMirror {
  static Future<void> write(DateTime? end) async {
    try {
      await AndroidCore.setPauseUntil(end);
    } on Exception {
      // The mirror is a courtesy; the settings carry the truth.
    }
  }
}
