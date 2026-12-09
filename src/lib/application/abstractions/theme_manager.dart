enum ThemeBrightness { dark, light }

abstract interface class IThemeManager {
  Stream<ThemeBrightness> watch();

  ThemeBrightness get brightness;

  void setBrightness(ThemeBrightness brightness);
  void toggleBrightness();
}
