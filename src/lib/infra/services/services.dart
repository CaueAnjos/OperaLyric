import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

export 'inmemory_deck_repository.dart';
export 'notifications.dart';
export 'system_deck_picker.dart';

extension Services on GetIt {
  void registerServices() {
    registerCachedFactory<IDeckPicker>(
      () => SystemDeckPicker(
        deckRepository: this<IDeckRepository>(),
        logger: this<Logger>(),
      ),
    );

    registerCachedFactory<IDeckRepository>(
      () => InMemoryDeckRepository(logger: this<Logger>()),
    );

    registerLazySingleton<INotifier>(() => Notifications());
  }
}
