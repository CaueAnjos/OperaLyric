import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group("Deck", () {
    late Deck filledDeck;

    setUp(() {
      filledDeck = Deck([
        Slide(
          title: 'Your first deck',
          body: 'Write slides on the left, present them full screen',
          layout: SlideLayout.title,
          theme: SlideTheme.midnight,
        ),
        Slide(
          title: 'Three layouts',
          body:
              'Title slides for openers\nBullet slides, one line per point\nQuote slides for a single big idea',
          layout: SlideLayout.bullets,
          theme: SlideTheme.graphite,
        ),
        Slide(
          title: 'While presenting',
          body:
              'Arrow keys, space or a tap to move\nEsc closes the presentation\nControls fade out after a moment',
          layout: SlideLayout.bullets,
          theme: SlideTheme.stage,
        ),
        Slide(
          title: 'Anyone who ships it',
          body: 'Make it simple enough that the next change is obvious.',
          layout: SlideLayout.quote,
          theme: SlideTheme.midnight,
        ),
      ], filePath: "custom/file/path");
    });

    test("fromJson should be the same as its original slide", () {
      var deck1 = filledDeck;
      var deck2 = Deck.fromJson(deck1.toJson());

      expect(deck1.filePath, same(deck2.filePath));
      expect(deck1.dirty, same(deck2.dirty));
      expect(deck1.slides, same(deck2.slides));
    });

    test("copyWith should copy the deck", () {
      var deck1 = filledDeck;
      var deck2 = deck1.copyWith();

      expect(deck1.filePath, equals(deck2.filePath));
      expect(deck1.dirty, equals(deck2.dirty));
      expect(
          deck1.slides, allOf(equals(deck2.slides), isNot(same(deck2.slides))));
    });
  });
}
