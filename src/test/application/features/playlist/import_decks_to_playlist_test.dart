import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock implements IPlaylistRepository;

final class MockDeckPicker extends Mock implements IDeckPicker;

final class MockNotifier extends Mock implements INotifier;

void main() {
  late ImportDecksToPlaylistRequest request;
  late ImportDecksToPlaylistHandler handler;
  late List<Deck> sampleDecks;
  late MockDeckPicker mockDeckPicker;
  late MockPlayListRepository mockRepo;
  late MockNotifier mockNotifier;

  setUp(() {
    registerFallbackValue(NotificationLevel.info);

    mockNotifier = MockNotifier();
    when(() => mockNotifier.snack(any(), any()))
        .thenAnswer((_) => Future.value());

    sampleDecks = List.filled(
      10,
      const Deck(
        id: '550cae88-2247-4379-a956-b3e5a2cadd9a',
        slides: [],
        filePath: null,
      ),
    );

    mockDeckPicker = MockDeckPicker();
    when(() => mockDeckPicker.pick())
        .thenAnswer((_) => Future.value(sampleDecks));

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.addDecks(sampleDecks))
        .thenAnswer((_) => Future.value());

    handler = ImportDecksToPlaylistHandler(
      playlistRepo: mockRepo,
      deckPicker: mockDeckPicker,
      notifier: mockNotifier,
    );

    request = ImportDecksToPlaylistRequest();
  });

  group('ImportDecksToPlaylistHandler', () {
    test('should add a deck to playlist', () async {
      await expectLater(
        handler.call(request),
        completion(isA<ImportDecksToPlaylistSuccess>()),
      );

      verify(() => mockDeckPicker.pick());
      verify(() => mockRepo.addDecks(sampleDecks));
    });

    test('should return cancelled if no decks are picked', () async {
      when(() => mockDeckPicker.pick())
          .thenAnswer((_) => Future.value(const []));

      await expectLater(
        handler.call(request),
        completion(isA<ImportDecksToPlaylistCancelled>()),
      );

      verify(() => mockDeckPicker.pick());
      verifyNever(() => mockRepo.addDecks(sampleDecks));
    });
  });
}
