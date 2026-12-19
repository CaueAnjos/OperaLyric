import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/application/application.dart';
import 'package:mediatr/mediatr.dart';

part 'import_decks_to_playlist.freezed.dart';

@freezed
final class ImportDecksToPlaylistRequest
    with _$ImportDecksToPlaylistRequest
    implements IRequest<ImportDecksToPlaylistResult>;

@freezed
sealed class ImportDecksToPlaylistResult with _$ImportDecksToPlaylistResult {
  const factory ImportDecksToPlaylistResult.success() =
      ImportDecksToPlaylistSuccess;

  const factory ImportDecksToPlaylistResult.cancelled() =
      ImportDecksToPlaylistCancelled;
}

final class ImportDecksToPlaylistHandler({
  required final IPlaylistRepository playlistRepo,
  required final IDeckPicker deckPicker,
  required final INotifier notifier,
}) implements
    IRequestHandler<ImportDecksToPlaylistRequest, ImportDecksToPlaylistResult> {
  @override
  Future<ImportDecksToPlaylistResult> call(
    ImportDecksToPlaylistRequest request,
  ) async {
    final toAdd = await deckPicker.pick();
    if (toAdd.isEmpty) {
      notifier.snack('No decks were picked', NotificationLevel.error);
      return ImportDecksToPlaylistResult.cancelled();
    }

    await playlistRepo.addDecks(toAdd);
    notifier.snack('Decks imported', NotificationLevel.success);
    return ImportDecksToPlaylistResult.success();
  }
}
