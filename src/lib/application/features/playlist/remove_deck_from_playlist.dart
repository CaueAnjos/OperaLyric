import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'remove_deck_from_playlist.freezed.dart';

@freezed
final class RemoveDeckFromPlaylistRequest(
  final Playlist playlist,
  final Deck toRemove, {
  final PresentationSession? session,
}) with _$RemoveDeckFromPlaylistRequest
    implements IRequest<RemoveDeckFromPlaylistResult>;

@freezed
sealed class RemoveDeckFromPlaylistResult with _$RemoveDeckFromPlaylistResult {
  const factory RemoveDeckFromPlaylistResult.success(Playlist playlist) =
      RemoveDeckFromPlaylistSuccess;

  const factory RemoveDeckFromPlaylistResult.beingPresented(
    PresentationSession session,
  ) = RemoveDeckFromPlaylistDeckBeingPresented;
}

final class RemoveDeckFromPlaylistHandler({final Logger? logger})
    extends
        IRequestHandler<
          RemoveDeckFromPlaylistRequest,
          RemoveDeckFromPlaylistResult
        > {
  @override
  Future<RemoveDeckFromPlaylistResult> call(
    RemoveDeckFromPlaylistRequest request,
  ) async {
    final session = request.session;
    if (session != null && session.presenting == request.toRemove) {
      return RemoveDeckFromPlaylistResult.beingPresented(session);
    }

    final list = request.playlist.list;
    if (!list.contains(request.toRemove)) {
      logger?.w(
        '[RemoveDeckFromPlaylistHandler]: requested toRemove is not part of playlist ${request.playlist.name}',
      );
    }

    return RemoveDeckFromPlaylistResult.success(
      request.playlist.copyWith(
        list: [...list.where((d) => d != request.toRemove)],
      ),
    );
  }
}
