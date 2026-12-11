import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

void main() {
  late ReorderPlaylistRequest command;
  late ReorderPlaylistHandler handler;
  late MockPlayListRepository mockRepo;

  setUp(() {
    mockRepo = MockPlayListRepository();
    when(() => mockRepo.move(5, 6)).thenAnswer((_) => Future.value(6));
    when(() => mockRepo.getAt(5)).thenAnswer((_) => Future.value(Deck()));

    handler = ReorderPlaylistHandler(playlistRepo: mockRepo);
    command = ReorderPlaylistRequest(from: 5, to: 6);
  });

  group('ReorderPlaylistHandler', () {
    test('should reorder playlist', () async {
      await expectLater(
        handler.call(command),
        completion(
          isA<ReorderPlaylistResultSuccess>()
              .having((r) => r.from, 'from', equals(5))
              .having((r) => r.to, 'to', equals(6))
              .having((r) => r.movedDeck, 'movedDeck', isNotNull),
        ),
      );
    });

    test('should not reorder playlist when from is out of bounds', () async {
      when(() => mockRepo.getAt(5)).thenAnswer((_) => Future.value(null));
      when(() => mockRepo.length).thenAnswer((_) => Future.value(4));

      await expectLater(
        handler.call(command),
        completion(
          isA<ReorderPlaylistResultFromOutOfBounds>()
              .having((r) => r.from, 'from', equals(5))
              .having((r) => r.playlistLength, 'playlistLength', equals(4)),
        ),
      );
    });
  });
}
