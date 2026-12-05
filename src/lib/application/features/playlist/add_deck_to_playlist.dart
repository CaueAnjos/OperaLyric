import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

final class AddDeckToPlaylistCommand extends ICommand {
  final Deck toAdd;

  AddDeckToPlaylistCommand({required this.toAdd});
}

final class AddDeckToPlaylistHandler
    extends ICommandHandler<AddDeckToPlaylistCommand> {
  AddDeckToPlaylistHandler({required this.playlistRepo});

  final IPlaylistRepository playlistRepo;

  @override
  Future<void> call(AddDeckToPlaylistCommand request) async {
    await playlistRepo.addDeck(request.toAdd);
  }
}
