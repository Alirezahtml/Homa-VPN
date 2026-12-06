import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../core/core_api.dart' show CoreApiException, CoreUnavailable;
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'format.dart' show ltr;
import 'widgets.dart' show describeProblem;

/// The public engine's own widget, on the X-ray page: the servers the
/// user brings — subscriptions and pasted links of ss, vmess, vless, and
/// trojan —, their latencies, the server the engine connects through, and
/// whether traffic really passes it. Read again every few seconds while
/// shown, like WARP's details.
class PublicEngine extends StatefulWidget {
  const PublicEngine({super.key, required this.core});

  final CoreController core;

  @override
  State<PublicEngine> createState() => _PublicEngineState();
}

class _PublicEngineState extends State<PublicEngine> {
  Map<String, Object?>? _state;
  Timer? _timer;
  bool _busy = false;
  String _error = '';
  Map<String, int> _ms = const {};
  Map<String, String> _down = const {};
  // The page's own one-shot: the first read that finds the public engine
  // chosen and the tunnel up sends one real request through it at once —
  // the connected check answers by itself, without the user finding the
  // test button first.
  bool _autoProbed = false;

  @override
  void initState() {
    super.initState();
    _read();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) => _read());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// An error's words for people: the problem's own sentence (the core
  /// away, the port taken), then the detail under it — never the raw
  /// English exception the console would carry.
  String _words(AppLocalizations l, Object error) {
    if (error is CoreUnavailable) {
      final said = describeProblem(l, error);
      return error.detail.isEmpty ? said : '$said\n${error.detail}';
    }
    if (error is CoreApiException) return error.message;
    return '$error';
  }

  Future<void> _read() async {
    try {
      final state = await widget.core.call((api) => api.publicState());
      if (!mounted) return;
      setState(() {
        _state = state;
        _error = '';
      });
      if (!_autoProbed &&
          state['engine'] == 'public' &&
          (widget.core.status?.proxyOn ?? false)) {
        _autoProbed = true;
        unawaited(_probe());
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _words(AppLocalizations.of(context), e));
    }
  }

  Future<void> _run(Future<void> Function() work) async {
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      await work();
      await _read();
    } catch (e) {
      if (mounted) {
        setState(() => _error = _words(AppLocalizations.of(context), e));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _ping() => _run(() async {
    final res = await widget.core.call((api) => api.publicPing());
    _readLatencies(res);
  });

  void _readLatencies(Map<String, Object?> res) {
    final latencies = res['latencies'];
    if (latencies is! Map) return;
    final ms = <String, int>{};
    final down = <String, String>{};
    for (final e in latencies.entries) {
      final id = '${e.key}';
      final v = e.value;
      if (v is Map) {
        final error = v['error'];
        if (error is String && error.isNotEmpty) {
          down[id] = error;
        } else if (v['ms'] is num) {
          ms[id] = (v['ms'] as num).toInt();
        }
      }
    }
    setState(() {
      _ms = ms;
      _down = down;
    });
  }

  Future<void> _engine(String name) => _run(() async {
    await widget.core.call((api) => api.publicEngine(name));
  });

  Future<void> _select(String id) => _run(() async {
    await widget.core.call((api) => api.publicSelect(id));
  });

  Future<void> _delete(String id) => _run(() async {
    await widget.core.call((api) => api.publicDeleteServer(id));
  });

  Future<void> _import(String links) => _run(() async {
    await widget.core.call((api) => api.publicImport(links));
  });

  Future<void> _subscribe(List<String> urls) => _run(() async {
    final res = await widget.core.call((api) => api.publicSubscriptions(urls));
    _readLatencies(res);
  });

  Future<void> _probe() => _run(() async {
    await widget.core.call((api) => api.publicProbe());
  });

  /// The core's probe errors arrive in the core's own English; the ones a
  /// user meets get their sentence in the app's language here.
  String _probeWords(AppLocalizations l, String text) =>
      text.contains('the public engine is not running')
      ? l.pubProbeEngineOff
      : text;

  Future<void> _askLinks() async {
    final l = AppLocalizations.of(context);
    final controller = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.pubPasteLinks),
        content: TextField(
          controller: controller,
          maxLines: 8,
          autofocus: true,
          decoration: InputDecoration(hintText: l.pubImportHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.pubAdd),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final links = controller.text.trim();
    if (links.isNotEmpty) await _import(links);
  }

  Future<void> _askSubscription() async {
    final l = AppLocalizations.of(context);
    final controller = TextEditingController();
    final urls = _urls();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.pubAddSubscription),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(hintText: l.pubSubscriptionUrl),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.pubAdd),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final url = controller.text.trim();
    if (url.isEmpty || urls.contains(url)) return;
    await _subscribe([...urls, url]);
  }

  /// The manual add: the form's fields become one ordinary share link,
  /// which rides the same import door a pasted link does — one parser,
  /// one merge, one source of truth.
  Future<void> _askManual() async {
    final link = await showManualServerDialog(context);
    if (link == null || link.isEmpty) return;
    await _import(link);
  }

  List<String> _urls() {
    final subs = _state?['subscriptions'];
    if (subs is! List) return const [];
    return [
      for (final s in subs)
        if (s is Map && s['url'] is String) s['url'] as String,
    ];
  }

  List<Map> _servers() {
    final servers = _state?['servers'];
    if (servers is! List) return const [];
    return [for (final s in servers) if (s is Map) s];
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = _state;
    if (state == null) {
      return _error.isEmpty
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
          : _Note(icon: Icons.error_outline_rounded, text: _error, bad: true);
    }
    final engine = '${state['engine'] ?? 'firefox'}';
    final servers = _servers();
    final selected = '${state['selected'] ?? ''}';
    final probeOk = state['probe_ok'] == true;
    final probeError = '${state['probe_error'] ?? ''}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<String>(
          segments: [
            ButtonSegment(
              value: 'firefox',
              icon: const Icon(Icons.cloud_outlined),
              label: Text(l.pubEngineFirefox),
            ),
            ButtonSegment(
              value: 'public',
              icon: const Icon(Icons.public_rounded),
              label: Text(l.pubEnginePublic),
            ),
          ],
          selected: {engine},
          onSelectionChanged: _busy
              ? null
              : (names) => _engine(names.first),
        ),
        if (engine == 'public') ...[
          const SizedBox(height: 14),
          if (probeError.isNotEmpty || probeOk)
            _Note(
              icon: probeOk
                  ? Icons.check_circle_outline_rounded
                  : Icons.error_outline_rounded,
              text: probeOk ? l.pubProbePass : _probeWords(l, probeError),
              bad: !probeOk,
            ),
          if (servers.isEmpty)
            _Note(icon: Icons.help_outline_rounded, text: l.pubServersEmpty, bad: false)
          else
            _ServerList(
              servers: servers,
              selected: selected,
              ms: _ms,
              down: _down,
              busy: _busy,
              onSelect: _select,
              onDelete: _delete,
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            children: [
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _askSubscription,
                icon: const Icon(Icons.rss_feed_rounded),
                label: Text(l.pubAddSubscription),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _askLinks,
                icon: const Icon(Icons.content_paste_rounded),
                label: Text(l.pubPasteLinks),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _askManual,
                icon: const Icon(Icons.edit_note_rounded),
                label: Text(l.pubAddManual),
              ),
              FilledButton.tonalIcon(
                onPressed: _busy || servers.isEmpty ? null : _ping,
                icon: const Icon(Icons.speed_rounded),
                label: Text(l.pubPingAll),
              ),
            ],
          ),
          for (final url in _urls())
            _SubscriptionRow(
              url: url,
              busy: _busy,
              onDelete: () => _subscribe(
                _urls().where((u) => u != url).toList(),
              ),
            ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: _busy || engine != 'public' ? null : _probe,
            icon: const Icon(Icons.network_check_rounded),
            label: Text(l.pubProbe),
          ),
        ],
        if (_error.isNotEmpty) ...[
          const SizedBox(height: 10),
          _Note(icon: Icons.error_outline_rounded, text: _error, bad: true),
        ],
      ],
    );
  }
}

/// The servers' list, lazy and bounded: the rows build as they scroll,
/// so a subscription with hundreds of servers never lays out its whole
/// room at once — that whole-room rebuild on every tap and every poll was
/// the wait the عمومی page put on a slow phone.
class _ServerList extends StatelessWidget {
  const _ServerList({
    required this.servers,
    required this.selected,
    required this.ms,
    required this.down,
    required this.busy,
    required this.onSelect,
    required this.onDelete,
  });

  final List<Map> servers;
  final String selected;
  final Map<String, int> ms;
  final Map<String, String> down;
  final bool busy;
  final void Function(String id) onSelect;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    Widget row(Map s) {
      final id = '${s['id'] ?? ''}';
      return _ServerRow(
        server: s,
        selected: id == selected,
        ms: ms[id],
        down: down[id],
        busy: busy,
        onSelect: () => onSelect(id),
        onDelete: () => onDelete(id),
      );
    }

    if (servers.length <= 5) {
      return Column(children: [for (final s in servers) row(s)]);
    }
    return SizedBox(
      height: 440,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 2),
        itemCount: servers.length,
        itemBuilder: (context, i) => row(servers[i]),
      ),
    );
  }
}

class _ServerRow extends StatelessWidget {
  const _ServerRow({
    required this.server,
    required this.selected,
    required this.busy,
    required this.onSelect,
    required this.onDelete,
    this.ms,
    this.down,
  });

  final Map server;
  final bool selected;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback onDelete;
  final int? ms;
  final String? down;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final proto = '${server['proto'] ?? ''}'.toUpperCase();
    final id = '${server['id'] ?? ''}';
    final name = '${server['name'] ?? id}';
    final latency = down != null
        ? l.pubDown
        : ms != null
        ? '$ms ms'
        : '';
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        onTap: busy ? null : onSelect,
        leading: selected
            ? Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary)
            : const Icon(Icons.dns_rounded),
        title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '$proto · ${ltr('${server['host'] ?? ''}:${server['port'] ?? ''}')}'
          '${latency.isEmpty ? '' : ' · $latency'}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline_rounded),
          onPressed: busy ? null : onDelete,
          tooltip: l.pubDeleteServer,
        ),
      ),
    );
  }
}

class _SubscriptionRow extends StatelessWidget {
  const _SubscriptionRow({
    required this.url,
    required this.busy,
    required this.onDelete,
  });

  final String url;
  final bool busy;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.rss_feed_rounded, size: 20),
      title: Text(
        url,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: IconButton(
        icon: const Icon(Icons.close_rounded, size: 20),
        onPressed: busy ? null : onDelete,
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text, required this.bad});

  final IconData icon;
  final String text;
  final bool bad;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: bad ? theme.colorScheme.error : theme.colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

/// Opens the manual add's dialog; the answer is the composed link, or
/// null when the dialog was dismissed.
Future<String?> showManualServerDialog(BuildContext context) =>
    showDialog<String>(context: context, builder: (_) => const _ManualServerDialog());

/// The manual add's own dialog: the fields one server needs — the name,
/// the protocol, the address and the port, the secret — and the transport's
/// advanced fields behind a fold, only the ones the protocol reads. The
/// fields compose one ordinary share link, the core's own parser reads it
/// back, so a hand-added server is exactly a pasted one.
class _ManualServerDialog extends StatefulWidget {
  const _ManualServerDialog();

  @override
  State<_ManualServerDialog> createState() => _ManualServerDialogState();
}

class _ManualServerDialogState extends State<_ManualServerDialog> {
  String _proto = 'ss';
  String _tls = 'none';
  String _fail = '';
  final _name = TextEditingController();
  final _host = TextEditingController();
  final _port = TextEditingController();
  final _secret = TextEditingController();
  final _method = TextEditingController(text: 'aes-256-gcm');
  final _network = TextEditingController();
  final _path = TextEditingController();
  final _sni = TextEditingController();
  final _pbk = TextEditingController();
  final _sid = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _name,
      _host,
      _port,
      _secret,
      _method,
      _network,
      _path,
      _sni,
      _pbk,
      _sid,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _showMethod => _proto == 'ss';
  bool get _showTransport => _proto != 'ss';
  bool get _showTls => _proto == 'vmess' || _proto == 'vless';
  bool get _showReality => _proto == 'vless' && _tls == 'reality';

  /// The form's fields, as one share link the core's parser reads back.
  /// Null when the required fields are missing.
  String? _compose() {
    final host = _host.text.trim();
    final port = int.tryParse(_port.text.trim());
    final secret = _secret.text.trim();
    if (host.isEmpty ||
        port == null ||
        port < 1 ||
        port > 65535 ||
        secret.isEmpty) {
      return null;
    }
    final name = _name.text.trim();
    final tag = name.isEmpty ? '' : '#${Uri.encodeComponent(name)}';
    switch (_proto) {
      case 'ss':
        final method = _method.text.trim();
        if (method.isEmpty) return null;
        final cred = base64Url
            .encode(utf8.encode('$method:$secret'))
            .replaceAll('=', '');
        return 'ss://$cred@$host:$port$tag';
      case 'vmess':
        final body = jsonEncode(<String, Object?>{
          'v': '2',
          'ps': name,
          'add': host,
          'port': port,
          'id': secret,
          'aid': 0,
          'net': _network.text.trim().isEmpty
              ? 'tcp'
              : _network.text.trim().toLowerCase(),
          if (_path.text.trim().isNotEmpty) 'path': _path.text.trim(),
          'tls': _tls == 'none' ? '' : 'tls',
          if (_sni.text.trim().isNotEmpty) 'sni': _sni.text.trim(),
        });
        return 'vmess://${base64.encode(utf8.encode(body))}';
      case 'vless':
        return 'vless://$secret@$host:$port${_query(allowReality: true)}$tag';
      case 'trojan':
        return 'trojan://$secret@$host:$port${_query(allowReality: false)}$tag';
    }
    return null;
  }

  /// The query of a vless or trojan link: the transport and TLS the form
  /// holds, in the words the core's parser reads.
  String _query({required bool allowReality}) {
    final q = <String>[];
    final net = _network.text.trim().toLowerCase();
    if (net.isNotEmpty && net != 'tcp') q.add('type=$net');
    if (_path.text.trim().isNotEmpty) {
      q.add('path=${Uri.encodeComponent(_path.text.trim())}');
    }
    if (allowReality && _tls == 'reality') {
      q.add('security=reality');
      q.add('fp=chrome');
      if (_pbk.text.trim().isNotEmpty) {
        q.add('pbk=${Uri.encodeComponent(_pbk.text.trim())}');
      }
      if (_sid.text.trim().isNotEmpty) {
        q.add('sid=${Uri.encodeComponent(_sid.text.trim())}');
      }
    } else if (_tls == 'tls') {
      q.add('security=tls');
    }
    if (_sni.text.trim().isNotEmpty) {
      q.add('sni=${Uri.encodeComponent(_sni.text.trim())}');
    }
    return q.isEmpty ? '' : '?${q.join('&')}';
  }

  void _add() {
    final link = _compose();
    if (link == null) {
      setState(() => _fail = AppLocalizations.of(context).pubManualEmpty);
      return;
    }
    Navigator.pop(context, link);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.pubManualTitle),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _name,
                decoration: InputDecoration(labelText: l.pubManualName),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: _proto,
                decoration: InputDecoration(labelText: l.pubManualProto),
                items: [
                  for (final p in const ['ss', 'vmess', 'vless', 'trojan'])
                    DropdownMenuItem(value: p, child: Text(p)),
                ],
                onChanged: (v) => setState(() {
                  _proto = v ?? 'ss';
                  if (_proto == 'trojan') _tls = 'tls';
                }),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _host,
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(labelText: l.pubManualHost),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _port,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.pubManualPort),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _secret,
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(labelText: l.pubManualSecret),
              ),
              if (_showMethod) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: _method,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(labelText: l.pubManualMethod),
                ),
              ],
              if (_showTransport || _showTls)
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.zero,
                  title: Text(
                    l.pubManualAdvanced,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  children: [
                    if (_showTransport) ...[
                      TextField(
                        controller: _network,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: l.pubManualNetwork,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _path,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(labelText: l.pubManualPath),
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (_showTls)
                      DropdownButtonFormField<String>(
                        initialValue: _tls,
                        decoration: InputDecoration(labelText: l.pubManualTls),
                        items: [
                          DropdownMenuItem(
                            value: 'none',
                            child: Text(l.pubManualTlsOff),
                          ),
                          DropdownMenuItem(
                            value: 'tls',
                            child: Text(l.pubManualTlsTls),
                          ),
                          if (_proto == 'vless')
                            DropdownMenuItem(
                              value: 'reality',
                              child: Text(l.pubManualTlsReality),
                            ),
                        ],
                        onChanged: (v) => setState(() => _tls = v ?? 'none'),
                      ),
                    if (_showTls) const SizedBox(height: 10),
                    TextField(
                      controller: _sni,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: l.pubManualSni),
                    ),
                    if (_showReality) ...[
                      const SizedBox(height: 10),
                      TextField(
                        controller: _pbk,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: l.pubManualRealityKey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _sid,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: l.pubManualRealityID,
                        ),
                      ),
                    ],
                  ],
                ),
              if (_fail.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  _fail,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(onPressed: _add, child: Text(l.pubAdd)),
      ],
    );
  }
}
