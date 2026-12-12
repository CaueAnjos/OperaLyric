import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/infra/infra.dart';
import 'package:uuid/v4.dart';

void main() {
  group('InMemoryPlaylistRepository filled', () {
    late InMemoryPlaylistRepository playlistRepository;
    late List<Deck> decks;

    setUp(() async {
      playlistRepository = InMemoryPlaylistRepository();

      final uuid = UuidV4();
      decks = List.generate(
        8,
        (i) => Deck(id: uuid.generate(), slides: [], filePath: null),
      );

      await playlistRepository.addDecks(decks);
    });

    test('should start filled', () async {
      expect(playlistRepository.playlist, isNotEmpty);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion(decks));
    });

    test(
      'containsDeck should return true when playlist contains deck',
      () async {
        for (final deck in decks) {
          await expectLater(
            playlistRepository.containsDeck(deck),
            completion(isTrue),
          );
        }
      },
    );

    test(
      'containsDeck should return false when playlist does not contain deck',
      () async {
        await expectLater(
          playlistRepository.containsDeck(
            const Deck(
              id: '1a2b2462-27fd-4bdb-8723-d105ce143320',
              slides: [],
              filePath: null,
            ),
          ),
          completion(isFalse),
        );
      },
    );

    test('getAt should return the element at index', () async {
      for (int i = 0; i < decks.length; i++) {
        await expectLater(playlistRepository.getAt(i), completion(decks[i]));
      }
    });

    test('getAt should return null if the index is out of bounds', () async {
      await expectLater(playlistRepository.getAt(100), completion(isNull));
      await expectLater(playlistRepository.getAt(-10), completion(isNull));
    });

    test('getById should return the deck that has that id', () async {
      for (final (id, deck) in decks.map((d) => (d.id, d))) {
        await expectLater(playlistRepository.getById(id), completion(deck));
      }
    });

    test('getById should return null if the id does not exist', () async {
      await expectLater(
        playlistRepository.getById('84e6c78f-0958-4b59-b6d3-734a94a88bb3'),
        completion(isNull),
      );
    });

    test('move should move decks and return `to` position', () async {
      final deck1 = decks[0];
      final deck2 = decks[1];

      await expectLater(playlistRepository.move(0, 1), completion(1));
      await expectLater(playlistRepository.getAt(0), completion(deck2));
      await expectLater(playlistRepository.getAt(1), completion(deck1));
    });

    test('removeDeck should remove deck', () async {
      final toRemove = decks[3];

      await expectLater(playlistRepository.removeDeck(toRemove), completes);
      await expectLater(
        playlistRepository.containsDeck(toRemove),
        completion(isFalse),
      );
    });

    test('getAll should return playlist', () async {
      await expectLater(
        playlistRepository.getAll(),
        completion(allOf(equals(decks), isNot(same(decks)))),
      );
    });

    test('clear should clear playlist', () async {
      await expectLater(playlistRepository.clear(), completes);
      await expectLater(playlistRepository.isEmpty(), completion(isTrue));
    });
  });
}
