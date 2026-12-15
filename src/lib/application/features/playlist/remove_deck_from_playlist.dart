import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'remove_deck_from_playlist.freezed.dart';

@freezed
final class RemoveDeckFromPlaylistRequest({required final Deck toRemove})
    with _$RemoveDeckFromPlaylistRequest
    implements IRequest<RemoveDeckFromPlaylistResult>;

@freezed
sealed class RemoveDeckFromPlaylistResult with _$RemoveDeckFromPlaylistResult {
  const factory RemoveDeckFromPlaylistResult.success() =
      RemoveDeckFromPlaylistSuccess;

  const factory RemoveDeckFromPlaylistResult.beingPresented() =
      RemoveDeckFromPlaylistDeckBeingPresented;

  const factory RemoveDeckFromPlaylistResult.notInPlayList() =
      RemoveDeckFromPlaylistDeckNotInPlaylist;
}

final class RemoveDeckFromPlaylistHandler
    extends
        IRequestHandler<
          RemoveDeckFromPlaylistRequest,
          RemoveDeckFromPlaylistResult
        > {
  RemoveDeckFromPlaylistHandler({
    required this.playlistRepo,
    required this.presentationController,
  });

  final IPlaylistRepository playlistRepo;
  final IPresentationController presentationController;

  @override
  Future<RemoveDeckFromPlaylistResult> call(
    RemoveDeckFromPlaylistRequest request,
  ) async {
    final presentingDeck = presentationController.currentDeck;
    if (presentingDeck?.id == request.toRemove.id) {
      return RemoveDeckFromPlaylistResult.beingPresented();
    }

    if (!await playlistRepo.containsDeck(request.toRemove)) {
      return RemoveDeckFromPlaylistResult.notInPlayList();
    }

    await playlistRepo.removeDeck(request.toRemove);
    return RemoveDeckFromPlaylistResult.success();
  }
}
