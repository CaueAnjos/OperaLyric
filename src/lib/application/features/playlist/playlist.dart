import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';

export 'clear_playlist.dart';
export 'import_decks_to_playlist.dart';
export 'remove_deck_from_playlist.dart';

extension PlaylistHandlers on Mediator {
  void registerPlaylistHandlers(GetIt getIt) {
    registerHandler<
      ClearPlaylistRequest,
      ClearPlaylistResult,
      ClearPlaylistHandler
    >(() => ClearPlaylistHandler(notifier: getIt<INotifier>()));

    registerHandler<
      ImportDecksToPlaylistRequest,
      ImportDecksToPlaylistResult,
      ImportDecksToPlaylistHandler
    >(
      () => ImportDecksToPlaylistHandler(
        deckPicker: getIt<IDeckPicker>(),
        notifier: getIt<INotifier>(),
      ),
    );

    registerHandler<
      RemoveDeckFromPlaylistRequest,
      RemoveDeckFromPlaylistResult,
      RemoveDeckFromPlaylistHandler
    >(() => RemoveDeckFromPlaylistHandler(logger: getIt<Logger>()));
  }
}
