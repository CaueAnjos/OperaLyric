import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

Future<void> bootstrap() async {
  final getIt = GetIt.instance;
  await getIt.reset();

  final mediator = Mediator(Pipeline());
  mediator.registerFeaturesHandlers(getIt);

  getIt
    ..registerSingleton(mediator)
    ..registerServices();
}
