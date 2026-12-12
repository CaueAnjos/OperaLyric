import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  group('InMemoryPlaylistRepository empty', () {
    late InMemoryPlaylistRepository playlistRepository;

    setUp(() {
      playlistRepository = InMemoryPlaylistRepository();
    });

    test('should start empty', () async {
      await expectLater(playlistRepository.isEmpty(), completion(isTrue));
      await expectLater(playlistRepository.getAll(), completion([]));
    });

    test('addDeck should add a deck', () async {
      const deck = Deck(
        id: '32a85caa-8dae-4a6f-b8fb-7fdf4b91a4fb',
        slides: [],
        filePath: null,
      );
      await playlistRepository.addDeck(deck);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion([deck]));
    });

    test('addDeck should not add the same deck twice', () async {
      const deck = Deck(
        id: '32a85caa-8dae-4a6f-b8fb-7fdf4b91a4fb',
        slides: [],
        filePath: null,
      );
      await playlistRepository.addDeck(deck);
      await playlistRepository.addDeck(deck);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion([deck]));
    });

    test('addDecks should add all decks', () async {
      const decks = [
        Deck(
          id: '32a85caa-8dae-4a6f-b8fb-7fdf4b91a4fb',
          slides: [],
          filePath: null,
        ),
        Deck(
          id: '343d5077-5bc5-423f-ba3b-0aaeccf760b9',
          slides: [],
          filePath: null,
        ),
      ];
      await playlistRepository.addDecks(decks);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion(decks));
    });

    test('addDecks should not add the same deck twice', () async {
      const deck1 = Deck(
        id: '32a85caa-8dae-4a6f-b8fb-7fdf4b91a4fb',
        slides: [],
        filePath: null,
      );
      const deck2 = Deck(
        id: '343d5077-5bc5-423f-ba3b-0aaeccf760b9',
        slides: [],
        filePath: null,
      );
      final decks = [deck2, deck1, deck1, deck2];
      await playlistRepository.addDecks(decks);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(
        playlistRepository.getAll(),
        completion([deck2, deck1]),
      );
    });

    test('containsDeck should return false', () async {
      await expectLater(
        playlistRepository.containsDeck(
          const Deck(
            id: '32a85caa-8dae-4a6f-b8fb-7fdf4b91a4fb',
            slides: [],
            filePath: null,
          ),
        ),
        completion(isFalse),
      );
    });

    test('getAt should return null', () async {
      await expectLater(playlistRepository.getAt(6), completion(isNull));
      await expectLater(playlistRepository.getAt(-5), completion(isNull));
    });

    test('getById should return null', () async {
      await expectLater(
        playlistRepository.getById('c2216688-b6b9-4c33-9e84-65dcf599338e'),
        completion(isNull),
      );
    });

    test('getAll should return playlist', () async {
      await expectLater(playlistRepository.getAll(), completion([]));
    });
  });
}
