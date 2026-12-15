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

  const factory ImportDecksToPlaylistResult.cancelled({
    required String reason,
  }) = ImportDecksToPlaylistCancelled;
}

final class ImportDecksToPlaylistHandler({
  required final IPlaylistRepository playlistRepo,
  required final IDeckPicker deckPicker,
}) implements
    IRequestHandler<ImportDecksToPlaylistRequest, ImportDecksToPlaylistResult> {
  @override
  Future<ImportDecksToPlaylistResult> call(
    ImportDecksToPlaylistRequest request,
  ) async {
    final toAdd = await deckPicker.pick();
    if (toAdd.isEmpty) {
      return ImportDecksToPlaylistResult.cancelled(
        reason: 'no decks were picked',
      );
    }

    await playlistRepo.addDecks(toAdd);
    return ImportDecksToPlaylistResult.success();
  }
}
