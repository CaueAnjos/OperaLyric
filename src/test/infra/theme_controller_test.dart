import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  late ThemeController themeController;

  setUp(() {
    themeController = ThemeController();
  });

  group('ThemeController', () {
    test('brightness should be the same as the system', () {
      expect(
        themeController.brightness.name,
        WidgetsBinding.instance.platformDispatcher.platformBrightness.name,
      );
    });

    test('toggleBrightness should set brightness to light when dark', () async {
      themeController.setBrightness(ThemeBrightness.dark);
      themeController.toggleBrightness();

      expect(themeController.brightness, ThemeBrightness.light);
    });

    test('toggleBrightness should set brightness to dark when light', () async {
      themeController.setBrightness(ThemeBrightness.light);
      themeController.toggleBrightness();

      expect(themeController.brightness, ThemeBrightness.dark);
    });
  });
}
