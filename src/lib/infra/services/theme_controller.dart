import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:operalyric/application/application.dart';

final class ThemeController implements IThemeController {
  ThemeBrightness _brightness =
      WidgetsBinding.instance.platformDispatcher.platformBrightness ==
              Brightness.light
          ? ThemeBrightness.light
          : ThemeBrightness.dark;

  @override
  ThemeBrightness get brightness => _brightness;

  @override
  void setBrightness(ThemeBrightness brightness) {
    _brightness = brightness;
    _push(_brightness);
  }

  final _controller = StreamController<ThemeBrightness>.broadcast();

  void _push(ThemeBrightness event) => _controller.add(event);

  @override
  Stream<ThemeBrightness> watch() async* {
    yield* _controller.stream;
  }

  @override
  void toggleBrightness() {
    setBrightness(
      brightness == ThemeBrightness.dark
          ? ThemeBrightness.light
          : ThemeBrightness.dark,
    );
  }
}
