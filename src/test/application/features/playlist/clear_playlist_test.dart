import 'package:operalyric/application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/domain/entities/entities.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

final class MockPresentationController extends Mock
    implements IPresentationController {}

void main() {
  late ClearPlaylistRequest request;
  late ClearPlaylistHandler handler;
  late MockPlayListRepository mockRepo;
  late MockPresentationController mockPresentationController;

  setUp(() {
    final deck = const Deck(
      id: '80614596-79a1-4249-b236-f5879aa5b567',
      filePath: null,
      slides: [],
    );

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.clear()).thenAnswer((_) => Future.value());
    when(() => mockRepo.containsDeck(deck))
        .thenAnswer((_) => Future.value(true));

    mockPresentationController = MockPresentationController();
    when(() => mockPresentationController.currentDeck).thenReturn(deck);
    when(() => mockPresentationController.isPresenting).thenReturn(false);

    handler = ClearPlaylistHandler(
      playlistRepo: mockRepo,
      presentationController: mockPresentationController,
    );
    request = ClearPlaylistRequest();
  });

  group('ClearPlaylistHandler', () {
    test('should return false', () async {
      final presentingDeck = mockPresentationController.isPresenting
          ? mockPresentationController.currentDeck
          : null;

      expect(presentingDeck != null, isFalse);
      expect(
        presentingDeck != null && await mockRepo.containsDeck(presentingDeck),
        isFalse,
      );
    });

    test('should clear playlist', () async {
      await expectLater(
        handler.call(request),
        completion(isA<ClearPlaylistSuccess>()),
      );

      verify(() => mockRepo.clear());
    });

    test('should not clear playlist if presenting', () async {
      when(() => mockPresentationController.isPresenting).thenReturn(true);

      await expectLater(
        handler.call(request),
        completion(isA<ClearPlaylistBeingPresented>()),
      );

      verifyNever(() => mockRepo.clear());
    });
  });
}
