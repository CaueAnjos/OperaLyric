import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

final class MockPresentationManager extends Mock
    implements IPresentationManager {}

void main() {
  late Deck sampleDeck;
  late MockPlayListRepository mockRepo;
  late MockPresentationManager mockPresentationManager;
  late RemoveDeckFromPlaylistRequest command;
  late RemoveDeckFromPlaylistHandler handler;

  setUp(() {
    sampleDeck = Deck();

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.removeDeck(sampleDeck.id))
        .thenAnswer((_) => Future.value());

    mockPresentationManager = MockPresentationManager();
    when(() => mockPresentationManager.currentDeck)
        .thenAnswer((_) => Future.value(Deck()));

    handler = RemoveDeckFromPlaylistHandler(
        playlistRepo: mockRepo, presentationManager: mockPresentationManager);

    command = RemoveDeckFromPlaylistRequest(toRemove: sampleDeck.id);
  });

  group("RemoveDeckFromPlaylistHandler", () {
    test("should remove a deck from playlist when the deck is on the playlist",
        () async {
      when(() => mockRepo.containsDeck(sampleDeck.id))
          .thenAnswer((_) => Future.value(true));

      await expectLater(
        handler.call(command),
        completion(isA<RemoveDeckFromPlaylistResultSuccess>()),
      );

      expect(verify(() => mockRepo.removeDeck(sampleDeck.id)).callCount,
          equals(1));
    });

    test(
        "should not remove a deck from playlist when the deck is not on playlist",
        () async {
      when(() => mockRepo.containsDeck(sampleDeck.id))
          .thenAnswer((_) => Future.value(false));

      await expectLater(
        handler.call(command),
        completion(isA<RemoveDeckFromPlaylistResultDeckNotInPlaylist>()),
      );

      expect(verifyNever(() => mockRepo.removeDeck(sampleDeck.id)).callCount,
          equals(0));
    });

    test("should not remove a deck from playlist when the deck being presented",
        () async {
      when(() => mockRepo.containsDeck(sampleDeck.id))
          .thenAnswer((_) => Future.value(true));

      when(() => mockPresentationManager.currentDeck)
          .thenAnswer((_) => Future.value(sampleDeck));

      await expectLater(
        handler.call(command),
        completion(isA<RemoveDeckFromPlaylistResultDeckBeingPresented>()),
      );

      expect(verifyNever(() => mockRepo.removeDeck(sampleDeck.id)).callCount,
          equals(0));
    });
  });
}
