import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/bootstrap.dart';
import 'package:operalyric/presentation/presentation.dart';

void main() {
  group("ThemeBloc", () {
    WidgetsFlutterBinding.ensureInitialized();

    late Mediator mediator;
    late IThemeManager themeManager;
    late ThemeBloc themeBloc;

    setUp(() async {
      await bootstrap();

      mediator = GetIt.instance<Mediator>();
      themeManager = GetIt.instance<IThemeManager>();

      themeBloc = ThemeBloc(
        mediator: mediator,
        themeManager: themeManager,
      );
    });

    blocTest(
      "on ThemeToggle should toggle theme to dark",
      build: () => themeBloc,
      setUp: () => themeManager.setBrightness(ThemeBrightness.light),
      act: (bloc) => bloc.add(ThemeToggle()),
      expect: () => [ThemeMode.dark],
    );

    blocTest(
      "on ThemeToggle should toggle theme to light",
      build: () => themeBloc,
      setUp: () => themeManager.setBrightness(ThemeBrightness.dark),
      act: (bloc) => bloc.add(ThemeToggle()),
      expect: () => [ThemeMode.light],
    );
  });
}
