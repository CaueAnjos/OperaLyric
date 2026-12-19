import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock implements IPlaylistRepository;

final class MockDeckPicker extends Mock implements IDeckPicker;

void main() {
  late ImportDecksToPlaylistRequest request;
  late ImportDecksToPlaylistHandler handler;
  late List<Deck> toImport;
  late MockDeckPicker mockDeckPicker;

  setUp(() {
    toImport = List.filled(
      10,
      const Deck(
        id: '550cae88-2247-4379-a956-b3e5a2cadd9a',
        slides: [],
        filePath: null,
      ),
    );

    mockDeckPicker = MockDeckPicker();
    when(() => mockDeckPicker.pick()).thenAnswer((_) => Future.value(toImport));

    handler = ImportDecksToPlaylistHandler(deckPicker: mockDeckPicker);

    request = ImportDecksToPlaylistRequest(Playlist(name: 'main'));
  });

  group('ImportDecksToPlaylistHandler', () {
    test('should import decks to playlist', () async {
      await expectLater(
        handler.call(request),
        completion(
          isA<ImportDecksToPlaylistSuccess>()
              .having((r) => r.playlist.list, 'list', equals(toImport))
              .having((r) => r.imported, 'imported', equals(toImport)),
        ),
      );

      verify(() => mockDeckPicker.pick());
    });

    test('should return cancelled if no decks are picked', () async {
      when(() => mockDeckPicker.pick())
          .thenAnswer((_) => Future.value(const []));

      await expectLater(
        handler.call(request),
        completion(isA<ImportDecksToPlaylistCancelled>()),
      );

      verify(() => mockDeckPicker.pick());
    });
  });
}
