import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

final class MockDeckPicker extends Mock implements IDeckPicker {}

void main() {
  late ImportDecksToPlaylistCommand command;
  late ImportDecksToPlaylistHandler handler;
  late List<Deck> sampleDecks;
  late MockDeckPicker mockDeckPicker;
  late MockPlayListRepository mockRepo;

  setUp(() {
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
    );

    command = ImportDecksToPlaylistCommand();
  });

  group('AddDeckToPlaylistHandler', () {
    test('should add a deck to playlist', () async {
      await expectLater(handler.call(command), completes);

      expect(verify(() => mockRepo.addDecks(sampleDecks)).callCount, equals(1));
      expect(verify(() => mockDeckPicker.pick()).callCount, equals(1));
    });
  });
}
