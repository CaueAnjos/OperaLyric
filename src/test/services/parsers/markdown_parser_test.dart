import 'dart:convert';

import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/parsers/markdown_parser.dart';
import 'package:test/test.dart';

void main() {
  group("MarkdownParser", () {
    test("parse should follow the standard", () async {
      var parser = MarkdownParser();

      var encodeDeck = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks

One file is one deck. Slides are split by a line with three dashes.

---

<!-- layout: bullets; theme: Lagoon -->
# The format

- Start a slide with `# Title`
- Bullets are plain `- ` lines
- A directive comment sets layout and theme

---

> Plain Markdown works too, no directive needed.

— Anyone who ships it
''';

      final deck = await parser.parse(Stream.value(encodeDeck));

      expect(deck.slides.length, 3);

      expect(deck.slides[0].title, "Markdown decks");
      expect(deck.slides[0].layout, SlideLayout.title);
      expect(deck.slides[0].theme, SlideTheme.midnight);
      expect(deck.slides[0].body,
          "One file is one deck. Slides are split by a line with three dashes.");

      expect(deck.slides[1].title, "The format");
      expect(deck.slides[1].layout, SlideLayout.bullets);
      expect(deck.slides[1].theme, SlideTheme.lagoon);
      expect(deck.slides[1].body, '''
Start a slide with `# Title`
Bullets are plain `- ` lines
A directive comment sets layout and theme''');

      expect(deck.slides[1].title, "Anyone who ships it");
      expect(deck.slides[1].layout, SlideLayout.quote);
      expect(deck.slides[1].body,
          "Plain Markdown works too, no directive needed.");
    });
  });
}
