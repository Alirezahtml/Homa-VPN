import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'public_page.dart';

/// The X-ray page: the public connection's own room, outside the settings'
/// group. The engine switch, the servers the user brings — subscriptions
/// and pasted links of ss, vmess, vless, and trojan —, their latencies,
/// and the real-traffic probe stand here, the same widget the settings
/// panel used to carry inline, with the page's room to breathe. The core
/// seeds the default subscription on start, so a first visit already has
/// servers to test and pick from.
class XrayPage extends StatelessWidget {
  const XrayPage({super.key, required this.core});

  final CoreController core;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.xrayTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l.publicEngineHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            PublicEngine(core: core),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
