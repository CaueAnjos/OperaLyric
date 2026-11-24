import 'dart:convert';

import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/deck/markdown_parser.dart';
import 'package:test/test.dart';

void main() {
  group("MarkdownParser", () {
    test("encodeDeck should follow the standard", () {
      var parser = MarkdownParser();
      var deck = Deck([
        Slide(
            title: "Hello",
            body: "Main title",
            layout: SlideLayout.title,
            theme: SlideTheme.coral),
        Slide(
            title: "Hello",
            body: '''
one
two
three
''',
            layout: SlideLayout.bullets,
            theme: SlideTheme.moss)
      ]);

      var encodedDeck = parser.encodeDeck(deck);

      expect(encodedDeck, '''
<!-- layout: title; theme: Coral -->
# Hello

Main title

---

<!-- layout: bullets; theme: Moss -->
# Hello

one
two
three
''');
    });

    test("parseStream should follow the standard", () async {
      var parser = MarkdownParser();

      var encodeDeck = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks

One file is one deck. Slides are split by a line with three dashes.

---

<!-- layout: bullets; theme: Lagoon -->
# The format

Start a slide with `# Title`
Bullets are plain `- ` lines
A directive comment sets layout and theme
''';

      final deck = await parser.parseStream(
          Stream.value(encodeDeck).transform(const LineSplitter()));

      expect(deck.slides.length, 2);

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
    });

    test("test", () async {
      final parser = MarkdownParser();
      var encodedDeck = '''

# hello akjdkajkfj

akjsdkfjaksdjfkaj

kajsdkjfaksdjf

---two
---

# haktjhkajtkajtk
akjfakjfkajfa

---
''';

      final deck = await parser.parseStream(
          Stream.value(encodedDeck).transform(const LineSplitter()));

      encodedDeck = parser.encodeDeck(deck);

      expect(encodedDeck, "");
    });
  });
}
