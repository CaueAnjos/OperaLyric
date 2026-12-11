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
      final deck = Deck();
      await playlistRepository.addDeck(deck);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion([deck]));
    });

    test('addDeck should not add the same deck twice', () async {
      final deck = Deck();
      await playlistRepository.addDeck(deck);
      await playlistRepository.addDeck(deck);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion([deck]));
    });

    test('addDecks should add all decks', () async {
      final decks = [Deck(), Deck()];
      await playlistRepository.addDecks(decks);

      await expectLater(playlistRepository.isEmpty(), completion(isFalse));
      await expectLater(playlistRepository.getAll(), completion(decks));
    });

    test('addDecks should not add the same deck twice', () async {
      final deck1 = Deck();
      final deck2 = Deck();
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
        playlistRepository.containsDeck(EntityId()),
        completion(isFalse),
      );
    });

    test('getAt should return null', () async {
      await expectLater(playlistRepository.getAt(6), completion(isNull));
      await expectLater(playlistRepository.getAt(-5), completion(isNull));
    });

    test('getById should return null', () async {
      await expectLater(
        playlistRepository.getById(EntityId()),
        completion(isNull),
      );
    });

    test('getAll should return playlist', () async {
      await expectLater(playlistRepository.getAll(), completion([]));
    });
  });
}
