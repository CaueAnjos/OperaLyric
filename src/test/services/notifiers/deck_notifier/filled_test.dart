import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/notifiers/deck_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group("DeckNotifier with deck loaded", () {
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

      deckNotifier.replaceDeck(filledDeck);
    });

    tearDown(() {
      deckNotifier.dispose();
    });

    test("update should update the specified slide", () {
      final slide = deckNotifier.slides[0];
      deckNotifier.update(slide, (s) {
        s.title = "This is not the original title";
        s.body = "This is not the original body";
      });

      expect(slide, same(deckNotifier.slides[0]));
      expect(
          deckNotifier.slides,
          isA<List<Slide>>()
              .having((s) => s[0].title, "title",
                  equals("This is not the original title"))
              .having((s) => s[0].body, "body",
                  equals("This is not the original body")));
    });

    test("markSaved should set dirty to false if filePath is not null", () {
      deckNotifier.markSaved(path: "my/custom/path");

      expect(deckNotifier.filePath, isNotNull);
      expect(deckNotifier.dirty, isFalse);
      expect(deckNotifier.filePath, equals("my/custom/path"));
    });

    test("markSaved should set dirty to true if filePath is null", () {
      deckNotifier.markSaved(path: null);

      expect(deckNotifier.filePath, isNull);
      expect(deckNotifier.dirty, isTrue);
    });

    test("move should change order and be dirty", () {
      final oldLength = deckNotifier.slides.length;
      final slide = deckNotifier.slides[0];
      deckNotifier.move(0, 1);

      expect(deckNotifier.slides.length, equals(oldLength));
      expect(deckNotifier.dirty, isTrue);
      expect(deckNotifier.slides,
          isA<List<Slide>>().having((s) => s[1], "second slide", same(slide)));
    });

    test(
        "move should not change order and be dirty when `from` is out of bounds",
        () {
      final oldLength = deckNotifier.slides.length;
      final slide = deckNotifier.slides[0];
      deckNotifier.move(100, 1);

      expect(deckNotifier.slides.length, equals(oldLength));
      expect(deckNotifier.dirty, isFalse);
      expect(deckNotifier.slides,
          isA<List<Slide>>().having((s) => s[0], "first slide", same(slide)));
    });

    test("move should not change order and be dirty when `to` is out of bounds",
        () {
      final oldLength = deckNotifier.slides.length;
      final slide = deckNotifier.slides[0];
      deckNotifier.move(0, 100);

      expect(deckNotifier.slides.length, equals(oldLength));
      expect(deckNotifier.dirty, isFalse);
      expect(deckNotifier.slides,
          isA<List<Slide>>().having((s) => s[0], "first slide", same(slide)));
    });

    test("remove should return true if the deck contains the slide", () {
      final oldLength = deckNotifier.slides.length;
      final slide = deckNotifier.slides[0];
      final out = deckNotifier.remove(slide);

      expect(out, isTrue);
      expect(deckNotifier.slides.length, lessThan(oldLength));
      expect(deckNotifier.dirty, isTrue);
      expect(
          deckNotifier.slides,
          isA<List<Slide>>()
              .having((s) => s[0], "first slide", isNot(same(slide))));
      expect(deckNotifier.slides, isNot(contains(slide)));
    });

    test("remove should return false if the deck doesn't contains the slide",
        () {
      final oldLength = deckNotifier.slides.length;
      final slide = Slide();
      final out = deckNotifier.remove(slide);

      expect(deckNotifier.slides, isNot(contains(slide)));

      expect(out, isFalse);
      expect(deckNotifier.slides.length, equals(oldLength));
      expect(deckNotifier.dirty, isFalse);
    });
  });
}
