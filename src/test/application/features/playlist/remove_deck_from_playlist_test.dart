import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

final class MockPresentationController extends Mock
    implements IPresentationController {}

void main() {
  late Deck sampleDeck;
  late MockPlayListRepository mockRepo;
  late MockPresentationController mockPresentationController;
  late RemoveDeckFromPlaylistRequest command;
  late RemoveDeckFromPlaylistHandler handler;

  setUp(() {
    sampleDeck = Deck();

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.removeDeck(sampleDeck.id))
        .thenAnswer((_) => Future.value());

    mockPresentationController = MockPresentationController();
    when(() => mockPresentationController.currentDeck).thenReturn(Deck());

    handler = RemoveDeckFromPlaylistHandler(
        playlistRepo: mockRepo,
        presentationController: mockPresentationController);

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

      verify(() => mockRepo.removeDeck(sampleDeck.id)).called(1);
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

      verifyNever(() => mockRepo.removeDeck(sampleDeck.id));
    });

    test("should not remove a deck from playlist when the deck being presented",
        () async {
      when(() => mockRepo.containsDeck(sampleDeck.id))
          .thenAnswer((_) => Future.value(true));

      when(() => mockPresentationController.currentDeck).thenReturn(sampleDeck);

      await expectLater(
        handler.call(command),
        completion(isA<RemoveDeckFromPlaylistResultDeckBeingPresented>()),
      );

      verifyNever(() => mockRepo.removeDeck(sampleDeck.id));
    });
  });
}
