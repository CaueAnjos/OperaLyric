import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'index_panel.dart';
import 'indexing.dart';
import 'model.dart';
import 'output_link.dart';
import 'slide_view.dart';

/// Presenter view: this window is for the operator, the audience sees the
/// separate output window.
///
/// Keys: arrows/space/PageUp/PageDown move, B blanks the output, F toggles
/// output fullscreen, Esc ends. Type a number and press Enter to jump to a slide,
/// or press / to look a slide up by its index (for example Jo1:1).
class PresenterPage extends StatefulWidget {
  const PresenterPage({
    super.key,
    required this.slides,
    this.sources,
    this.start = 0,
    this.outputDisplayId,
    this.outputFullscreen = false,
  });

  /// Monitor for the output window, and whether it goes fullscreen there.
  final String? outputDisplayId;
  final bool outputFullscreen;

  /// Slides as they will be shown (repeat sections already resolved).
  final List<Slide> slides;
  final List<String>? sources;
  final int start;

  @override
  State<PresenterPage> createState() => _PresenterPageState();
}

class _PresenterPageState extends State<PresenterPage> {
  static const double _rowExtent = 96;

  late final OutputLink _link = OutputLink(
    displayId: widget.outputDisplayId,
    fullscreen: widget.outputFullscreen,
  );
  late final List<IndexEntry> _entries = buildIndex(widget.slides);
  final FocusNode _indexFocus = FocusNode();
  bool _showIndex = false;
  final FocusNode _pageFocus = FocusNode();
  final TextEditingController _goCtl = TextEditingController();
  final ScrollController _scroll = ScrollController();
  late final FocusNode _goFocus = FocusNode(onKeyEvent: (node, e) {
    if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.escape) {
      _goCtl.clear();
      _pageFocus.requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  });

  late int _i;
  bool _blank = false;
  bool _outFull = false;
  Duration _elapsed = Duration.zero;
  Timer? _clock;
  StreamSubscription<Map<String, dynamic>>? _sub;

  List<Slide> get _slides => widget.slides;
  int get _n => _slides.length;

  @override
  void initState() {
    super.initState();
    _i = widget.start.clamp(0, _n - 1).toInt();
    _link.addListener(_rebuild);
    _sub = _link.events.listen(_onOutputEvent);
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsed += const Duration(seconds: 1));
    });
    _link.send({'t': 'slide', 'slide': _slides[_i].toJson()});
    _link.send({'t': 'blank', 'on': false});
    _link.start();
  }

  @override
  void dispose() {
    _clock?.cancel();
    _sub?.cancel();
    _link.removeListener(_rebuild);
    _link.dispose();
    _pageFocus.dispose();
    _indexFocus.dispose();
    _goFocus.dispose();
    _goCtl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  void _onOutputEvent(Map<String, dynamic> m) {
    if (m['t'] == 'state') {
      if (mounted) setState(() => _outFull = m['fullscreen'] == true);
    } else if (m['t'] == 'key') {
      switch (m['k']) {
        case 'next':
          _goTo(_i + 1);
        case 'prev':
          _goTo(_i - 1);
        case 'blank':
          _toggleBlank();
      }
    }
  }

  void _goTo(int target) {
    final t = target.clamp(0, _n - 1).toInt();
    if (_blank) _setBlank(false);
    if (t == _i) return;
    setState(() => _i = t);
    _link.send({'t': 'slide', 'slide': _slides[t].toJson()});
    _scrollToCurrent();
  }

  void _setBlank(bool on) {
    setState(() => _blank = on);
    _link.send({'t': 'blank', 'on': on});
  }

  void _toggleBlank() => _setBlank(!_blank);

  void _toggleOutputFullscreen() => _link.send({'t': 'fullscreen', 'on': !_outFull});

  void _scrollToCurrent() {
    if (!_scroll.hasClients) return;
    final target = (_i * _rowExtent - _rowExtent).clamp(0, _scroll.position.maxScrollExtent).toDouble();
    _scroll.animateTo(target, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  void _openIndex() {
    setState(() => _showIndex = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _indexFocus.requestFocus();
    });
  }

  Widget _indexPanel(ColorScheme cs) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: IndexSearchPanel(
          entries: _entries,
          slides: _slides,
          sources: widget.sources,
          focusNode: _indexFocus,
          onJump: (slide) {
            _goTo(slide);
            _pageFocus.requestFocus();
          },
          onClose: _pageFocus.requestFocus,
        ),
      ),
    );
  }

  void _submitGo(String v) {
    final n = int.tryParse(v);
    if (n != null) _goTo(n - 1);
    _goCtl.clear();
    _pageFocus.requestFocus();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is KeyUpEvent) return KeyEventResult.ignored;
    if (_goFocus.hasFocus || _indexFocus.hasFocus) return KeyEventResult.ignored;
    final k = e.logicalKey;

    // / (or Ctrl/Cmd+F) opens the index search.
    final mod = HardwareKeyboard.instance.isControlPressed || HardwareKeyboard.instance.isMetaPressed;
    if (k == LogicalKeyboardKey.slash || (mod && k == LogicalKeyboardKey.keyF)) {
      _openIndex();
      return KeyEventResult.handled;
    }

    // A digit starts "go to slide": move into the field with that digit typed.
    final ch = e.character;
    if (ch != null && ch.length == 1 && ch.codeUnitAt(0) >= 48 && ch.codeUnitAt(0) <= 57) {
      _goCtl.value = TextEditingValue(text: ch, selection: const TextSelection.collapsed(offset: 1));
      _goFocus.requestFocus();
      return KeyEventResult.handled;
    }

    if (k == LogicalKeyboardKey.arrowRight ||
        k == LogicalKeyboardKey.arrowDown ||
        k == LogicalKeyboardKey.space ||
        k == LogicalKeyboardKey.pageDown ||
        k == LogicalKeyboardKey.enter) {
      _goTo(_i + 1);
    } else if (k == LogicalKeyboardKey.arrowLeft ||
        k == LogicalKeyboardKey.arrowUp ||
        k == LogicalKeyboardKey.pageUp ||
        k == LogicalKeyboardKey.backspace) {
      _goTo(_i - 1);
    } else if (k == LogicalKeyboardKey.home) {
      _goTo(0);
    } else if (k == LogicalKeyboardKey.end) {
      _goTo(_n - 1);
    } else if (k == LogicalKeyboardKey.keyB) {
      _toggleBlank();
    } else if (k == LogicalKeyboardKey.keyF || k == LogicalKeyboardKey.f11) {
      _toggleOutputFullscreen();
    } else if (k == LogicalKeyboardKey.escape) {
      Navigator.of(context).maybePop();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  String _clockText() {
    final m = _elapsed.inMinutes.toString().padLeft(2, '0');
    final s = (_elapsed.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Focus(
      focusNode: _pageFocus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _topBar(cs),
                const SizedBox(height: 12),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final wide = c.maxWidth >= 900;
                      final main = _mainColumn(cs);
                      if (!wide) return main;
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: main),
                          const SizedBox(width: 16),
                          SizedBox(width: 340, child: _sideColumn(cs)),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar(ColorScheme cs) {
    final String status;
    final Color dot;
    if (_link.connected) {
      status = 'Output window connected';
      dot = Colors.greenAccent;
    } else if (_link.launching) {
      status = 'Opening output window\u2026';
      dot = Colors.amber;
    } else {
      status = _link.error ?? 'Output window closed';
      dot = Colors.redAccent;
    }
    return Row(
      children: [
        IconButton(
          tooltip: 'End presentation (Esc)',
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        const SizedBox(width: 4),
        Text('Presenter view', style: Theme.of(context).textTheme.titleMedium),
        const Spacer(),
        Container(width: 10, height: 10, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Flexible(child: Text(status, maxLines: 1, overflow: TextOverflow.ellipsis)),
        if (!_link.connected && !_link.launching) ...[
          const SizedBox(width: 8),
          FilledButton.tonal(onPressed: _link.launch, child: const Text('Open output')),
        ],
      ],
    );
  }

  Widget _mainColumn(ColorScheme cs) {
    final slide = _slides[_i];
    final source = widget.sources != null && _i < widget.sources!.length ? widget.sources![_i] : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text('Now showing', style: Theme.of(context).textTheme.labelLarge),
            if (source != null) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text('\u00B7 $source',
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: cs.outline)),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cs.primary, width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SlideThumb(slide),
                    if (_blank)
                      Positioned.fill(
                        child: ColoredBox(
                          color: Colors.black.withValues(alpha: 0.75),
                          child: const Center(
                            child: Text('Output is black', style: TextStyle(fontSize: 18)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            IconButton.filledTonal(
              tooltip: 'Previous',
              icon: const Icon(Icons.chevron_left_rounded),
              onPressed: _i > 0 ? () => _goTo(_i - 1) : null,
            ),
            Text('${_i + 1} / $_n', style: Theme.of(context).textTheme.titleMedium),
            FilledButton.icon(
              onPressed: _i < _n - 1 ? () => _goTo(_i + 1) : null,
              icon: const Icon(Icons.chevron_right_rounded),
              label: const Text('Next'),
            ),
            SizedBox(
              width: 150,
              child: TextField(
                controller: _goCtl,
                focusNode: _goFocus,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  isDense: true,
                  labelText: 'Go to slide',
                  hintText: '1\u2013$_n',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onSubmitted: _submitGo,
              ),
            ),
            FilterChip(
              avatar: const Icon(Icons.visibility_off_rounded, size: 18),
              label: const Text('Black (B)'),
              selected: _blank,
              onSelected: (_) => _toggleBlank(),
            ),
            OutlinedButton.icon(
              onPressed: _link.connected ? _toggleOutputFullscreen : null,
              icon: Icon(_outFull ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded),
              label: Text(_outFull ? 'Exit output fullscreen (F)' : 'Output fullscreen (F)'),
            ),
            Tooltip(
              message: 'Elapsed time. Tap to reset.',
              child: ActionChip(
                avatar: const Icon(Icons.timer_outlined, size: 18),
                label: Text(_clockText()),
                onPressed: () => setState(() => _elapsed = Duration.zero),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sideColumn(ColorScheme cs) {
    final hasNext = _i < _n - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Next', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: hasNext
              ? SlideThumb(_slides[_i + 1])
              : AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ColoredBox(
                    color: cs.surfaceContainerHigh,
                    child: const Center(child: Text('End of presentation')),
                  ),
                ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            ChoiceChip(
              label: const Text('All slides'),
              selected: !_showIndex,
              onSelected: (_) => setState(() => _showIndex = false),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              avatar: const Icon(Icons.search_rounded, size: 18),
              label: const Text('Index (/)'),
              selected: _showIndex,
              onSelected: (_) => _openIndex(),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _showIndex
              ? _indexPanel(cs)
              : ListView.builder(
            controller: _scroll,
            itemExtent: _rowExtent,
            itemCount: _n,
            itemBuilder: (context, i) {
              final selected = i == _i;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: selected ? cs.primaryContainer.withValues(alpha: 0.35) : Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: selected ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: InkWell(
                    onTap: () => _goTo(i),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 30,
                            child: Text('${i + 1}', textAlign: TextAlign.center),
                          ),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: SlideThumb(_slides[i]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
