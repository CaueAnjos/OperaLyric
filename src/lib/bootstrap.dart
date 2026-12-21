import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/web.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';
import 'package:operalyric/presentation/presentation.dart';

final class LoggingBehavior({required final Logger logger})
    extends IPipelineBehavior {
  @override
  Future process(IRequest request, RequestHandlerDelegate next) async {
    logger.i('''[mediator request] ${request.runtimeType}: 
$request''');

    final response = await next(request);

    logger.i('''[mediator response] ${response.runtimeType}: 
$response''');
    return response;
  }
}

final class Observer({required final Logger logger}) extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    logger.t('${bloc.runtimeType} $change');
  }
}

Future<void> bootstrap() async {
  final getIt = GetIt.instance;
  await getIt.reset();

  getIt.registerFactory(
    () => Logger(
      printer: PrettyPrinter(
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        methodCount: 0,
      ),
    ),
  );

  final pipeline = Pipeline();
  pipeline.addMiddleware(LoggingBehavior(logger: getIt<Logger>()));

  final mediator = Mediator(pipeline);
  mediator.registerFeaturesHandlers(getIt);

  getIt
    ..registerSingleton(mediator)
    ..registerServices()
    ..registerFeaturesBlocs();

  // Bloc.observer = Observer(logger: getIt<Logger>());
}
