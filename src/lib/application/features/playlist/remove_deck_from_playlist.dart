import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class RemoveDeckFromPlaylistRequest
    implements IRequest<RemoveDeckFromPlaylistResult> {
  final Deck toRemove;

  RemoveDeckFromPlaylistRequest({required this.toRemove});
}

sealed class RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistDeckNotInPlaylist
    extends RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistDeckBeingPresented
    extends RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistSuccess
    extends RemoveDeckFromPlaylistResult {}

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
      return RemoveDeckFromPlaylistDeckBeingPresented();
    }

    if (!await playlistRepo.containsDeck(request.toRemove)) {
      return RemoveDeckFromPlaylistDeckNotInPlaylist();
    }

    await playlistRepo.removeDeck(request.toRemove);
    return RemoveDeckFromPlaylistSuccess();
  }
}
