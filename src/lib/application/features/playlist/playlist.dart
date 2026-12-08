import 'package:operalyric/application/application.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';

export 'add_deck_to_playlist.dart';
export 'clear_playlist.dart';
export 'import_decks_to_playlist.dart';
export 'remove_deck_from_playlist.dart';
export 'reorder_playlist.dart';

extension PlaylistHandlers on Mediator {
  void registerPlaylistHandlers(GetIt getIt) {
    this
      ..registerHandler(() => ReorderPlaylistHandler(
            playlistRepo: getIt<IPlaylistRepository>(),
          ))
      ..registerHandler(() => AddDeckToPlaylistHandler(
            playlistRepo: getIt<IPlaylistRepository>(),
          ))
      ..registerHandler(() => ClearPlaylistHandler(
            playlistRepo: getIt<IPlaylistRepository>(),
          ))
      ..registerHandler(() => ImportDecksToPlaylistHandler(
            playlistRepo: getIt<IPlaylistRepository>(),
            deckPicker: getIt<IDeckPicker>(),
          ))
      ..registerHandler(() => RemoveDeckFromPlaylistHandler(
            playlistRepo: getIt<IPlaylistRepository>(),
            presentationManager: getIt<IPresentationManager>(),
          ));
  }
}
