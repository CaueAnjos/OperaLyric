import 'package:flutter/material.dart';

import 'model.dart';

class SlideView extends StatelessWidget {
  const SlideView(this.slide, {super.key});
  final Slide slide;

  static const double w = 1280;
  static const double h = 720;
  static const double padX = 96;
  static const double padY = 80;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: w / h,
      child: ClipRect(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(width: w, height: h, child: _canvas()),
        ),
      ),
    );
  }

  Widget _canvas() {
    final t = kThemes[slide.theme.clamp(0, kThemes.length - 1).toInt()];
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: t.gradient,
        ),
      ),
      child: Stack(
        children: [
          Positioned(right: -180, top: -200, child: _glow(640, t.accent.withValues(alpha: 0.22))),
          Positioned(left: -200, bottom: -260, child: _glow(560, t.accent.withValues(alpha: 0.12))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: padX, vertical: padY),
            child: switch (slide.layout) {
              SlideLayout.title => _titleLayout(t),
              SlideLayout.bullets => _bulletLayout(t),
              SlideLayout.quote => _quoteLayout(t),
              SlideLayout.lyrics => _lyricsLayout(t),
              SlideLayout.bible => _bibleLayout(t),
            },
          ),
        ],
      ),
    );
  }

  Widget _glow(double size, Color c) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [c, c.withValues(alpha: 0)]),
        ),
      );

  List<String> get _bodyLines =>
      slide.body.split('\n').map((l) => l.trimRight()).where((l) => l.trim().isNotEmpty).toList();

  /// Lyrics: a few big centered lines, song title small at the bottom.
  /// The section label ("Chorus") is for the operator and is not drawn here.
  Widget _lyricsLayout(DeckTheme t) {
    final lines = _bodyLines;
    final longest = lines.fold<int>(0, (m, l) => l.length > m ? l.length : m);
    final size = lines.length <= 2 && longest <= 34
        ? 92.0
        : lines.length <= 4 && longest <= 40
            ? 80.0
            : 66.0;
    return Column(
      children: [
        Expanded(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: w - padX * 2,
                child: Text(
                  lines.join('\n'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: t.fg,
                    fontSize: size,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                    letterSpacing: -0.5,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (slide.title.trim().isNotEmpty)
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              slide.title.trim(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: t.fg.withValues(alpha: 0.5),
                fontSize: 26,
                decoration: TextDecoration.none,
              ),
            ),
          ),
      ],
    );
  }

  /// Bible: verse text (each line starts with its verse number), reference and
  /// translation at the bottom.
  Widget _bibleLayout(DeckTheme t) {
    final lines = _bodyLines;
    final chars = lines.fold<int>(0, (n, l) => n + l.length);
    final size = chars < 110
        ? 68.0
        : chars < 220
            ? 56.0
            : chars < 360
                ? 46.0
                : 38.0;
    final numbered = RegExp(r'^(\d+)\s+(.*)$');
    final spans = <InlineSpan>[];
    for (var i = 0; i < lines.length; i++) {
      final m = numbered.firstMatch(lines[i].trim());
      if (i > 0) spans.add(const TextSpan(text: '\n'));
      if (m != null) {
        spans.add(TextSpan(
          text: '${m.group(1)} ',
          style: TextStyle(color: t.accent, fontSize: size * 0.6, fontWeight: FontWeight.w700),
        ));
        spans.add(TextSpan(text: m.group(2)));
      } else {
        spans.add(TextSpan(text: lines[i].trim()));
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: w - padX * 2,
                child: Text.rich(
                  TextSpan(children: spans),
                  style: TextStyle(
                    color: t.fg,
                    fontSize: size,
                    fontWeight: FontWeight.w500,
                    height: 1.35,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          width: 72,
          height: 6,
          decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Flexible(
              child: Text(
                slide.title.trim(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: t.accent,
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
            if (slide.label.trim().isNotEmpty) ...[
              const SizedBox(width: 20),
              Text(
                slide.label.trim(),
                style: TextStyle(
                  color: t.fg.withValues(alpha: 0.5),
                  fontSize: 28,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _titleLayout(DeckTheme t) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 96,
          height: 8,
          decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(height: 44),
        Text(
          slide.title,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: t.fg,
            fontSize: 104,
            fontWeight: FontWeight.w800,
            height: 1.04,
            letterSpacing: -2.5,
            decoration: TextDecoration.none,
          ),
        ),
        if (slide.body.trim().isNotEmpty) ...[
          const SizedBox(height: 32),
          Text(
            slide.body.trim(),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: t.fg.withValues(alpha: 0.72),
              fontSize: 40,
              fontWeight: FontWeight.w400,
              height: 1.3,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ],
    );
  }

  Widget _bulletLayout(DeckTheme t) {
    final lines = slide.body
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          slide.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: t.fg,
            fontSize: 68,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -1.5,
            decoration: TextDecoration.none,
          ),
        ),
        const SizedBox(height: 28),
        Container(
          width: 72,
          height: 6,
          decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(height: 44),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: w - padX * 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final line in lines)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 26),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 19),
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(color: t.accent, shape: BoxShape.circle),
                            ),
                          ),
                          const SizedBox(width: 28),
                          Expanded(
                            child: Text(
                              line,
                              style: TextStyle(
                                color: t.fg.withValues(alpha: 0.92),
                                fontSize: 40,
                                height: 1.3,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _quoteLayout(DeckTheme t) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '\u201C',
          style: TextStyle(
            color: t.accent,
            fontSize: 220,
            fontWeight: FontWeight.w800,
            height: 0.7,
            decoration: TextDecoration.none,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          slide.body.trim(),
          maxLines: 5,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: t.fg,
            fontSize: 58,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w500,
            height: 1.25,
            letterSpacing: -0.5,
            decoration: TextDecoration.none,
          ),
        ),
        if (slide.title.trim().isNotEmpty) ...[
          const SizedBox(height: 36),
          Text(
            '\u2014 ${slide.title.trim()}',
            style: TextStyle(
              color: t.fg.withValues(alpha: 0.7),
              fontSize: 34,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ],
    );
  }
}



/// Slide preview for lists: adds a small section chip on lyrics slides so the
/// operator can tell Verse 1 from Chorus (the audience never sees the chip).
class SlideThumb extends StatelessWidget {
  const SlideThumb(this.slide, {super.key, this.repeat = false});

  /// The slide as it will be shown (repeat sections already resolved).
  final Slide slide;

  /// True when this slide only repeats an earlier section.
  final bool repeat;

  @override
  Widget build(BuildContext context) {
    final showChip = slide.layout == SlideLayout.lyrics && slide.label.trim().isNotEmpty;
    return Stack(
      children: [
        SlideView(slide),
        if (showChip)
          Positioned(
            left: 6,
            bottom: 6,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Text(
                  '${repeat ? '\u21BB ' : ''}${slide.label.trim()}',
                  style: const TextStyle(color: Colors.white, fontSize: 10, height: 1.2),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
