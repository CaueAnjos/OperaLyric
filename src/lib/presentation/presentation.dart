import 'package:get_it/get_it.dart';
import 'package:operalyric/presentation/presentation.dart';

export 'features/features.dart';
export 'shared/shared.dart';

extension PresentationBlocs on GetIt {
  void registerPresentationBlocs() {
    registerFeaturesBlocs();
  }
}
