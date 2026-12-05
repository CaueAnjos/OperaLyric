import 'package:OperaLyric/application/application.dart';
import 'package:OperaLyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class RemoveDeckFromPlaylistRequest
    implements IRequest<RemoveDeckFromPlaylistResult> {
  final EntityId toRemove;

  RemoveDeckFromPlaylistRequest({required this.toRemove});
}

sealed class RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistResultDeckNotInPlaylist
    extends RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistResultDeckBeingPresented
    extends RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistResultSuccess
    extends RemoveDeckFromPlaylistResult {}

final class RemoveDeckFromPlaylistHandler extends IRequestHandler<
    RemoveDeckFromPlaylistRequest, RemoveDeckFromPlaylistResult> {
  RemoveDeckFromPlaylistHandler(
      {required this.playlistRepo, required this.presentationManager});

  final IPlaylistRepository playlistRepo;
  final IPresentationManager presentationManager;

  @override
  Future<RemoveDeckFromPlaylistResult> call(
      RemoveDeckFromPlaylistRequest request) async {
    final presentingDeck = await presentationManager.currentDeck;
    if (presentingDeck.id == request.toRemove) {
      return RemoveDeckFromPlaylistResultDeckBeingPresented();
    }

    if (!await playlistRepo.containsDeck(request.toRemove)) {
      return RemoveDeckFromPlaylistResultDeckNotInPlaylist();
    }

    await playlistRepo.removeDeck(request.toRemove);
    return RemoveDeckFromPlaylistResultSuccess();
  }
}
