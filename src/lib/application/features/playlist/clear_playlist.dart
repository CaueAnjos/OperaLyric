import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

part 'clear_playlist.freezed.dart';

@freezed
final class ClearPlaylistRequest
    with _$ClearPlaylistRequest
    implements IRequest<ClearPlaylistResult>;

@freezed
sealed class ClearPlaylistResult with _$ClearPlaylistResult {
  const factory ClearPlaylistResult.success() = ClearPlaylistSuccess;

  const factory ClearPlaylistResult.beingPresented() =
      ClearPlaylistBeingPresented;
}

final class ClearPlaylistHandler({
  required final IPlaylistRepository playlistRepo,
  required final IPresentationController presentationController,
}) implements IRequestHandler<ClearPlaylistRequest, ClearPlaylistResult> {
  @override
  Future<ClearPlaylistResult> call(ClearPlaylistRequest request) async {
    final presentingDeck = presentationController.isPresenting
        ? presentationController.currentDeck
        : null;

    if (presentingDeck != null &&
        await playlistRepo.containsDeck(presentingDeck)) {
      return ClearPlaylistResult.beingPresented();
    }

    await playlistRepo.clear();
    return ClearPlaylistResult.success();
  }
}
