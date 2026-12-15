import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mediatr/mediatr.dart';
import 'package:operalyric/application/application.dart';

sealed class ThemeEvent {}

final class _ThemeSubscribe extends ThemeEvent {}

final class ThemeToggle extends ThemeEvent {}

final class ThemeBloc extends Bloc<ThemeEvent, ThemeMode> {
  ThemeBloc({
    required this.mediator,
    required this.themeController,
  }) : super(_toThemeMode(themeController.brightness)) {
    on<_ThemeSubscribe>((event, emit) => emit.forEach(
          themeController.watch(),
          onData: _toThemeMode,
        ));

    on<ThemeToggle>((event, emit) async {
      await mediator.send(ToggleThemeCommand());
    });

    add(_ThemeSubscribe());
  }

  final Mediator mediator;
  final IThemeController themeController;

  static ThemeMode _toThemeMode(ThemeBrightness state) =>
      state == ThemeBrightness.dark ? ThemeMode.dark : ThemeMode.light;
}
