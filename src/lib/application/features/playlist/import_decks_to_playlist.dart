import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

final class ImportDecksToPlaylistCommand extends ICommand {}

final class ImportDecksToPlaylistHandler
    extends ICommandHandler<ImportDecksToPlaylistCommand> {
  ImportDecksToPlaylistHandler({
    required this.playlistRepo,
    required this.deckPicker,
  });

  final IPlaylistRepository playlistRepo;
  final IDeckPicker deckPicker;

  @override
  Future<void> call(ImportDecksToPlaylistCommand request) async {
    final toAdd = await deckPicker.picke();
    await playlistRepo.addDecks(toAdd);
  }
}
