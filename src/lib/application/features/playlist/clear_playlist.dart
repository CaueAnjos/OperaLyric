import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

final class ClearPlaylistCommand extends ICommand {}

final class ClearPlaylistHandler extends ICommandHandler<ClearPlaylistCommand> {
  ClearPlaylistHandler({required this.playlistRepo});

  final IPlaylistRepository playlistRepo;

  @override
  Future<void> call(ClearPlaylistCommand request) async {
    await playlistRepo.clear();
  }
}
