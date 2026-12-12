import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class ReorderPlaylistRequest extends IRequest<ReorderPlaylistResult> {
  final int from;
  final int to;

  ReorderPlaylistRequest({required this.from, required this.to});
}

sealed class ReorderPlaylistResult {}

final class ReorderPlaylistSuccess extends ReorderPlaylistResult {
  ReorderPlaylistSuccess({
    required this.from,
    required this.movedDeck,
    required this.to,
  });

  final Deck movedDeck;
  final int from;
  final int to;
}

final class ReorderPlaylistFromOutOfBounds extends ReorderPlaylistResult {
  ReorderPlaylistFromOutOfBounds({
    required this.from,
    required this.playlistLength,
  });

  final int from;
  final int playlistLength;
}

final class ReorderPlaylistHandler
    extends IRequestHandler<ReorderPlaylistRequest, ReorderPlaylistResult> {
  ReorderPlaylistHandler({required this.playlistRepo});

  final IPlaylistRepository playlistRepo;

  @override
  Future<ReorderPlaylistResult> call(ReorderPlaylistRequest request) async {
    final movedDeck = await playlistRepo.getAt(request.from);
    if (movedDeck == null) {
      return ReorderPlaylistFromOutOfBounds(
        from: request.from,
        playlistLength: await playlistRepo.length,
      );
    }

    final to = await playlistRepo.move(request.from, request.to);

    return ReorderPlaylistSuccess(
      from: request.from,
      movedDeck: movedDeck,
      to: to,
    );
  }
}
