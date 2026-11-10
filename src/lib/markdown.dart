import 'dart:io';

import 'indexing.dart';
import 'model.dart';

/// Reads and writes decks as plain Markdown.
///
/// One file is one deck. Slides are separated by a line containing only `---`.
/// Each slide may start with a directive comment:
///
///     <!-- layout: bullets; theme: Lagoon -->
///     # Slide title
///
///     - first point
///     - second point
///
/// Directive values may be quoted (`label: "Verse 1"`). `index:` adds a search
/// key to the slide and may be repeated: `index: "Jo1:1"; index: "John 1:1"`.
/// Layouts:
///
/// * `title`, `bullets`, `quote` as before
/// * `lyrics`: `# Song title`, then one lyric per line. `label` is the section
///   name ("Chorus"). `ref: "Chorus"` repeats an earlier section.
/// * `bible`: `# John 3:16`, then one verse per line, each starting with its
///   number. `label` is the translation.
///
/// Without a directive the layout is inferred: `> text` is a quote, `- text`
/// is a bullet list, anything else is a title slide.
abstract final class MarkdownDeck {
  static final _separator = RegExp(r'^\s*---+\s*$');
  static final _directive = RegExp(r'^<!--(.*)-->$');
  static final _heading = RegExp(r'^#{1,6}\s+(.*)$');
  static final _bullet = RegExp(r'^\s*(?:[-*+]|\d+\.)\s+');
  static final _frontMatterLine = RegExp(r'^[\w-]+:(\s|$)');
  static final _pair = RegExp(r'(\w+)\s*:\s*("(?:[^"\\]|\\.)*"|[^;,]*)');

  // ── Encode ─────────────────────────────────────────────────────────────

  static String encode(List<Slide> slides) {
    final out = StringBuffer();
    for (var i = 0; i < slides.length; i++) {
      if (i > 0) out.write('\n---\n\n');
      out.write(_encodeSlide(slides[i]));
    }
    out.write('\n');
    return out.toString();
  }

  static String _encodeSlide(Slide s) {
    final theme = kThemes[s.theme.clamp(0, kThemes.length - 1).toInt()];
    final head = StringBuffer('<!-- layout: ${s.layout.name}; theme: ${theme.name}');
    if (s.label.trim().isNotEmpty) head.write('; label: ${_quote(s.label.trim())}');
    if (s.ref != null) head.write('; ref: ${_quote(s.ref!.trim())}');
    for (final k in s.indexes) {
      final clean = sanitizeIndex(k);
      if (clean.isNotEmpty) head.write('; index: ${_quote(clean)}');
    }
    head.write(' -->');
    final lines = <String>[head.toString()];
    final body = s.body.split('\n').map((l) => l.trimRight()).where((l) => l.isNotEmpty);

    switch (s.layout) {
      case SlideLayout.title:
        if (s.title.trim().isNotEmpty) lines.add('# ${s.title.trim()}');
        if (body.isNotEmpty) {
          lines.add('');
          lines.addAll(body);
        }
      case SlideLayout.bullets:
        if (s.title.trim().isNotEmpty) lines.add('# ${s.title.trim()}');
        if (body.isNotEmpty) {
          lines.add('');
          lines.addAll(body.map((l) => '- $l'));
        }
      case SlideLayout.quote:
        if (body.isNotEmpty) {
          lines.add('');
          lines.addAll(body.map((l) => '> $l'));
        }
        if (s.title.trim().isNotEmpty) {
          lines.add('');
          lines.add('\u2014 ${s.title.trim()}');
        }
      case SlideLayout.lyrics:
      case SlideLayout.bible:
        if (s.title.trim().isNotEmpty) lines.add('# ${s.title.trim()}');
        if (s.ref == null && body.isNotEmpty) {
          lines.add('');
          lines.addAll(body);
        }
    }
    return lines.join('\n');
  }

  static String _quote(String v) {
    final clean = v.replaceAll('\n', ' ').replaceAll('-->', '-- >');
    return '"${clean.replaceAll('\\', '\\\\').replaceAll('"', '\\"')}"';
  }

  // ── Decode ─────────────────────────────────────────────────────────────

  static List<Slide> decode(String text) {
    final lines = text.replaceAll('\r\n', '\n').split('\n');
    final chunks = <List<String>>[[]];
    for (final line in lines) {
      if (_separator.hasMatch(line)) {
        chunks.add([]);
      } else {
        chunks.last.add(line);
      }
    }

    // A file that opens with `---` key: value `---` has YAML front matter.
    // Skip it instead of turning it into a slide.
    final startsWithRule = lines.isNotEmpty && _separator.hasMatch(lines.first);
    if (startsWithRule && chunks.length > 2) {
      final meta = chunks[1].where((l) => l.trim().isNotEmpty).toList();
      if (meta.isNotEmpty && meta.every(_frontMatterLine.hasMatch)) chunks.removeAt(1);
    }

    final slides = <Slide>[];
    for (final chunk in chunks) {
      final slide = _decodeSlide(chunk);
      if (slide != null) slides.add(slide);
    }
    return slides;
  }

  static Slide? _decodeSlide(List<String> lines) {
    String? layoutName;
    String? themeName;
    String label = '';
    String? ref;
    final indexes = <String>[];
    var hasDirective = false;
    var title = '';
    final body = <String>[];

    for (final raw in lines) {
      final line = raw.trimRight();
      final d = _directive.firstMatch(line.trim());
      if (d != null) {
        hasDirective = true;
        for (final m in _pair.allMatches(d.group(1)!)) {
          final key = m.group(1)!.toLowerCase();
          var value = m.group(2)!.trim();
          if (value.length >= 2 && value.startsWith('"') && value.endsWith('"')) {
            value = value
                .substring(1, value.length - 1)
                .replaceAllMapped(RegExp(r'\\(.)'), (x) => x.group(1)!);
          }
          switch (key) {
            case 'layout':
              layoutName = value.toLowerCase();
            case 'theme':
              themeName = value;
            case 'label':
              label = value;
            case 'ref':
              ref = value;
            case 'index':
              final clean = sanitizeIndex(value);
              final dup = indexes.any((k) => normalizeIndex(k) == normalizeIndex(clean));
              if (clean.isNotEmpty && !dup) indexes.add(clean);
          }
        }
        continue;
      }
      final h = _heading.firstMatch(line);
      if (h != null && title.isEmpty) {
        title = h.group(1)!.trim();
        continue;
      }
      body.add(line);
    }

    final content = body.where((l) => l.trim().isNotEmpty).toList();
    if (!hasDirective && title.isEmpty && content.isEmpty) return null;

    final layout = SlideLayout.values.asNameMap()[layoutName] ??
        (ref != null
            ? SlideLayout.lyrics
            : content.any((l) => l.trimLeft().startsWith('>'))
            ? SlideLayout.quote
            : content.any(_bullet.hasMatch)
                ? SlideLayout.bullets
                : SlideLayout.title);

    var text = '';
    switch (layout) {
      case SlideLayout.title:
      case SlideLayout.lyrics:
      case SlideLayout.bible:
        text = content.map((l) => l.trim()).join('\n');
      case SlideLayout.bullets:
        text = content.map((l) => l.replaceFirst(_bullet, '').trim()).join('\n');
      case SlideLayout.quote:
        final quote = <String>[];
        String? attribution;
        for (final l in content) {
          final t = l.trim();
          if (t.startsWith('\u2014') || t.startsWith('--')) {
            attribution = t.replaceFirst(RegExp(r'^(\u2014|--+)\s*'), '');
          } else {
            quote.add(t.replaceFirst(RegExp(r'^>\s?'), ''));
          }
        }
        text = quote.join('\n');
        title = attribution ?? title;
    }

    return Slide(
      id: newId(),
      title: title,
      body: ref != null ? '' : text,
      label: label,
      layout: layout,
      theme: _themeIndex(themeName),
      ref: ref,
      indexes: indexes,
    );
  }

  static int _themeIndex(String? v) {
    if (v == null) return 0;
    final byName = kThemes.indexWhere((t) => t.name.toLowerCase() == v.toLowerCase());
    if (byName >= 0) return byName;
    final n = int.tryParse(v);
    return n == null ? 0 : n.clamp(0, kThemes.length - 1).toInt();
  }
}

// ─────────────────────────────────────────────────────────────────────────
// File helpers
// ─────────────────────────────────────────────────────────────────────────

/// Reads slides from a Markdown file. Throws if it has none.
Future<List<Slide>> readSlidesFile(String path) async {
  final slides = MarkdownDeck.decode(await File(path).readAsString());
  if (slides.isEmpty) throw FormatException('No slides found in ${baseName(path)}');
  return slides;
}

Future<void> openDeckFile(Deck deck, String path) async {
  deck.replaceAll(await readSlidesFile(path), path: path);
}

Future<void> saveDeckFile(Deck deck, String path) async {
  await File(path).writeAsString(MarkdownDeck.encode(deck.slides));
  deck.markSaved(path);
}
