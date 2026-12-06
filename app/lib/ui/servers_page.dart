import 'dart:async';


import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/core_api.dart';
import '../core/core_controller.dart';
import '../core/models.dart';
import '../core/mozilla_list.dart';
import '../l10n/app_localizations.dart';
import 'design.dart';
import 'design_style.dart';
import 'format.dart';
import 'browser_signin.dart';
import 'motion.dart';
import 'servers_presentations.dart';
import 'ur_kit.dart' show UrAutoMark, UrTokens;
import 'widgets.dart';

/// The server list: the two automatic choices in one strip, then the
/// locations as tiles with their real delay, found by search. A tap on a
/// tile chooses it (`proxy.country`: empty for Mozilla's recommended
/// location, `fastest` for the lowest real delay, otherwise a country).
/// A place the core's list has not met yet — Mozilla's newest — connects
/// by its own address (`proxy.server`) until the core's list catches up.
class ServersPage extends StatefulWidget {
  const ServersPage({super.key, required this.core, required this.settings});

  final CoreController core;
  final AppSettings settings;

  @override
  State<ServersPage> createState() => _ServersPageState();
}

/// How old measured delays are before the page measures them again when
/// it opens — ten minutes ordinarily. The gaming profile lives in the
/// fresh numbers: it asks again after half a minute, and the smart pick
/// stands a little prouder (the Use button in the accent's own ink).
Duration _pingStaleOf(AppSettings settings) => settings.gamingProfile
    ? const Duration(seconds: 30)
    : const Duration(minutes: 10);

class _ServersPageState extends State<ServersPage> {
  List<Location>? _locations;
  DateTime? _pingedAt;
  String _country = '';
  bool _testing = false;
  bool _refreshing = false;

  /// The running delay test, which [_stop] cancels; [_runId] tells its
  /// late events from those of a newer one.
  StreamSubscription<PingEvent>? _run;
  int _runId = 0;

  /// The locations the running test measures and has no result for yet.
  Set<String> _pending = {};
  /// The choice being saved ('' recommended, 'fastest', or a code).
  String? _busy;
  String? _summary;

  /// What the search field holds: a location must match it by its name
  /// (in the app's language) or its code to show.
  final _search = TextEditingController();
  String _query = '';

  /// What the core itself offers (its own list and its cache), and what
  /// Mozilla lists beyond it: the page shows both, and a place beyond the
  /// core's list connects by its own server address.
  List<Location> _coreLocations = const <Location>[];
  List<Location> _mozillaLocations = const <Location>[];

  /// The exact server standing in for a place the core does not know yet
  /// (`proxy.server`): the pick the config keeps until its list catches up.
  String _chosenServer = '';

  CoreController get _core => widget.core;

  /// No account yet: the delays cannot be measured (Mozilla's servers
  /// answer only an account's pass), so the page says to add one instead.
  bool get _noAccounts => _core.status?.totalAccounts == 0;

  /// Through WARP alone no location is used: none is measured (the core
  /// refuses it).
  bool get _warpOnly => _core.status?.warpOnly ?? false;

  /// The last measurement reached no location: the network kept it from

  @override
  void initState() {
    super.initState();
    _search.addListener(() {
      if (_search.text == _query) return;
      setState(() => _query = _search.text.trim().toLowerCase());
    });
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    _run?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final list = await _core.call((api) => api.locations());
      final config = await _core.settings();
      if (!mounted) return;
      setState(() {
        _applyCoreLocations(list.locations);
        _pingedAt = list.pingedAt;
        _readConfig(config);
      });
      // Mozilla's own list, fetched fresh: through the tunnel when the
      // VPN stands, directly when it does not, the bundled records when
      // neither answers. It joins the core's list quietly.
      unawaited(_loadMozilla());
      // Delays measured a while ago, or never: measured again at once (the
      // core does it also while the proxy is off). The gaming profile's
      // window is the short one.
      final at = _pingedAt;
      if (!_noAccounts &&
          !_warpOnly &&
          (at == null ||
              DateTime.now().difference(at) > _pingStaleOf(widget.settings))) {
        unawaited(_test());
      }
    } on CoreApiException catch (e) {
      if (mounted) showError(context, e.message);
    } on CoreUnavailable {
      // The shell shows it.
    }
  }

  /// Applies a fresh core list: it stands, and Mozilla's places beyond it
  /// join; a place the page measured before keeps its figures.
  void _applyCoreLocations(List<Location> core) {
    _coreLocations = core;
    _locations = MozillaServerList.merge(
      core,
      _mozillaLocations,
      previous: _locations ?? const <Location>[],
    );
  }

  /// The config's own words: the country chosen, and the exact server
  /// standing in when it connects to a place its list does not know yet.
  void _readConfig(Map<String, Object?> config) {
    if (config['proxy'] case {'country': final String country}) {
      _country = country;
    }
    if (config['proxy'] case {'server': final String server}) {
      _chosenServer = server.trim();
    }
    _syncServerPick();
  }

  /// An exact server in the config names the pick: the page shows it
  /// chosen, the recommended place by its own name when the server is
  /// Mozilla's anycast one.
  void _syncServerPick() {
    final server = _chosenServer.trim().toLowerCase();
    if (server.isEmpty) return;
    final match = (_locations ?? const <Location>[])
        .where((loc) => loc.server.trim().toLowerCase() == server)
        .firstOrNull;
    if (match == null) return;
    _country = match.recommended ? '' : match.code;
  }

  /// Mozilla's own list: fetched when it can be (through the tunnel when
  /// the VPN stands), the bundled records when it cannot. Never an error
  /// to the user: the list shows either way.
  Future<void> _loadMozilla() async {
    List<Location> mozilla;
    try {
      mozilla = await MozillaServerList.fetch();
    } catch (_) {
      mozilla = await MozillaServerList.bundled();
    }
    if (!mounted) return;
    setState(() {
      _mozillaLocations = mozilla;
      _applyCoreLocations(_coreLocations);
      _syncServerPick();
    });
  }

  Future<void> _choose(String country) async {
    if (_busy != null) return;
    final picked = country.toLowerCase();
    if (_country.toLowerCase() == picked &&
        _chosenServer.isEmpty &&
        _coreLocations.isNotEmpty) {
      return;
    }
    // A place the core's list does not know yet — Mozilla's newest —
    // connects by its own server address: the config keeps `proxy.server`
    // until the core's list catches up and a country choice replaces it.
    final mozilla = _mozillaLocations
        .where((loc) => loc.code.toUpperCase() == country.toUpperCase())
        .firstOrNull;
    final coreKnows = _coreLocations.any(
      (loc) => loc.code.toUpperCase() == country.toUpperCase(),
    );
    if (country.isNotEmpty && !coreKnows && mozilla != null) {
      await _chooseByServer(mozilla, country: country);
      return;
    }
    // A fresh install whose core has no list yet: Mozilla's recommended
    // anycast server stands in for the automatic choices, so the first
    // connect stands before the core's first fetch has answered.
    if (country.isEmpty || picked == 'fastest') {
      if (_coreLocations.isEmpty) {
        final recommended = _mozillaLocations
            .where((loc) => loc.recommended)
            .firstOrNull;
        if (recommended != null) {
          final standing =
              _chosenServer.trim().toLowerCase() ==
              recommended.server.trim().toLowerCase();
          if (standing && _country.toLowerCase() == picked) return;
          await _chooseByServer(recommended, country: country);
          return;
        }
      }
    }
    setState(() => _busy = country);
    // "Fastest" is chosen now, not carried over: a fresh measure of the
    // locations first, so the pick reads the network as it stands — the
    // best of this moment, not the place an older test liked. A measure
    // that could not run is no refusal: the core still measures its own
    // at the connect.
    if (country.toLowerCase() == 'fastest') {
      final codes = [
        for (final loc in _locations ?? const <Location>[]) loc.code,
      ];
      try {
        final result = await _core.call(
          (api) => api.pingLocations(codes, fresh: true),
        );
        if (!mounted) return;
        final tested = {for (final loc in result.locations) loc.code: loc};
        setState(() {
          _locations = [
            for (final loc in _locations ?? const <Location>[])
              tested[loc.code] ?? loc,
          ];
          _pingedAt = result.pingedAt ?? DateTime.now();
        });
      } on CoreApiException {
        // The core's own words are for the log; the choice goes on.
      } on CoreUnavailable {
        // Same: the choice goes through; the connect measures its own.
      }
    }
    final ok = await runShowingErrors(
      context,
      () => _core.setLocation(country),
    );
    if (!mounted) return;
    setState(() {
      _busy = null;
      if (ok) {
        _country = country;
        _chosenServer = '';
      }
    });
  }

  /// Chooses a place by its own server: the config keeps the address
  /// (`proxy.server`) and the engine restarts onto it at once, so the
  /// tunnel stands on a server the core's list has not met yet.
  Future<void> _chooseByServer(
    Location location, {
    required String country,
  }) async {
    setState(() => _busy = country);
    final ok = await runShowingErrors(context, () {
      return _core.editSettings((config) {
        if (config['proxy'] case final Map<String, Object?> proxy) {
          proxy['server'] = location.server;
        }
      });
    });
    if (!mounted) return;
    setState(() {
      _busy = null;
      if (ok) {
        _chosenServer = location.server;
        _country = country;
      }
    });
  }

  /// [fresh]: the button was pressed, so every location is measured; a
  /// test the page starts by itself keeps slow locations' last figures.
  /// Each location's result shows as it comes.
  Future<void> _test({bool fresh = false}) async {
    final l = AppLocalizations.of(context);
    final codes = [
      for (final loc in _locations ?? const <Location>[]) loc.code,
    ];
    final id = ++_runId;
    await _run?.cancel();
    if (!mounted) return;
    setState(() {
      _testing = true;
      _summary = null;
      _pending = codes.toSet();
    });
    try {
      final events = await _core.call(
        (api) async => api.pingLocationsLive(codes, fresh: fresh),
      );
      if (!mounted || id != _runId) return;
      _run = events.listen(
        (event) {
          if (!mounted || id != _runId) return;
          setState(() => _apply(l, event));
        },
        onError: (Object error) {
          if (!mounted || id != _runId) return;
          setState(_finish);
          // The core's own words are for the log; the user gets what to do.
          showError(
            context,
            error is CoreUnavailable
                ? describeProblem(l, error)
                : l.delayTestFailed,
          );
        },
        onDone: () {
          if (mounted && id == _runId && _testing) setState(_finish);
        },
      );
    } on CoreUnavailable catch (e) {
      if (!mounted || id != _runId) return;
      setState(_finish);
      showError(context, describeProblem(l, e));
    }
  }

  /// Takes one record of the running test into the list.
  void _apply(AppLocalizations l, PingEvent event) {
    switch (event.type) {
      case 'start':
        // The locations measured now; the others keep their last figure.
        _pending = event.codes.toSet();
      case 'location':
        final loc = event.location;
        if (loc == null) return;
        _replace({loc.code: loc});
        _pending = {..._pending}..remove(loc.code);
      case 'result':
        final result = event.result;
        if (result == null) return;
        _replace({for (final loc in result.locations) loc.code: loc});
        _pingedAt = result.pingedAt ?? DateTime.now();
        final answered = result.locations.where((loc) => loc.answered).length;
        _summary = l.delaySummary(answered, result.locations.length);
        _finish();
      case 'error':
        _finish();
        showError(context, l.delayTestFailed);
    }
  }

  /// Puts the measured locations in place of their rows.
  void _replace(Map<String, Location> tested) {
    _locations = [
      for (final loc in _locations ?? const <Location>[])
        tested[loc.code] ?? loc,
    ];
  }

  /// Ends the running test in the page: no row waits any more.
  void _finish() {
    _testing = false;
    _pending = {};
  }

  /// Stops the running test; the results that came stay.
  void _stop() {
    _runId++;
    unawaited(_run?.cancel());
    _run = null;
    setState(_finish);
  }

  /// Fetches Mozilla's server list again — the app from the source itself
  /// (through the tunnel when it stands), the core from its own fetch —
  /// and shows what they brought. A failed fetch keeps the list the page
  /// had; when neither answers, the page says so.
  Future<void> _refreshServers() async {
    final l = AppLocalizations.of(context);
    setState(() => _refreshing = true);
    var updated = false;
    var mozilla = _mozillaLocations;
    try {
      mozilla = await MozillaServerList.fetch();
      updated = true;
    } catch (_) {
      // Mozilla's settings host could not be reached (through the tunnel
      // or directly): the bundled records stand in for a first look.
      if (_mozillaLocations.isEmpty) {
        mozilla = await MozillaServerList.bundled();
      }
    }
    List<Location> core = _coreLocations;
    DateTime? pingedAt = _pingedAt;
    Object? coreProblem;
    try {
      final result = await _core.call((api) => api.refreshLocations());
      core = result.locations;
      pingedAt = result.pingedAt;
      updated = true;
    } on CoreApiException catch (e) {
      coreProblem = e;
    } on CoreUnavailable catch (e) {
      coreProblem = e;
    }
    if (!mounted) return;
    setState(() {
      _mozillaLocations = mozilla;
      _applyCoreLocations(core);
      _pingedAt = pingedAt;
      _refreshing = false;
    });
    if (updated) {
      showToast(
        context,
        l.serversUpdated((_locations ?? const <Location>[]).length),
        mark: ToastMark.sync,
      );
    } else if (coreProblem is CoreApiException) {
      showError(context, coreProblem.message);
    } else if (coreProblem is CoreUnavailable) {
      showError(context, describeProblem(l, coreProblem));
    } else {
      showError(context, l.serversUpdateFailed);
    }
  }

  /// The measured fastest country that is not the choice already, when
  /// the page has real answers to compare. Null offers nothing.
  Location? get _smartPick {
    if (_testing || _refreshing) return null;
    final answered = [
      for (final loc in _locations ?? const <Location>[])
        if (!isRecommendedPlace(loc.code) && loc.answered) loc,
    ]..sort((a, b) => a.pingMs.compareTo(b.pingMs));
    if (answered.isEmpty) return null;
    final best = answered.first;
    final chosen = _country.toLowerCase();
    if (chosen == best.code.toLowerCase() || chosen == 'fastest') return null;
    // A clear winner only: the choice must be measurably behind, or not
    // have answered at all.
    final chosenLoc = answered
        .where((loc) => loc.code.toLowerCase() == chosen)
        .firstOrNull;
    if (chosenLoc != null && best.pingMs > chosenLoc.pingMs * 0.75) {
      return null;
    }
    return best;
  }

  /// Every country, without Mozilla's recommended location (in the strip
  /// above), fastest first, then by name in the app's language.
  List<Location> _countries(AppLocalizations l) {
    final list = [
      for (final loc in _locations ?? const <Location>[])
        if (!isRecommendedPlace(loc.code)) loc,
    ];
    list.sort((a, b) {
      final da = a.answered ? a.pingMs : 1 << 30;
      final db = b.answered ? b.pingMs : 1 << 30;
      if (da != db) return da.compareTo(db);
      return nameSortKey(
        l.localeName,
        locationName(l, a.code, a.name),
      ).compareTo(nameSortKey(l.localeName, locationName(l, b.code, b.name)));
    });
    return list;
  }

  /// The ur's own page furniture; the other designs keep theirs.
  bool get _ur => AppDesign.current.key == 'ur';

  /// The two automatic choices' marks: the ur draws its own clean
  /// vectors in the flag's seat; the other designs keep theirs.
  Widget _autoMark(BuildContext context, {required bool fastest}) {
    if (_ur) {
      final selected = fastest
          ? _country.toLowerCase() == 'fastest'
          : _country.isEmpty;
      return UrAutoMark(fastest: fastest, selected: selected);
    }
    return fastest
        ? const _IconBadge(icon: Icons.bolt_rounded)
        : const CountryFlag(code: 'REC', width: 34);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final chosen = _country.toLowerCase();
    final countries = _countries(l);
    final recommended = (_locations ?? const <Location>[])
        .where((loc) => isRecommendedPlace(loc.code))
        .firstOrNull;
    final delayLine =
        _summary ??
        (_pingedAt == null ? null : l.testedAgo(formatAgo(l, _pingedAt!)));
    final noAccounts = _noAccounts;
    // The two automatic choices' own hint, under the strip, in the words
    // of the one chosen — a country chosen says nothing here.
    final autoHint = switch (chosen) {
      '' => l.modeRecommendedHint,
      'fastest' => l.modeFastestHint,
      _ => '',
    };
    // The search, over the name in the app's language and the code.
    final visible = _query.isEmpty
        ? countries
        : [
            for (final loc in countries)
              if (locationName(
                    l,
                    loc.code,
                    loc.name,
                  ).toLowerCase().contains(_query) ||
                  loc.code.toLowerCase().contains(_query))
                loc,
          ];
    return ListView(
      padding: pagePadding(context),
      children: [
        PageTitle(l.navServers),
        if (noAccounts) ...[
          NoAccountsPanel(
            onAdd: () => startAddAccount(context, _core, widget.settings),
          ),
          const SizedBox(height: 12),
        ],
        _SectionHeader(title: l.autoSection),
        Reveal(
          index: 1,
          // The strip's two tiles stand equally tall, from their own
          // content: a ListView passes no height of its own.
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _AutoTile(
                    icon: _autoMark(context, fastest: false),
                    label: l.modeRecommended,
                    selected: chosen == '',
                    busy: _busy == '',
                    onTap: () => _choose(''),
                    delay: recommended == null
                        ? null
                        : _Delay(location: recommended, testing: _testing),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _AutoTile(
                    icon: _autoMark(context, fastest: true),
                    label: l.modeFastest,
                    selected: chosen == 'fastest',
                    busy: _busy == 'fastest',
                    onTap: () => _choose('fastest'),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (autoHint.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
            child: Text(autoHint, style: muted),
          ),
        const SizedBox(height: 20),
        // The smart pick: when measurements say one country answers clearly
        // faster than the choice, offer it — the measurements are real,
        // through the tunnel, and the choice stays the user's. It grows
        // and folds away with the list, not over it.
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: switch (_smartPick) {
            final Location smart => Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 10),
              child: _SmartPickCard(
                location: smart,
                onUse: () => _choose(smart.code),
                busy: _busy?.toLowerCase() == smart.code.toLowerCase(),
                lifted: widget.settings.gamingProfile,
              ),
            ),
            _ => const SizedBox(width: double.infinity),
          },
        ),
        _SectionHeader(title: l.locationsSection),
        // The page's two actions on a row of their own: inside the header's
        // row they squeezed a narrow phone's title into a vertical word.
        // Both keep their labels, and a long one steps out of the way.
        Row(
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: _refreshing ? null : _refreshServers,
                icon: _refreshing
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync_rounded, size: 18),
                label: Text(
                  _refreshing ? l.updatingServers : l.updateServers,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Expanded(
              child: TextButton.icon(
                onPressed: _testing
                    ? _stop
                    : (_locations != null && !noAccounts ? _test : null),
                icon: _testing
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.speed_rounded, size: 18),
                label: Text(
                  _testing ? l.testingDelay : l.testDelay,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        if (delayLine != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
            child: Text(delayLine, style: muted),
          ),
        // The search over the locations, in the list's own shape. Hidden
        // while there is nothing to search in.
        if (_locations != null && countries.isNotEmpty) ...[
          TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded, size: 22),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close_rounded, size: 20),
                      onPressed: _search.clear,
                    ),
              hintText: l.searchLocations,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(DesignStyle.of(context).listRadius),
                ),
                borderSide: BorderSide.none,
              ),
              filled: true,
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (_locations == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (countries.isEmpty)
          Panel(child: Text(l.noServers, style: muted))
        else if (visible.isEmpty)
          Panel(
            child: Text(l.noResults, style: muted, textAlign: TextAlign.center),
          )
        else
          Reveal(
            index: 2,
            // The list in the design's own presentation: the ios's
            // grouped table, the gazette's ruled index, the pixel's
            // tonal cards, the bento's board, and the monochrome's grid
            // of tiles as always — each design's servers page its own,
            // the way its home is.
            child: serversListFor(
              context,
              rows: [
                for (final loc in visible)
                  ServerRow(
                    location: loc,
                    name: locationName(l, loc.code, loc.name),
                    selected: chosen == loc.code.toLowerCase(),
                    busy: _busy?.toLowerCase() == loc.code.toLowerCase(),
                  ),
              ],
              onChoose: (loc) => _choose(loc.code),
            ),
          ),
        if (_locations != null && visible.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
            child: Text(
              l.locationCount(visible.length),
              style: muted,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}

/// A section's name, and its action (the delay test) at the far side.
/// The smart pick's card: the measured winner, its delay, and Use.
class _SmartPickCard extends StatelessWidget {
  const _SmartPickCard({
    required this.location,
    required this.onUse,
    required this.busy,
    this.lifted = false,
  });

  final Location location;
  final VoidCallback onUse;
  final bool busy;

  /// The gaming profile's own lift: the card's frame and the Use button
  /// wear the accent at full strength, so the measured fastest reads as
  /// the offer it is, at a glance.
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // The ur's own card: the near-black tile with the accent's frame —
    // the gaming profile's lift wears it at full strength.
    if (AppDesign.current.key == 'ur') {
      final accent = UrTokens.pink.withValues(alpha: lifted ? 0.75 : 0.45);
      return Container(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
        decoration: BoxDecoration(
          color: UrTokens.pink.withValues(alpha: lifted ? 0.10 : 0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accent),
        ),
        child: Row(
          children: [
            CountryFlag(code: location.code, width: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.smartPickTitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: scriptSpacing(l.smartPickTitle, 0.3),
                      color: UrTokens.pink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${locationName(l, location.code, location.name)}'
                    '  ·  ${l.milliseconds(location.pingMs)}',
                    style:  TextStyle(
                      fontSize: 12.5,
                      height: 1.2,
                      color: UrTokens.muted,
                    ),
                    // the place and its delay read whole
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              onPressed: busy ? null : onUse,
              style: FilledButton.styleFrom(
                backgroundColor: UrTokens.pink.withValues(alpha: 0.14),
                foregroundColor: UrTokens.pink,
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
              child: busy
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l.smartPickUse),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: lifted ? 0.10 : 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: scheme.primary.withValues(alpha: lifted ? 0.45 : 0.25),
        ),
      ),
      child: Row(
        children: [
          CountryFlag(code: location.code, width: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.smartPickTitle,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${locationName(l, location.code, location.name)}'
                  '  ·  ${l.milliseconds(location.pingMs)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  // the place and its delay read whole

                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          lifted
              ? FilledButton(
                  onPressed: busy ? null : onUse,
                  child: busy
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l.smartPickUse),
                )
              : FilledButton.tonal(
                  onPressed: busy ? null : onUse,
                  child: busy
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l.smartPickUse),
                ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The ur's own section name: the pink tick before the ink — the
    // design's one accent marking where a section starts.
    if (AppDesign.current.key == 'ur') {
      return Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 0, 10),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 14,
              decoration: BoxDecoration(
                color: UrTokens.pink,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                height: 1.1,
                fontWeight: FontWeight.w700,
                letterSpacing: scriptSpacing(title, 0.4),
                color: UrTokens.muted,
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 0, 10),
      child: Text(
        title,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
          letterSpacing: scriptSpacing(title, 0.3),
        ),
      ),
    );
  }
}

/// One of the two automatic choices, as a standing tile: the mark above
/// the name, the real delay where there is one, a ring when chosen. Two
/// of them fill the row together.
class _AutoTile extends StatelessWidget {
  const _AutoTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.busy,
    required this.onTap,
    this.delay,
  });

  final Widget icon;
  final String label;
  final bool selected;
  final bool busy;
  final VoidCallback onTap;

  /// The choice's own real delay (the recommended place measures it; the
  /// fastest picks one of the others').
  final Widget? delay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // The strip's round is the design's own (the gazette's near-square,
    // the pixel's big tonal round) — the strip belongs to the page's
    // design, not to one shape.
    final round = DesignStyle.of(context).listRadius;
    // The ur's own tile: the near-black card, the hairline that turns
    // the chosen seat's pink ring.
    if (AppDesign.current.key == 'ur') {
      final selected = this.selected;
      return Material(
        color: selected
            ? UrTokens.pink.withValues(alpha: 0.08)
            : UrTokens.bgTinted,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(round),
          side: BorderSide(
            color: selected
                ? UrTokens.pink.withValues(alpha: 0.75)
                : UrTokens.border,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(round),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    icon,
                    const Spacer(),
                    if (busy)
                       SizedBox.square(
                        dimension: 18,
                        child: Padding(
                          padding: EdgeInsets.all(2),
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: UrTokens.muted,
                          ),
                        ),
                      )
                    else ...[
                      ?delay,
                      if (delay != null) const SizedBox(width: 8),
                      if (selected)
                         Icon(
                          Icons.check_circle_rounded,
                          size: 20,
                          color: UrTokens.pink,
                        ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.2,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? UrTokens.ink : UrTokens.muted,
                  ),
                  // the place's own name, whole: it wraps
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Material(
      color: selected
          ? scheme.primary.withValues(alpha: 0.08)
          : scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(round),
        side: BorderSide(
          color: selected
              ? scheme.primary.withValues(alpha: 0.7)
              : scheme.outlineVariant,
          width: selected ? 1.6 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(round),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  icon,
                  const Spacer(),
                  if (busy)
                    const SizedBox.square(
                      dimension: 18,
                      child: Padding(
                        padding: EdgeInsets.all(2),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  else ...[
                    ?delay,
                    if (delay != null) const SizedBox(width: 8),
                    if (selected)
                      Icon(
                        Icons.check_circle_rounded,
                        size: 20,
                        color: scheme.primary,
                      ),
                  ],
                ],
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                // the place's own name, whole: it wraps
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// An icon in the size of a flag, for a choice that is not a country.
class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 34,
      height: 26,
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 20, color: scheme.onSurface),
    );
  }
}

/// A location's real delay as a small badge in its color. While the delays
/// are measured, a small spinner instead of the last results, which may be
/// old (a measurement while offline answers nothing). A location that did
/// not answer is grey, not red: it says nothing is wrong with the app.
class _Delay extends StatelessWidget {
  const _Delay({required this.location, required this.testing});

  final Location location;
  final bool testing;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final loc = location;
    final (text, color) = loc.answered
        ? (l.milliseconds(loc.pingMs), delayColor(loc.pingMs))
        : loc.pingError.isNotEmpty
        ? (l.noAnswer, muted)
        : ('—', muted);
    final label = Text(
      text,
      style: theme.textTheme.labelMedium?.copyWith(
        color: color,
        fontWeight: FontWeight.w700,
      ),
    );
    if (testing) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: muted.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 12,
              child: CircularProgressIndicator(strokeWidth: 1.5, color: muted),
            ),
            if (loc.answered) ...[
              const SizedBox(width: 6),
              Opacity(opacity: 0.45, child: label),
            ],
          ],
        ),
      );
    }
    // A figure from an earlier test reads as one: faded, and saying so.
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      // The spinner and the value cross-fade, so the badge's answer
      // arrives instead of snapping in.
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween(begin: 0.9, end: 1.0).animate(anim),
            child: child,
          ),
        ),
        child: testing
            ? SizedBox.square(
                key: const ValueKey('testing'),
                dimension: 12,
                child: CircularProgressIndicator(
                  strokeWidth: 1.5,
                  color: muted,
                ),
              )
            : Text(
                text,
                key: ValueKey('value:$text'),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
    return chip;
  }
}
