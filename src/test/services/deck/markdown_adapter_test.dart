import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/services/deck/markdown_adapter.dart';

void main() {
  group('MarkdownAdapter', () {
    late MarkdownAdapter adapter;
    late String encodedDeck;
    late Deck deck;

    setUp(() {
      adapter = MarkdownAdapter();

      deck = const Deck(
        filePath: null,
        id: '5a3424d5-e545-4554-bf0e-9d0f62a90141',
        slides: [
          Slide(
            id: '50a3b07e-97d3-4022-b2bd-ec4590721f20',
            title: 'Hello',
            body: 'Main title',
            layout: SlideLayout.title,
            theme: SlideTheme.coral,
          ),
          Slide(
            id: 'a564b9de-4d25-4079-96ba-28735d08ca93',
            title: 'Hello',
            body: '''
one
two
three''',
            layout: SlideLayout.bullets,
            theme: SlideTheme.moss,
          ),
        ],
      );

      encodedDeck = '''
<!-- layout: title; theme: Coral -->
# Hello

Main title

---

<!-- layout: bullets; theme: Moss -->
# Hello

one
two
three''';
    });

    test('encodeDeck should follow the standard', () async {
      await expectLater(adapter.encodeDeck(deck), completion(encodedDeck));
    });

    test('parseStream should follow the standard', () async {
      final eval = await adapter.parseStream(Stream.value(encodedDeck));

      expect(eval.failureReason, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);

      expect(
        eval.result!.slides,
        isA<List<Slide>>()
            .having((s) => s.length, 'slide.length', equals(deck.slides.length))
            .having(
              (s) => s[0].title,
              'slide[0].title',
              equals(deck.slides[0].title),
            )
            .having(
              (s) => s[0].body,
              'slide[0].body',
              equals(deck.slides[0].body),
            )
            .having(
              (s) => s[0].layout,
              's[0].layout',
              equals(deck.slides[0].layout),
            )
            .having(
              (s) => s[0].theme,
              's[0].theme',
              equals(deck.slides[0].theme),
            )
            .having(
              (s) => s[1].title,
              's[1].title',
              equals(deck.slides[1].title),
            )
            .having((s) => s[1].body, 's[1].body', equals(deck.slides[1].body))
            .having(
              (s) => s[1].layout,
              's[1].layout',
              equals(deck.slides[1].layout),
            )
            .having(
              (s) => s[1].theme,
              's[1].theme',
              equals(deck.slides[1].theme),
            ),
      );
    });
  });
}
