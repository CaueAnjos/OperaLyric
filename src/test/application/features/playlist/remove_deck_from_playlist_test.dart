import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late RemoveDeckFromPlaylistRequest request;
  late RemoveDeckFromPlaylistHandler handler;

  const toRemove = Deck(
    id: 'deb00c53-b805-40a5-a639-91851b24a026',
    slides: [],
    filePath: null,
  );

  setUp(() {
    handler = RemoveDeckFromPlaylistHandler();

    request = RemoveDeckFromPlaylistRequest(
      Playlist(name: 'main', list: const [toRemove]),
      toRemove,
    );
  });

  group('RemoveDeckFromPlaylistHandler', () {
    test('should remove a deck from playlist', () async {
      await expectLater(
        handler.call(request),
        completion(
          isA<RemoveDeckFromPlaylistSuccess>().having(
            (r) => r.playlist.list,
            'list',
            equals(const []),
          ),
        ),
      );
    });

    test(
      'should not remove a deck from playlist when the deck being presented',
      () async {
        final session = PresentationSession(presenting: toRemove);

        request = request.copyWith(session: session);

        await expectLater(
          handler.call(request),
          completion(
            isA<RemoveDeckFromPlaylistDeckBeingPresented>().having(
              (r) => r.session,
              'session',
              equals(session),
            ),
          ),
        );
      },
    );
  });
}
