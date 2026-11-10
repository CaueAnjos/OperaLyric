import 'dart:async';
import 'dart:math';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'bible.dart';
import 'model.dart';
import 'output_link.dart';
import 'settings.dart';
import 'slide_view.dart';

/// Live Bible mode: type a reference ("John 3:16", "Rom 8:28-30", "Ps 23"),
/// press Enter, and the verse appears in the output window. Then step through
/// verses and chapters with the arrow keys.
///
/// Keys (when the reference box is not focused): Left/Right or PageUp/PageDown
/// previous/next verse, Up/Down previous/next chapter, Esc blanks the output,
/// F11 toggles output fullscreen. Start typing a letter or digit to enter a
/// new reference.
class BiblePage extends StatefulWidget {
  const BiblePage({super.key, required this.settings, required this.onAddToDeck});

  final AppSettings settings;

  /// Called with the slide currently on screen.
  final void Function(Slide slide) onAddToDeck;

  @override
  State<BiblePage> createState() => _BiblePageState();
}

class _BiblePageState extends State<BiblePage> {
  final OutputLink _link = OutputLink();
  final TextEditingController _refCtl = TextEditingController();
  final FocusNode _pageFocus = FocusNode();
  late final FocusNode _refFocus = FocusNode(onKeyEvent: (node, e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    if (e.logicalKey == LogicalKeyboardKey.escape) {
      _pageFocus.requestFocus();
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.pageDown) {
      _step(1);
      return KeyEventResult.handled;
    }
    if (e.logicalKey == LogicalKeyboardKey.pageUp) {
      _step(-1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  });

  final Map<String, Future<Bible>> _cache = {};
  StreamSubscription<Map<String, dynamic>>? _sub;

  Bible? _bible;
  String? _loadedId;
  bool _loading = true;
  String? _loadError;

  Lookup _lookup = const Lookup();
  BibleRef? _cur;
  Slide? _shown;
  late int _span = widget.settings.bibleSpan;
  bool _blank = false;
  bool _outFull = false;
  final List<String> _history = [];
  final Map<String, BibleRef> _historyRefs = {};

  AppSettings get _settings => widget.settings;

  @override
  void initState() {
    super.initState();
    _link.addListener(_rebuild);
    _settings.addListener(_onSettings);
    _sub = _link.events.listen(_onOutputEvent);
    _link.send({'t': 'blank', 'on': false});
    _link.start();
    _refCtl.text = '';
    _loadSelected();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _link.removeListener(_rebuild);
    _settings.removeListener(_onSettings);
    _link.dispose();
    _refCtl.dispose();
    _pageFocus.dispose();
    _refFocus.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  void _onSettings() {
    if (!mounted) return;
    if (_settings.currentBible.id != _loadedId) {
      _loadSelected();
    } else {
      setState(() {});
    }
  }

  void _snack(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(m)));
  }

  // ── Loading ────────────────────────────────────────────────────────────

  Future<void> _loadSelected() async {
    final src = _settings.currentBible;
    _loadedId = src.id;
    final previous = _cur;
    final previousBooks = _bible?.books.length;
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final bible = await (_cache[src.id] ??= loadBible(src));
      if (!mounted || _settings.currentBible.id != src.id) return;
      setState(() {
        _bible = bible;
        _loading = false;
      });
      _onChanged(_refCtl.text);
      // Switching translation keeps the verse on screen when books line up.
      if (previous != null && previousBooks == bible.books.length) {
        final count = bible.verseCount(previous.book, previous.chapter);
        if (previous.from <= count) {
          _display(BibleRef(previous.book, previous.chapter, previous.from, min(previous.to, count)));
        }
      }
    } catch (e) {
      _cache.remove(src.id);
      if (mounted) {
        setState(() {
          _loading = false;
          _bible = null;
          _loadError = 'Could not load ${src.name}: $e';
        });
      }
    }
  }

  Future<void> _import() async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Import a Bible (JSON)',
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    final path = result?.files.first.path;
    if (path == null) return;
    final stem = stripExtension(baseName(path));
    final tag = RegExp(r'^[a-zA-Z]{2,3}[_-](\w+)$').firstMatch(stem)?.group(1) ?? stem;
    final src = BibleSource(
      id: 'file:$path',
      name: stem,
      abbr: tag.length > 8 ? tag.substring(0, 8).toUpperCase() : tag.toUpperCase(),
      path: path,
    );
    try {
      _cache[src.id] = loadBible(src);
      await _cache[src.id];
      _settings.addBible(src);
    } catch (e) {
      _cache.remove(src.id);
      _snack('Could not import ${baseName(path)}: $e');
    }
  }

  // ── Reference input ────────────────────────────────────────────────────

  void _onChanged(String v) {
    setState(() => _lookup = _bible?.parse(v) ?? const Lookup());
  }

  void _submit(String v) {
    final bible = _bible;
    if (bible == null) return;
    final l = bible.parse(v);
    setState(() => _lookup = l);
    final ref = l.ref;
    if (ref != null) {
      _showRef(ref, explicit: l.explicitVerses && ref.to > ref.from);
      _pageFocus.requestFocus();
    } else if (l.candidates.length == 1) {
      _completeBook(l.candidates.single);
    }
  }

  void _completeBook(int index) {
    final name = _bible!.books[index].name;
    _refCtl.value = TextEditingValue(
      text: '$name ',
      selection: TextSelection.collapsed(offset: name.length + 1),
    );
    _refFocus.requestFocus();
    _onChanged(_refCtl.text);
  }

  // ── Showing verses ─────────────────────────────────────────────────────

  void _showRef(BibleRef r, {bool explicit = false}) {
    final bible = _bible!;
    if (explicit) {
      _span = r.to - r.from + 1;
      _display(r);
      return;
    }
    final count = bible.verseCount(r.book, r.chapter);
    _display(BibleRef(r.book, r.chapter, r.from, min(r.from + _span - 1, count)));
  }

  void _display(BibleRef r) {
    final bible = _bible!;
    final slide = bible.slideFor(r, theme: _settings.bibleTheme);
    final text = bible.referenceText(r);
    setState(() {
      _cur = r;
      _shown = slide;
      _history.remove(text);
      _history.insert(0, text);
      if (_history.length > 12) _history.removeLast();
      _historyRefs[text] = r;
      if (_blank) _blank = false;
    });
    _link.send({'t': 'slide', 'slide': slide.toJson()});
    _link.send({'t': 'blank', 'on': false});
    _settings.update(lastRef: text);
  }

  void _step(int dir) {
    final cur = _cur;
    final bible = _bible;
    if (cur == null || bible == null) return;
    final span = cur.to - cur.from + 1;
    var book = cur.book;
    var chapter = cur.chapter;
    if (dir > 0) {
      var from = cur.to + 1;
      if (from > bible.verseCount(book, chapter)) {
        if (chapter < bible.books[book].chapters.length) {
          chapter++;
        } else if (book < bible.books.length - 1) {
          book++;
          chapter = 1;
        } else {
          return;
        }
        from = 1;
      }
      final count = bible.verseCount(book, chapter);
      _display(BibleRef(book, chapter, from, min(from + span - 1, count)));
    } else {
      var to = cur.from - 1;
      if (to < 1) {
        if (chapter > 1) {
          chapter--;
        } else if (book > 0) {
          book--;
          chapter = bible.books[book].chapters.length;
        } else {
          return;
        }
        to = bible.verseCount(book, chapter);
      }
      _display(BibleRef(book, chapter, max(1, to - span + 1), to));
    }
  }

  void _chapterStep(int dir) {
    final cur = _cur;
    final bible = _bible;
    if (cur == null || bible == null) return;
    var book = cur.book;
    var chapter = cur.chapter + dir;
    if (chapter < 1) {
      if (book == 0) return;
      book--;
      chapter = bible.books[book].chapters.length;
    } else if (chapter > bible.books[book].chapters.length) {
      if (book >= bible.books.length - 1) return;
      book++;
      chapter = 1;
    }
    final count = bible.verseCount(book, chapter);
    _display(BibleRef(book, chapter, 1, min(_span, count)));
  }

  void _jumpVerse(int v) {
    final cur = _cur;
    if (cur == null) return;
    final count = _bible!.verseCount(cur.book, cur.chapter);
    _display(BibleRef(cur.book, cur.chapter, v, min(v + _span - 1, count)));
  }

  void _setSpan(int n) {
    _span = n;
    _settings.update(bibleSpan: n);
    final cur = _cur;
    if (cur == null) {
      setState(() {});
      return;
    }
    final count = _bible!.verseCount(cur.book, cur.chapter);
    _display(BibleRef(cur.book, cur.chapter, cur.from, min(cur.from + n - 1, count)));
  }

  void _setTheme(int i) {
    _settings.update(bibleTheme: i);
    final cur = _cur;
    if (cur != null) _display(cur);
  }

  // ── Output window ──────────────────────────────────────────────────────

  void _onOutputEvent(Map<String, dynamic> m) {
    if (m['t'] == 'state') {
      if (mounted) setState(() => _outFull = m['fullscreen'] == true);
    } else if (m['t'] == 'key') {
      switch (m['k']) {
        case 'next':
          _step(1);
        case 'prev':
          _step(-1);
        case 'blank':
          _toggleBlank();
      }
    }
  }

  void _toggleBlank() {
    setState(() => _blank = !_blank);
    _link.send({'t': 'blank', 'on': _blank});
  }

  void _toggleOutputFullscreen() => _link.send({'t': 'fullscreen', 'on': !_outFull});

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is KeyUpEvent) return KeyEventResult.ignored;
    if (_refFocus.hasFocus) return KeyEventResult.ignored;
    final kb = HardwareKeyboard.instance;
    if (kb.isControlPressed || kb.isMetaPressed || kb.isAltPressed) return KeyEventResult.ignored;
    final k = e.logicalKey;

    if (k == LogicalKeyboardKey.arrowRight ||
        k == LogicalKeyboardKey.space ||
        k == LogicalKeyboardKey.pageDown) {
      _step(1);
    } else if (k == LogicalKeyboardKey.arrowLeft || k == LogicalKeyboardKey.pageUp) {
      _step(-1);
    } else if (k == LogicalKeyboardKey.arrowDown) {
      _chapterStep(1);
    } else if (k == LogicalKeyboardKey.arrowUp) {
      _chapterStep(-1);
    } else if (k == LogicalKeyboardKey.escape) {
      _toggleBlank();
    } else if (k == LogicalKeyboardKey.f11) {
      _toggleOutputFullscreen();
    } else {
      // Any letter or digit starts a new reference.
      final ch = e.character;
      if (ch != null && ch.length == 1 && RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(ch)) {
        _refCtl.value = TextEditingValue(text: ch, selection: const TextSelection.collapsed(offset: 1));
        _refFocus.requestFocus();
        _onChanged(ch);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  // ── UI ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final String status;
    final Color dot;
    if (_link.connected) {
      status = 'Output connected';
      dot = Colors.greenAccent;
    } else if (_link.launching) {
      status = 'Opening output\u2026';
      dot = Colors.amber;
    } else {
      status = _link.error ?? 'Output closed';
      dot = Colors.redAccent;
    }

    return Focus(
      focusNode: _pageFocus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Bible'),
          actions: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Text(status),
            const SizedBox(width: 8),
            if (!_link.connected && !_link.launching)
              FilledButton.tonal(onPressed: _link.launch, child: const Text('Open output')),
            const SizedBox(width: 16),
          ],
        ),
        body: LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth >= 900;
            final controls = _controls(cs);
            final preview = _preview(cs);
            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 430, child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: controls)),
                  VerticalDivider(width: 1, color: cs.outlineVariant.withValues(alpha: 0.4)),
                  Expanded(child: Padding(padding: const EdgeInsets.all(16), child: preview)),
                ],
              );
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [preview, const SizedBox(height: 16), controls],
            );
          },
        ),
      ),
    );
  }

  Widget _preview(ColorScheme cs) {
    final shown = _shown;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('On screen', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: shown == null
              ? AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ColoredBox(
                    color: cs.surfaceContainerHigh,
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Type a reference such as John 3:16 and press Enter.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                )
              : Stack(
                  children: [
                    SlideView(shown),
                    if (_blank)
                      Positioned.fill(
                        child: ColoredBox(
                          color: Colors.black.withValues(alpha: 0.75),
                          child: const Center(child: Text('Output is black', style: TextStyle(fontSize: 18))),
                        ),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilterChip(
              avatar: const Icon(Icons.visibility_off_rounded, size: 18),
              label: const Text('Black (Esc)'),
              selected: _blank,
              onSelected: (_) => _toggleBlank(),
            ),
            OutlinedButton.icon(
              onPressed: _link.connected ? _toggleOutputFullscreen : null,
              icon: Icon(_outFull ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded),
              label: Text(_outFull ? 'Exit output fullscreen (F11)' : 'Output fullscreen (F11)'),
            ),
            OutlinedButton.icon(
              onPressed: shown == null
                  ? null
                  : () {
                      widget.onAddToDeck(shown.copyWith(id: newId()));
                      _snack('Added ${shown.title} to the deck');
                    },
              icon: const Icon(Icons.playlist_add_rounded),
              label: const Text('Add to deck'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _controls(ColorScheme cs) {
    final bible = _bible;
    final cur = _cur;
    final current = _settings.currentBible;
    final isImported = current.asset == null;

    final children = <Widget>[
      Row(
        children: [
          Expanded(
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: 'Translation',
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  isDense: true,
                  value: current.id,
                  items: [
                    for (final b in _settings.bibles)
                      DropdownMenuItem(
                        value: b.id,
                        child: Text('${b.abbr} \u00B7 ${b.name}', overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  onChanged: (id) {
                    if (id != null) _settings.update(bibleId: id);
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filledTonal(
            tooltip: 'Import a Bible (JSON)',
            icon: const Icon(Icons.upload_file_rounded),
            onPressed: _import,
          ),
          if (isImported)
            IconButton(
              tooltip: 'Remove this imported Bible',
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _settings.removeBible(current.id),
            ),
        ],
      ),
      const SizedBox(height: 16),
      if (_loading)
        const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()))
      else if (bible == null)
        Text(_loadError ?? 'No Bible loaded.', style: TextStyle(color: cs.error))
      else ...[
        TextField(
          controller: _refCtl,
          focusNode: _refFocus,
          decoration: InputDecoration(
            labelText: 'Reference',
            hintText: 'John 3:16 \u00B7 Rom 8:28-30 \u00B7 Ps 23',
            prefixIcon: const Icon(Icons.search_rounded),
            errorText: _lookup.error,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onChanged: _onChanged,
          onSubmitted: _submit,
        ),
        if (_lookup.candidates.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final i in _lookup.candidates.take(14))
                ActionChip(label: Text(bible.books[i].name), onPressed: () => _completeBook(i)),
            ],
          ),
        ],
        if (_lookup.ref != null) ...[
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () => _submit(_refCtl.text),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text('Show ${bible.referenceText(_lookup.ref!)}'),
          ),
        ],
        const SizedBox(height: 20),
        Text('Verses per slide', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: 1, label: Text('1')),
            ButtonSegment(value: 2, label: Text('2')),
            ButtonSegment(value: 3, label: Text('3')),
            ButtonSegment(value: 4, label: Text('4')),
          ],
          selected: {_span.clamp(1, 4).toInt()},
          onSelectionChanged: (s) => _setSpan(s.first),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            IconButton.filledTonal(
              tooltip: 'Previous chapter (Up)',
              icon: const Icon(Icons.keyboard_double_arrow_left_rounded),
              onPressed: cur == null ? null : () => _chapterStep(-1),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              tooltip: 'Previous verse (Left)',
              icon: const Icon(Icons.chevron_left_rounded),
              onPressed: cur == null ? null : () => _step(-1),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton.icon(
                onPressed: cur == null ? null : () => _step(1),
                icon: const Icon(Icons.chevron_right_rounded),
                label: const Text('Next verse'),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              tooltip: 'Next chapter (Down)',
              icon: const Icon(Icons.keyboard_double_arrow_right_rounded),
              onPressed: cur == null ? null : () => _chapterStep(1),
            ),
          ],
        ),
        if (cur != null) ...[
          const SizedBox(height: 16),
          Text('${bible.books[cur.book].name} ${cur.chapter}',
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var v = 1; v <= bible.verseCount(cur.book, cur.chapter); v++)
                ChoiceChip(
                  label: Text('$v'),
                  selected: v >= cur.from && v <= cur.to,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => _jumpVerse(v),
                ),
            ],
          ),
        ],
        if (_history.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text('Recent', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final h in _history)
                ActionChip(
                  label: Text(h),
                  onPressed: () {
                    final r = _historyRefs[h];
                    if (r != null) _display(r);
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: 20),
        Text('Look', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (var i = 0; i < kThemes.length; i++)
              Tooltip(
                message: kThemes[i].name,
                child: GestureDetector(
                  onTap: () => _setTheme(i),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: kThemes[i].gradient,
                      ),
                      border: Border.all(
                        color: _settings.bibleTheme == i
                            ? cs.primary
                            : cs.outlineVariant.withValues(alpha: 0.6),
                        width: _settings.bibleTheme == i ? 3 : 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}
