import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/bootstrap.dart';
import 'package:operalyric/presentation/presentation.dart';

void main() {
  group('ThemeBloc', () {
    WidgetsFlutterBinding.ensureInitialized();

    late Mediator mediator;
    late IThemeController themeController;
    late ThemeBloc themeBloc;

    setUp(() async {
      await bootstrap();

      mediator = GetIt.instance<Mediator>();
      themeController = GetIt.instance<IThemeController>();

      themeBloc = ThemeBloc(
        mediator: mediator,
        themeController: themeController,
      );
    });

    blocTest(
      'on ThemeToggle should toggle theme to dark',
      build: () => themeBloc,
      setUp: () => themeController.setBrightness(ThemeBrightness.light),
      act: (bloc) => bloc.add(ThemeToggle()),
      expect: () => [ThemeMode.dark],
    );

    blocTest(
      'on ThemeToggle should toggle theme to light',
      build: () => themeBloc,
      setUp: () => themeController.setBrightness(ThemeBrightness.dark),
      act: (bloc) => bloc.add(ThemeToggle()),
      expect: () => [ThemeMode.light],
    );
  });
}
