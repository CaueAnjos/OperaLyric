import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/domain/domain.dart';

part 'reorder_playlist.freezed.dart';

@freezed
final class ReorderPlaylistRequest({
  required final int from,
  required final int to,
}) with _$ReorderPlaylistRequest implements IRequest<ReorderPlaylistResult>;

@freezed
sealed class ReorderPlaylistResult with _$ReorderPlaylistResult {
  const factory ReorderPlaylistResult.success({
    required Deck movedDeck,
    required int from,
    required int to,
  }) = ReorderPlaylistSuccess;

  const factory ReorderPlaylistResult.outOfBounds({
    required int from,
    required int playlistLength,
  }) = ReorderPlaylistFromOutOfBounds;
}

final class ReorderPlaylistHandler({
  required final IPlaylistRepository playlistRepo,
}) implements IRequestHandler<ReorderPlaylistRequest, ReorderPlaylistResult> {
  @override
  Future<ReorderPlaylistResult> call(ReorderPlaylistRequest request) async {
    final movedDeck = await playlistRepo.getAt(request.from);
    if (movedDeck == null) {
      return ReorderPlaylistResult.outOfBounds(
        from: request.from,
        playlistLength: await playlistRepo.length,
      );
    }

    final to = await playlistRepo.move(request.from, request.to);

    return ReorderPlaylistResult.success(
      from: request.from,
      movedDeck: movedDeck,
      to: to,
    );
  }
}
