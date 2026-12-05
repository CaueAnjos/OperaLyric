import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/notifiers/deck_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group("DeckNotifier with deck not loaded", () {
    WidgetsFlutterBinding.ensureInitialized();
    late DeckNotifier deckNotifier;
    late Deck filledDeck;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      deckNotifier = DeckNotifier();
      filledDeck = Deck(slides: [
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

    tearDown(() {
      deckNotifier.dispose();
    });

    test("at start should not be allready loaded", () {
      expect(deckNotifier.loaded, isFalse);
      expect(deckNotifier.deck, isNull);
      expect(deckNotifier.slides, isEmpty);
      expect(deckNotifier.dirty, isFalse);
      expect(deckNotifier.filePath, isNull);
    });

    test("replaceDeck should load the deck", () {
      deckNotifier.replaceDeck(filledDeck);

      expect(deckNotifier.loaded, isTrue);
      expect(deckNotifier.deck, isNotNull);
      expect(deckNotifier.deck, same(filledDeck));
    });

    test("newDeck should initialize a new Deck", () {
      deckNotifier.newDeck();

      expect(deckNotifier.loaded, isTrue);
      expect(deckNotifier.deck, isNotNull);
      expect(deckNotifier.dirty, isFalse);
      expect(deckNotifier.filePath, isNull);
      expect(
          deckNotifier.slides,
          isA<List<Slide>>()
              .having((s) => s.length, "length", greaterThan(0))
              .having((s) => s[0].title, "first slide title",
                  equals("Untitled slide"))
              .having((s) => s[0].layout, "first slide layout",
                  equals(SlideLayout.title)));
    });

    test("remove should return false", () {
      final oldLength = deckNotifier.slides.length;
      final slide = Slide();
      final out = deckNotifier.remove(slide);

      expect(out, isFalse);
      expect(deckNotifier.slides.length, equals(oldLength));
      expect(deckNotifier.dirty, isFalse);
    });

    test("update should return false", () {
      final slide = Slide();
      final out = deckNotifier.update(slide, (s) {
        s.title = "this won't run";
      });

      expect(out, isFalse);
      expect(deckNotifier.dirty, isFalse);
      expect(slide.title, isNot("this won't run"));
    });
  });
}
