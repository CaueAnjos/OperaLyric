enum ThemeBrightness { dark, light }

abstract interface class IThemeController {
  Stream<ThemeBrightness> watch();

  ThemeBrightness get brightness;

  void setBrightness(ThemeBrightness brightness);
  void toggleBrightness();
}
