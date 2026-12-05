import 'package:OperaLyric/application/application.dart';
import 'package:OperaLyric/domain/domain.dart';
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
    sampleDeck = Deck();

    mockRepo = MockPlayListRepository();
    when(() => mockRepo.addDeck(sampleDeck)).thenAnswer((_) => Future.value());

    handler = AddDeckToPlaylistHandler(playlistRepo: mockRepo);
    command = AddDeckToPlaylistCommand(toAdd: sampleDeck);
  });

  group("AddDeckToPlaylistHandler", () {
    test("should add a deck to playlist", () async {
      await expectLater(handler.call(command), completes);

      expect(verify(() => mockRepo.addDeck(sampleDeck)).callCount, equals(1));
    });
  });
}
