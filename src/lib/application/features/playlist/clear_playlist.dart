import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

final class ClearPlaylistRequest extends IRequest<ClearPlaylistResult> {}

sealed class ClearPlaylistResult {}

final class ClearPlaylistSuccess extends ClearPlaylistResult {}

final class ClearPlaylistBeingPresented extends ClearPlaylistResult {}

final class ClearPlaylistHandler
    extends IRequestHandler<ClearPlaylistRequest, ClearPlaylistResult> {
  ClearPlaylistHandler({
    required this.playlistRepo,
    required this.presentationController,
  });

  final IPlaylistRepository playlistRepo;
  final IPresentationController presentationController;

  @override
  Future<ClearPlaylistResult> call(ClearPlaylistRequest request) async {
    final presentingDeck = presentationController.isPresenting
        ? presentationController.currentDeck
        : null;

    if (presentingDeck != null &&
        await playlistRepo.containsDeck(presentingDeck)) {
      return ClearPlaylistBeingPresented();
    }

    await playlistRepo.clear();
    return ClearPlaylistSuccess();
  }
}
