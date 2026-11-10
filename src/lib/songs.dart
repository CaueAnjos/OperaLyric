import 'dart:math';

import 'package:flutter/material.dart';

import 'model.dart';

/// Turns pasted lyrics into lyrics slides.
///
/// Lyrics format:
///
///     [Verse 1]
///     Amazing grace, how sweet the sound
///     That saved a wretch like me
///
///     [Chorus]
///     ...
///
/// * A line like `[Chorus]` starts a section. A blank line splits a section
///   into separate slides, and long blocks are split to fit "lines per slide".
/// * A section is written once. Naming it again, by a bare `[Chorus]` header
///   or in the order field, makes a repeat slide that follows the original, so
///   fixing the chorus once fixes it everywhere.
/// * Order (optional) is a comma list such as `V1, C, V2, C, B, C`. Short codes
///   work: V1 = Verse 1, C = Chorus, B = Bridge, PC = Pre-Chorus.
class SongResult {
  const SongResult(this.slides, this.warnings);
  final List<Slide> slides;
  final List<String> warnings;
}

String _key(String s) => s.toLowerCase().replaceAll(RegExp(r'[\s.\-]'), '');

String _code(String label) {
  final m = RegExp(r'^(.*?)(\d+)?$').firstMatch(label.trim())!;
  final words = m.group(1)!.trim().split(RegExp(r'[\s\-]+')).where((w) => w.isNotEmpty);
  return words.map((w) => w[0]).join().toLowerCase() + (m.group(2) ?? '');
}

List<List<String>> _chunks(List<String> lines, int maxLines) {
  if (lines.length <= maxLines) return [lines];
  final n = (lines.length / maxLines).ceil();
  final size = (lines.length / n).ceil();
  return [for (var i = 0; i < lines.length; i += size) lines.sublist(i, min(i + size, lines.length))];
}

SongResult buildSong({
  required String title,
  required String author,
  required String lyrics,
  required String order,
  required int linesPerSlide,
  required int theme,
  required bool titleSlide,
}) {
  final warnings = <String>[];
  final header = RegExp(r'^\s*\[(.+?)\]\s*:?\s*$');

  final defs = <String, List<List<String>>>{};
  final labelOf = <String, String>{};
  final written = <String>[];
  String? cur;
  var para = <String>[];
  var skip = false;

  void flush() {
    if (cur != null && para.isNotEmpty) defs[cur]!.add(para);
    para = [];
  }

  for (final line in lyrics.replaceAll('\r\n', '\n').split('\n')) {
    final m = header.firstMatch(line);
    if (m != null) {
      flush();
      final label = m.group(1)!.trim();
      final key = _key(label);
      // A label that already has lyrics is a repeat: ignore any text under it.
      skip = defs[key]?.isNotEmpty ?? false;
      cur = key;
      labelOf.putIfAbsent(key, () => label);
      defs.putIfAbsent(key, () => []);
      written.add(key);
      continue;
    }
    if (skip) continue;
    if (line.trim().isEmpty) {
      flush();
      continue;
    }
    if (cur == null) {
      cur = _key('Verse');
      labelOf.putIfAbsent(cur, () => 'Verse');
      defs.putIfAbsent(cur, () => []);
      written.add(cur);
    }
    para.add(line.trim());
  }
  flush();

  // Resolve the playing order.
  final lookup = <String, String>{};
  for (final key in defs.keys) {
    lookup[key] = key;
  }
  for (final key in defs.keys) {
    lookup.putIfAbsent(_key(_code(labelOf[key]!)), () => key);
  }

  var sequence = written;
  if (order.trim().isNotEmpty) {
    var tokens = order.split(RegExp(r'[,;\n]')).map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
    if (tokens.length == 1 && tokens.single.contains(' ')) {
      final spaced = tokens.single.split(RegExp(r'\s+'));
      if (spaced.every((t) => lookup.containsKey(_key(t)))) tokens = spaced;
    }
    sequence = [];
    for (final t in tokens) {
      final key = lookup[_key(t)];
      if (key == null) {
        warnings.add('Order: no section called \u201C$t\u201D');
      } else {
        sequence.add(key);
      }
    }
  }

  final songTitle = author.trim().isEmpty ? title.trim() : '${title.trim()} \u2014 ${author.trim()}';
  final slides = <Slide>[];
  if (titleSlide && title.trim().isNotEmpty) {
    slides.add(Slide(
      id: newId(),
      layout: SlideLayout.title,
      title: title.trim(),
      body: author.trim(),
      theme: theme,
    ));
  }

  final seen = <String>{};
  for (final key in sequence) {
    final parts = [for (final p in defs[key]!) ..._chunks(p, linesPerSlide)];
    if (parts.isEmpty) {
      warnings.add('\u201C${labelOf[key]}\u201D has no lyrics');
      continue;
    }
    final first = seen.add(key);
    for (var i = 0; i < parts.length; i++) {
      final label = parts.length == 1 ? labelOf[key]! : '${labelOf[key]} (${i + 1}/${parts.length})';
      slides.add(first
          ? Slide(
              id: newId(),
              layout: SlideLayout.lyrics,
              title: songTitle,
              label: label,
              body: parts[i].join('\n'),
              theme: theme,
            )
          : Slide(
              id: newId(),
              layout: SlideLayout.lyrics,
              title: songTitle,
              ref: label,
              theme: theme,
            ));
    }
  }
  return SongResult(slides, warnings);
}

/// Dialog that returns the slides to insert, or null when cancelled.
Future<List<Slide>?> showSongDialog(BuildContext context) {
  return showDialog<List<Slide>>(context: context, builder: (_) => const _SongDialog());
}

class _SongDialog extends StatefulWidget {
  const _SongDialog();
  @override
  State<_SongDialog> createState() => _SongDialogState();
}

class _SongDialogState extends State<_SongDialog> {
  final _title = TextEditingController();
  final _author = TextEditingController();
  final _lyrics = TextEditingController();
  final _order = TextEditingController();
  int _lines = 4;
  int _theme = kStageTheme;
  bool _titleSlide = false;

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _lyrics.dispose();
    _order.dispose();
    super.dispose();
  }

  SongResult get _result => buildSong(
        title: _title.text,
        author: _author.text,
        lyrics: _lyrics.text,
        order: _order.text,
        linesPerSlide: _lines,
        theme: _theme,
        titleSlide: _titleSlide,
      );

  InputDecoration _deco(String label, {String? hint, String? helper}) => InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        alignLabelWithHint: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final result = _result;
    return AlertDialog(
      title: const Text('Add a song'),
      content: SizedBox(
        width: 580,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _title,
                      autofocus: true,
                      decoration: _deco('Song title'),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _author,
                      decoration: _deco('Author (optional)'),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _lyrics,
                minLines: 10,
                maxLines: 14,
                style: const TextStyle(fontFamily: 'monospace'),
                decoration: _deco(
                  'Lyrics',
                  hint: '[Verse 1]\nFirst line\nSecond line\n\n[Chorus]\nChorus line\nChorus line',
                  helper: 'Mark sections with [Verse 1], [Chorus]\u2026 A blank line starts a new slide.',
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _order,
                decoration: _deco(
                  'Order (optional)',
                  hint: 'V1, C, V2, C, B, C',
                  helper: 'Repeated sections follow the original. Empty = as written.',
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: InputDecorator(
                      decoration: _deco('Lines per slide'),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          isDense: true,
                          isExpanded: true,
                          value: _lines,
                          items: [
                            for (final n in [2, 3, 4, 5, 6]) DropdownMenuItem(value: n, child: Text('$n')),
                          ],
                          onChanged: (v) => setState(() => _lines = v ?? 4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputDecorator(
                      decoration: _deco('Look'),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          isDense: true,
                          isExpanded: true,
                          value: _theme,
                          items: [
                            for (var i = 0; i < kThemes.length; i++)
                              DropdownMenuItem(value: i, child: Text(kThemes[i].name)),
                          ],
                          onChanged: (v) => setState(() => _theme = v ?? kStageTheme),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text('Start with a title slide'),
                value: _titleSlide,
                onChanged: (v) => setState(() => _titleSlide = v ?? false),
              ),
              const SizedBox(height: 4),
              Text(
                result.slides.isEmpty
                    ? 'Nothing to add yet'
                    : '${result.slides.length} ${result.slides.length == 1 ? 'slide' : 'slides'}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              for (final w in result.warnings)
                Text(w, style: TextStyle(color: cs.error, fontSize: 12)),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: result.slides.isEmpty ? null : () => Navigator.pop(context, result.slides),
          child: const Text('Add to deck'),
        ),
      ],
    );
  }
}
