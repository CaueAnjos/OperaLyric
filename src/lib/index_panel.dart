import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'indexing.dart';
import 'model.dart';

/// A dictionary-style lookup: type an index (`Jo1:1`) and pick the slide.
///
/// With an empty query it lists every index in natural order, so it doubles as
/// a browsable table of contents. Up/Down move the highlight, Enter jumps to
/// it, Esc calls [onClose].
class IndexSearchPanel extends StatefulWidget {
  const IndexSearchPanel({
    super.key,
    required this.entries,
    required this.slides,
    required this.onJump,
    this.sources,
    this.focusNode,
    this.onClose,
  });

  final List<IndexEntry> entries;
  final List<Slide> slides;

  /// Optional label per slide (the file it came from), shown in results.
  final List<String>? sources;
  final ValueChanged<int> onJump;
  final FocusNode? focusNode;
  final VoidCallback? onClose;

  @override
  State<IndexSearchPanel> createState() => _IndexSearchPanelState();
}

class _IndexSearchPanelState extends State<IndexSearchPanel> {
  static const double _extent = 58;

  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  late List<IndexEntry> _results = searchIndex(widget.entries, '');
  int _hi = 0;

  @override
  void didUpdateWidget(IndexSearchPanel old) {
    super.didUpdateWidget(old);
    if (!identical(old.entries, widget.entries)) _refresh();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _refresh() {
    _results = searchIndex(widget.entries, _ctrl.text);
    _hi = _results.isEmpty ? 0 : _hi.clamp(0, _results.length - 1).toInt();
  }

  void _move(int d) {
    if (_results.isEmpty) return;
    setState(() => _hi = (_hi + d).clamp(0, _results.length - 1).toInt());
    if (!_scroll.hasClients) return;
    final top = _hi * _extent;
    final view = _scroll.position.viewportDimension;
    if (top < _scroll.offset) {
      _scroll.jumpTo(top);
    } else if (top + _extent > _scroll.offset + view) {
      _scroll.jumpTo(top + _extent - view);
    }
  }

  void _choose(int i) {
    if (i < 0 || i >= _results.length) return;
    final slide = _results[i].slide;
    _ctrl.clear();
    setState(() {
      _hi = 0;
      _refresh();
    });
    widget.onJump(slide);
  }

  String _subtitle(IndexEntry e) {
    final snippet = slideSnippet(widget.slides[e.slide]);
    final src = widget.sources;
    final from = src != null && e.slide < src.length ? '  \u00B7  ${src[e.slide]}' : '';
    return '$snippet$from';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final Widget body;
    if (widget.entries.isEmpty) {
      body = const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No indexes yet.\nAdd them to slides in the editor.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (_results.isEmpty) {
      body = Center(child: Text('No index matches \u201C${_ctrl.text.trim()}\u201D'));
    } else {
      body = ListView.builder(
        controller: _scroll,
        itemExtent: _extent,
        itemCount: _results.length,
        itemBuilder: (context, i) {
          final e = _results[i];
          final selected = i == _hi;
          return Material(
            color: selected ? cs.primaryContainer.withValues(alpha: 0.35) : Colors.transparent,
            child: InkWell(
              onTap: () => _choose(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.key,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: selected ? cs.primary : null,
                            ),
                          ),
                          Text(
                            _subtitle(e),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodySmall?.copyWith(color: cs.outline),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('${e.slide + 1}', style: text.labelMedium?.copyWith(color: cs.outline)),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Focus(
            onKeyEvent: (node, e) {
              if (e is KeyUpEvent) return KeyEventResult.ignored;
              final k = e.logicalKey;
              if (k == LogicalKeyboardKey.arrowDown) {
                _move(1);
                return KeyEventResult.handled;
              }
              if (k == LogicalKeyboardKey.arrowUp) {
                _move(-1);
                return KeyEventResult.handled;
              }
              if (k == LogicalKeyboardKey.escape && widget.onClose != null) {
                widget.onClose!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: TextField(
              controller: _ctrl,
              focusNode: widget.focusNode,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Go to index, e.g. Jo1:1',
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (_) => setState(() {
                _hi = 0;
                _refresh();
              }),
              onSubmitted: (_) => _choose(_hi),
            ),
          ),
        ),
        Expanded(child: body),
      ],
    );
  }
}
