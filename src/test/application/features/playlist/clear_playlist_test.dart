import 'package:operalyric/application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/domain/entities/entities.dart';

final class MockPlayListRepository extends Mock implements IPlaylistRepository;

void main() {
  late ClearPlaylistRequest request;
  late ClearPlaylistHandler handler;

  setUp(() {
    registerFallbackValue(NotificationLevel.info);

    handler = ClearPlaylistHandler();
    request = ClearPlaylistRequest(Playlist(name: 'main'));
  });

  group('ClearPlaylistHandler', () {
    test('should clear playlist', () async {
      request = ClearPlaylistRequest(
        const Playlist(
          name: 'main',
          list: [
            Deck(id: 'cca8d791-c683-4018-927f-45db9d998dce'),
            Deck(id: 'c6bdab3d-7bb0-4ba6-961a-0901d29866ee'),
            Deck(id: 'e7fb37d5-449a-42ff-a5c5-dc3223ca2fc6'),
          ],
        ),
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<ClearPlaylistSuccess>().having(
            (r) => r.playlist.list,
            'list',
            const [],
          ),
        ),
      );
    });

    test('should clear playlist if force', () async {
      const deck = Deck(
        id: '80614596-79a1-4249-b236-f5879aa5b567',
        filePath: null,
        slides: [],
      );

      final session = PresentationSession(presenting: deck);

      request = request.copyWith(session: session, force: true);
      request = request.copyWith.playlist(
        list: [
          Deck(id: 'cca8d791-c683-4018-927f-45db9d998dce'),
          Deck(id: 'c6bdab3d-7bb0-4ba6-961a-0901d29866ee'),
          Deck(id: 'e7fb37d5-449a-42ff-a5c5-dc3223ca2fc6'),
          deck,
        ],
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<ClearPlaylistSuccess>().having(
            (r) => r.playlist.list,
            'list',
            const [],
          ),
        ),
      );
    });

    test('should not clear playlist if containing deck presenting', () async {
      const deck = Deck(
        id: '80614596-79a1-4249-b236-f5879aa5b567',
        filePath: null,
        slides: [],
      );

      final session = PresentationSession(presenting: deck);

      request = request.copyWith(session: session);
      request = request.copyWith.playlist(
        list: [
          Deck(id: 'cca8d791-c683-4018-927f-45db9d998dce'),
          Deck(id: 'c6bdab3d-7bb0-4ba6-961a-0901d29866ee'),
          Deck(id: 'e7fb37d5-449a-42ff-a5c5-dc3223ca2fc6'),
          deck,
        ],
      );

      await expectLater(
        handler.call(request),
        completion(
          isA<ClearPlaylistBeingPresented>().having(
            (r) => r.session,
            'session',
            equals(request.session),
          ),
        ),
      );
    });
  });
}
