import 'package:operalyric/application/application.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';

void bootstrap() {
  final getIt = GetIt.instance;

  final mediator = Mediator(Pipeline());
  mediator.registerFeaturesHandlers(getIt);

  getIt.registerSingleton(mediator);

  // TODO: register needed services
}
