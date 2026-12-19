import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/presentation/presentation.dart';

final class OperaApp extends StatelessWidget {
  const OperaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc(
        mediator: GetIt.instance<Mediator>(),
        themeController: GetIt.instance<IThemeController>(),
      ),
      child: BlocBuilder<ThemeBloc, ThemeMode>(
        builder: (context, themeMode) => MaterialApp(
          scaffoldMessengerKey: GetIt.instance<INotifier>().snackbarKey,
          debugShowCheckedModeBanner: false,
          themeMode: themeMode,
          theme: ThemeData.from(
            colorScheme: ColorScheme.fromSeed(
              seedColor: kSecond,
              brightness: Brightness.light,
            ),
          ),
          darkTheme: ThemeData.from(
            colorScheme: ColorScheme.fromSeed(
              seedColor: kPrimary,
              brightness: Brightness.dark,
            ),
          ),
          home: const HomePage(),
        ),
      ),
    );
  }
}
