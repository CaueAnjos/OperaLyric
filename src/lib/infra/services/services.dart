import 'package:get_it/get_it.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

export 'inmemory_playlist_repository.dart';
export 'system_deck_picker.dart';
export 'system_presentation_manager.dart';
export 'theme_manager.dart';

extension Services on GetIt {
  void registerServices() {
    registerLazySingleton<IDeckPicker>(() => SystemDeckPicker());
    registerLazySingleton<IPresentationManager>(
      () => SystemPresentationManager(),
    );
    registerLazySingleton<IPlaylistRepository>(
      () => InMemoryPlaylistRepository(),
    );
    registerLazySingleton<IThemeManager>(
      () => ThemeManager(),
    );
  }
}
