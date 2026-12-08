import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class MockPlayListRepository extends Mock
    implements IPlaylistRepository {}

void main() {
  late ClearPlaylistCommand command;
  late ClearPlaylistHandler handler;
  late MockPlayListRepository mockRepo;

  setUp(() {
    mockRepo = MockPlayListRepository();
    when(() => mockRepo.clear()).thenAnswer((_) => Future.value());

    handler = ClearPlaylistHandler(playlistRepo: mockRepo);
    command = ClearPlaylistCommand();
  });

  group("ClearPlaylistHandler", () {
    test("should clear playlist", () async {
      await expectLater(handler.call(command), completes);

      verify(() => mockRepo.clear()).called(1);
    });
  });
}
