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
    registerHandler<
      ReorderPlaylistRequest,
      ReorderPlaylistResult,
      ReorderPlaylistHandler
    >(() => ReorderPlaylistHandler(playlistRepo: getIt<IPlaylistRepository>()));

    registerHandler<AddDeckToPlaylistCommand, void, AddDeckToPlaylistHandler>(
      () =>
          AddDeckToPlaylistHandler(playlistRepo: getIt<IPlaylistRepository>()),
    );

    registerHandler<
      ClearPlaylistRequest,
      ClearPlaylistResult,
      ClearPlaylistHandler
    >(
      () => ClearPlaylistHandler(
        playlistRepo: getIt<IPlaylistRepository>(),
        presentationController: getIt<IPresentationController>(),
      ),
    );

    registerHandler<
      ImportDecksToPlaylistRequest,
      ImportDecksToPlaylistResult,
      ImportDecksToPlaylistHandler
    >(
      () => ImportDecksToPlaylistHandler(
        playlistRepo: getIt<IPlaylistRepository>(),
        deckPicker: getIt<IDeckPicker>(),
        notifier: getIt<INotifier>(),
      ),
    );

    registerHandler<
      RemoveDeckFromPlaylistRequest,
      RemoveDeckFromPlaylistResult,
      RemoveDeckFromPlaylistHandler
    >(
      () => RemoveDeckFromPlaylistHandler(
        playlistRepo: getIt<IPlaylistRepository>(),
        presentationController: getIt<IPresentationController>(),
      ),
    );
  }
}
