import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

export 'editor_controller.dart';
export 'inmemory_deck_repository.dart';
export 'inmemory_playlist_repository.dart';
export 'markdown_deck_parser.dart';
export 'notifications.dart';
export 'system_deck_picker.dart';
export 'system_presentation_controller.dart';
export 'theme_controller.dart';

extension Services on GetIt {
  void registerServices() {
    registerLazySingleton<IDeckPicker>(
      () =>
          SystemDeckPicker(parser: this<IDeckParser>(), logger: this<Logger>()),
    );

    registerLazySingleton<IPresentationController>(
      () => SystemPresentationController(),
    );

    registerLazySingleton<IPlaylistRepository>(
      () => InMemoryPlaylistRepository(),
    );

    registerLazySingleton<IThemeController>(() => ThemeController());

    registerLazySingleton<IEditorController>(() => EditorController());

    registerFactory<IDeckParser>(() => MarkdownDeckParser());

    registerCachedFactory<IDeckRepository>(
      () => InMemoryDeckRepository(logger: this<Logger>()),
    );

    registerLazySingleton<INotifier>(() => Notifications());
  }
}
