import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:mediatr/mediatr.dart';

part 'add_deck_to_playlist.freezed.dart';

@freezed
final class AddDeckToPlaylistCommand({required final Deck toAdd})
    with _$AddDeckToPlaylistCommand
    implements ICommand;

final class AddDeckToPlaylistHandler
    extends ICommandHandler<AddDeckToPlaylistCommand> {
  AddDeckToPlaylistHandler({required this.playlistRepo});

  final IPlaylistRepository playlistRepo;

  @override
  Future<void> call(AddDeckToPlaylistCommand request) async {
    await playlistRepo.addDeck(request.toAdd);
  }
}
