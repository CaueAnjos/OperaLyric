import 'package:get_it/get_it.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

export 'system_deck_picker.dart';

extension Services on GetIt {
  void registerServices() {
    registerLazySingleton<IDeckPicker>(() => SystemDeckPicker());
  }
}
