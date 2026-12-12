import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

void main() {
  late AddDeckToPlaylistCommand command;
  late AddDeckToPlaylistHandler handler;
  late Deck sampleDeck;
  late MockPlayListRepository mockRepo;

  setUp(() {
    sampleDeck = const Deck(
      id: '9e30850a-e712-4760-a9a3-31caa29bb445',
      slides: [],
      filePath: null,
    );

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.addDeck(sampleDeck)).thenAnswer((_) => Future.value());

    handler = AddDeckToPlaylistHandler(playlistRepo: mockRepo);
    command = AddDeckToPlaylistCommand(toAdd: sampleDeck);
  });

  group('AddDeckToPlaylistHandler', () {
    test('should add a deck to playlist', () async {
      await expectLater(handler.call(command), completes);

      verify(() => mockRepo.addDeck(sampleDeck)).called(1);
    });
  });
}
