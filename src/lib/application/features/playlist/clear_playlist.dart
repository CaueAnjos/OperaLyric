import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'clear_playlist.freezed.dart';

@freezed
final class ClearPlaylistRequest(
  final Playlist playlist, {
  final PresentationSession? session,
  final bool force = false,
}) with _$ClearPlaylistRequest implements IRequest<ClearPlaylistResult>;

@freezed
sealed class ClearPlaylistResult with _$ClearPlaylistResult {
  const factory ClearPlaylistResult.success(Playlist playlist) =
      ClearPlaylistSuccess;

  const factory ClearPlaylistResult.beingPresented(
    PresentationSession session,
  ) = ClearPlaylistBeingPresented;
}

final class ClearPlaylistHandler({final INotifier? notifier})
    implements IRequestHandler<ClearPlaylistRequest, ClearPlaylistResult> {
  @override
  Future<ClearPlaylistResult> call(ClearPlaylistRequest request) async {
    if (request.force) {
      return ClearPlaylistResult.success(
        request.playlist.copyWith(list: const []),
      );
    }

    final session = request.session;
    if (session != null && request.playlist.list.contains(session.presenting)) {
      notifier?.snack(
        'Decks from playlist ${request.playlist.name} are been presented',
      );

      return ClearPlaylistResult.beingPresented(session);
    }

    return ClearPlaylistResult.success(
      request.playlist.copyWith(list: const []),
    );
  }
}
