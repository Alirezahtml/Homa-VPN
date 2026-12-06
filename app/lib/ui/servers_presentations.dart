// The servers list's own presentations: the designs do not share one
// list — each wears its own, the way each wears its own cards, headers
// and flags. The choice's machinery (the search, the delays, the busy
// states) stays the page's; what changes is how the places stand:
//
// - the monochrome's grid of tiles (the page's own default);
// - the ios's inset grouped table — the system settings' own list, the
//   hairline inset separators, the checkmark at the chosen row's end;
// - the gazette's ruled page — the paper's own region index, the serif
//   names, the dot leaders, the delay at every line's end, the chosen
//   line's bullet and red ink;
// - the pixel's tonal cards — Material You's own big filled rows, the
//   state layer speaking, no line at all;
// - the bento's board — the very-round tiles the box lays out, the
//   chosen one framed in the tangerine.
library;

import 'package:material_ui/material_ui.dart';

import '../core/models.dart';
import '../l10n/app_localizations.dart';
import 'design.dart';
import 'design_style.dart';
import 'flag_modes.dart' show flagArt;
import 'ur_kit.dart' show UrEntrance, UrTokens;
import 'widgets.dart'
    show CountryFlag, HomaTypefaces, delayColor, typefacesOf;

/// One place as the list reads it: the entry itself, the name in the
/// page's language, and the row's own states (the page's choice, the
/// choice being saved).
class ServerRow {
  const ServerRow({
    required this.location,
    required this.name,
    required this.selected,
    required this.busy,
  });

  final Location location;
  final String name;
  final bool selected;
  final bool busy;
}

/// The servers list, in the design's own presentation. The page hands
/// the rows and the two callbacks; the design decides what a row looks
/// like and how the list scrolls.
Widget serversListFor(
  BuildContext context, {
  required List<ServerRow> rows,
  required ValueChanged<Location> onChoose,
}) {
  final key = AppDesign.current.key;
  return switch (key) {
    'ur' => _UrServerList(rows: rows, onChoose: onChoose),
    'ios' => _IosServerList(rows: rows, onChoose: onChoose),
    'gazette' => _GazetteServerList(rows: rows, onChoose: onChoose),
    'pixel' => _PixelServerList(rows: rows, onChoose: onChoose),
    'bento' => _BentoServerList(rows: rows, onChoose: onChoose),
    _ => _TileServerList(rows: rows, onChoose: onChoose),
  };
}

// ---------------------------------------------------------------------------
// The ur's own tiles — the near-black cards with the hairline edge, the
// chosen seat ringed in the pink.
// ---------------------------------------------------------------------------

class _UrServerList extends StatelessWidget {
  const _UrServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 260,
        mainAxisExtent: 92,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: rows.length,
      itemBuilder: (context, i) {
        final row = rows[i];
        return UrEntrance(
          index: i.clamp(0, 10),
          child: _UrServerTile(row: row, onChoose: () => onChoose(row.location)),
        );
      },
    );
  }
}

class _UrServerTile extends StatelessWidget {
  const _UrServerTile({required this.row, required this.onChoose});

  final ServerRow row;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final selected = row.selected;
    return Material(
      color: selected
          ? UrTokens.pink.withValues(alpha: 0.08)
          : UrTokens.bgTinted,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected
              ? UrTokens.pink.withValues(alpha: 0.75)
              : UrTokens.border,
          width: selected ? 1.4 : 1,
        ),
      ),
      child: InkWell(
        onTap: onChoose,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CountryFlag(code: row.location.code, width: 34),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      row.name,
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.25,
                        fontWeight: FontWeight.w600,
                        color: UrTokens.ink,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // The state's seat is the busy row's spinner or the
                  // chosen row's check — an idle row gives the name its
                  // room, so a short name never breaks mid-word.
                  if (row.busy)
                     SizedBox.square(
                      dimension: 20,
                      child: Padding(
                        padding: EdgeInsets.all(3),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: UrTokens.muted,
                        ),
                      ),
                    )
                  else if (selected) ...[
                    const SizedBox(width: 6),
                     Icon(
                      Icons.check_circle_rounded,
                      size: 20,
                      color: UrTokens.pink,
                    ),
                  ],
                ],
              ),
              const Spacer(),
              _UrDelayBadge(location: row.location, selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

/// The delay's badge, the ur's own: the measured figure in its own
/// color over a pill of the same ink, the unanswered rows' dash quiet.
class _UrDelayBadge extends StatelessWidget {
  const _UrDelayBadge({required this.location, this.selected = false});

  final Location location;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final loc = location;
    final (text, color) = loc.answered
        ? (l.milliseconds(loc.pingMs), delayColor(loc.pingMs))
        : loc.pingError.isNotEmpty
        ? (l.noAnswer, UrTokens.muted)
        : ('—', UrTokens.muted);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: selected ? 0.16 : 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          height: 1.15,
          fontWeight: FontWeight.w700,
          letterSpacing: scriptSpacing(text, 0.2),
          color: color,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The monochrome's own grid of tiles — the page's default list.
// ---------------------------------------------------------------------------

class _TileServerList extends StatelessWidget {
  const _TileServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    final style = DesignStyle.of(context);
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 260,
        // two lines of name above the delay badge: the place reads whole,
        // however wide the language bends it
        mainAxisExtent: 92,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: rows.length,
      itemBuilder: (context, i) {
        final row = rows[i];
        return Material(
          color: row.selected
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.08)
              : Theme.of(context).colorScheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(style.listRadius),
            side: BorderSide(
              color: row.selected
                  ? Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.7)
                  : Theme.of(context).colorScheme.outlineVariant,
              width: row.selected ? 1.6 : 1,
            ),
          ),
          child: InkWell(
            onTap: () => onChoose(row.location),
            borderRadius: BorderRadius.circular(style.listRadius),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CountryFlag(code: row.location.code, width: 34),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          row.name,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontWeight: row.selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                          // the tile's own two lines carry every name
                          // the world has; beyond them the ellipsis is a
                          // guard the map never reaches
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      SizedBox.square(
                        dimension: 20,
                        child: row.busy
                            ? const Padding(
                                padding: EdgeInsets.all(3),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : row.selected
                            ? Icon(
                                Icons.check_circle_rounded,
                                size: 20,
                                color: Theme.of(context).colorScheme.primary,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ServerDelayBadge(location: row.location),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// The ios's inset grouped table.
// ---------------------------------------------------------------------------

class _IosServerList extends StatelessWidget {
  const _IosServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final look = AppDesign.current.look(dark);
    return Material(
      color: look.homeCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: look.homeCardBorder.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 0.5,
                indent: 56,
                color: look.homeCardBorder.withValues(alpha: 0.55),
              ),
            _iosRow(context, rows[i], look),
          ],
        ],
      ),
    );
  }

  Widget _iosRow(BuildContext context, ServerRow row, DesignLook look) {
    final theme = Theme.of(context);
    final style = DesignStyle.of(context);
    final blue = style.navActive;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onChoose(row.location),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 9, 12, 9),
          child: Row(
            children: [
              ClipOval(
                child: SizedBox.square(
                  dimension: 28,
                  child: flagArt(context, row.location.code, 28, 28,
                      cover: true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  // the server's own name, whole: it wraps
                  row.name,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: row.selected ? FontWeight.w700 : FontWeight.w500,
                    color: look.ink,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ServerDelayBadge(location: row.location, quiet: true),
              // The chosen row's checkmark, the system's own mark — and
              // a busy row's spinner in its seat while the choice saves.
              const SizedBox(width: 6),
              SizedBox.square(
                dimension: 20,
                child: row.busy
                    ? const Padding(
                        padding: EdgeInsets.all(3),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : row.selected
                    ? Icon(Icons.check_rounded, size: 20, color: blue)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The gazette's ruled page: the paper's own region index.
// ---------------------------------------------------------------------------

class _GazetteServerList extends StatelessWidget {
  const _GazetteServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final look = AppDesign.current.look(dark);
    final typefaces = typefacesOf(context);
    final style = DesignStyle.of(context);
    final red = style.danger;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: look.homeCardBorder, width: 1.1),
      ),
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 0.7,
                color: look.homeCardBorder.withValues(alpha: 0.5),
              ),
            _paperRow(context, rows[i], look, typefaces, red),
          ],
        ],
      ),
    );
  }

  Widget _paperRow(
    BuildContext context,
    ServerRow row,
    DesignLook look,
    HomaTypefaces typefaces,
    Color red,
  ) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final lineInk = row.selected ? red : look.ink;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onChoose(row.location),
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              // The chosen line's bullet: the print's own mark.
              SizedBox(
                width: 12,
                child: row.selected
                    ? Center(
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: red,
                          ),
                        ),
                      )
                    : null,
              ),
              Expanded(
                flex: 5,
                child: Text(
                  // the server's own name, whole: it wraps
                  row.name,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.1,
                    fontWeight: row.selected
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: lineInk,
                    fontFamily: typefaces.display,
                    fontFamilyFallback: typefaces.displayFallback,
                  ),
                ),
              ),
              // The dot leader: the paper's own thread to the figure.
              Expanded(
                flex: 2,
                child: Divider(
                  color: look.muted.withValues(alpha: 0.4),
                  thickness: 1,
                  height: 1,
                ),
              ),
              const SizedBox(width: 8),
              // The delay at the line's end, the way the index prints
              // its figures — and the busy row's small press.
              SizedBox.square(
                dimension: 16,
                child: row.busy
                    ? const Padding(
                        padding: EdgeInsets.all(2),
                        child: CircularProgressIndicator(strokeWidth: 1.6),
                      )
                    : const SizedBox.shrink(),
              ),
              const SizedBox(width: 6),
              Text(
                row.location.answered
                    ? l.milliseconds(row.location.pingMs)
                    : row.location.pingError.isNotEmpty
                    ? l.noAnswer
                    : '—',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: row.selected
                      ? red
                      : (row.location.answered
                            ? delayColor(row.location.pingMs)
                            : look.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The pixel's tonal cards.
// ---------------------------------------------------------------------------

class _PixelServerList extends StatelessWidget {
  const _PixelServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < rows.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == rows.length - 1 ? 0 : 10),
            child: Material(
              color: rows[i].selected
                  ? Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.10)
                  : Theme.of(context).colorScheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              clipBehavior: Clip.antiAlias,
              elevation: 0,
              child: InkWell(
                onTap: () => onChoose(rows[i].location),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    16,
                    13,
                    14,
                    13,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.08),
                        ),
                        clipBehavior: Clip.antiAlias,
                        padding: const EdgeInsets.all(3),
                        child: flagArt(
                          context,
                          rows[i].location.code,
                          38,
                          28,
                          cover: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          // the server's own name, whole: it wraps
                          rows[i].name,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: rows[i].selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ServerDelayBadge(location: rows[i].location),
                      const SizedBox(width: 8),
                      SizedBox.square(
                        dimension: 22,
                        child: rows[i].busy
                            ? const Padding(
                                padding: EdgeInsets.all(4),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : rows[i].selected
                            ? Icon(
                                Icons.check_circle_rounded,
                                size: 22,
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// The bento's board of tiles.
// ---------------------------------------------------------------------------

class _BentoServerList extends StatelessWidget {
  const _BentoServerList({required this.rows, required this.onChoose});

  final List<ServerRow> rows;
  final ValueChanged<Location> onChoose;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final look = AppDesign.current.look(dark);
    final style = DesignStyle.of(context);
    final tangerine = style.navActive;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        mainAxisExtent: 92,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: rows.length,
      itemBuilder: (context, i) {
        final row = rows[i];
        return Material(
          color: look.homeCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: row.selected
                  ? tangerine
                  : look.homeCardBorder.withValues(alpha: 0.8),
              width: row.selected ? 2 : 1.1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          elevation: 0,
          child: InkWell(
            onTap: () => onChoose(row.location),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(9),
                        child: SizedBox.square(
                          dimension: 30,
                          child: flagArt(
                            context,
                            row.location.code,
                            30,
                            30,
                            cover: true,
                          ),
                        ),
                      ),
                      const Spacer(),
                      SizedBox.square(
                        dimension: 20,
                        child: row.busy
                            ? const Padding(
                                padding: EdgeInsets.all(3),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : row.selected
                            ? Icon(
                                Icons.check_rounded,
                                size: 20,
                                color: tangerine,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  Text(
                    // the server's own name, whole: it wraps
                    row.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: row.selected ? tangerine : look.ink,
                    ),
                  ),
                  ServerDelayBadge(location: row.location),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// The shared furniture: the flag, the delay's badge.
// ---------------------------------------------------------------------------

/// The delay's badge, shared by every presentation: the measured figure
/// in its own color, the spinner while the numbers are being made. The
/// quiet cut drops the pill's fill (the ios table wears the bare
/// figure), the loud one keeps it.
class ServerDelayBadge extends StatelessWidget {
  const ServerDelayBadge({
    super.key,
    required this.location,
    this.quiet = false,
  });

  final Location location;
  final bool quiet;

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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: quiet
          ? null
          : BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
      child: Text(
        text,
        style: theme.textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
