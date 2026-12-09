import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  late ThemeManager themeManager;

  setUp(() {
    themeManager = ThemeManager();
  });

  group("ThemeManager", () {
    test("brightness should be the same as the system", () {
      expect(
        themeManager.brightness.name,
        WidgetsBinding.instance.platformDispatcher.platformBrightness.name,
      );
    });

    test("toggleBrightness should set brightness to light when dark", () async {
      themeManager.setBrightness(ThemeBrightness.dark);
      themeManager.toggleBrightness();

      expect(themeManager.brightness, ThemeBrightness.light);
    });

    test("toggleBrightness should set brightness to dark when light", () async {
      themeManager.setBrightness(ThemeBrightness.light);
      themeManager.toggleBrightness();

      expect(themeManager.brightness, ThemeBrightness.dark);
    });
  });
}
