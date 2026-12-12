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
    sampleDeck = const Deck(
      id: 'deb00c53-b805-40a5-a639-91851b24a026',
      slides: [],
      filePath: null,
    );

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.removeDeck(sampleDeck))
        .thenAnswer((_) => Future.value());

    mockPresentationController = MockPresentationController();
    when(() => mockPresentationController.currentDeck).thenReturn(
      const Deck(
        id: '5ec2a342-e83d-4f37-ac2c-c5001501a991',
        slides: [],
        filePath: null,
      ),
    );

    handler = RemoveDeckFromPlaylistHandler(
      playlistRepo: mockRepo,
      presentationController: mockPresentationController,
    );

    command = RemoveDeckFromPlaylistRequest(toRemove: sampleDeck);
  });

  group('RemoveDeckFromPlaylistHandler', () {
    test(
      'should remove a deck from playlist when the deck is on the playlist',
      () async {
        when(() => mockRepo.containsDeck(sampleDeck))
            .thenAnswer((_) => Future.value(true));

        await expectLater(
          handler.call(command),
          completion(isA<RemoveDeckFromPlaylistSuccess>()),
        );

        verify(() => mockRepo.removeDeck(sampleDeck)).called(1);
      },
    );

    test(
      'should not remove a deck from playlist when the deck is not on playlist',
      () async {
        when(() => mockRepo.containsDeck(sampleDeck))
            .thenAnswer((_) => Future.value(false));

        await expectLater(
          handler.call(command),
          completion(isA<RemoveDeckFromPlaylistDeckNotInPlaylist>()),
        );

        verifyNever(() => mockRepo.removeDeck(sampleDeck));
      },
    );

    test(
      'should not remove a deck from playlist when the deck being presented',
      () async {
        when(() => mockRepo.containsDeck(sampleDeck))
            .thenAnswer((_) => Future.value(true));

        when(() => mockPresentationController.currentDeck)
            .thenReturn(sampleDeck);

        await expectLater(
          handler.call(command),
          completion(isA<RemoveDeckFromPlaylistDeckBeingPresented>()),
        );

        verifyNever(() => mockRepo.removeDeck(sampleDeck));
      },
    );
  });
}
