import 'package:freezed_annotation/freezed_annotation.dart';

part 'slide_theme.freezed.dart';
part 'slide_theme.g.dart';

@freezed
@JsonSerializable()
final class const ColorValue(final int value) with _$ColorValue {
  factory ColorValue.fromJson(Map<String, dynamic> json) =>
      _$ColorValueFromJson(json);

  Map<String, dynamic> toJson() => _$ColorValueToJson(this);
}

@freezed
@JsonSerializable()
final class const SlideTheme({
  required final String name,
  required final List<ColorValue> gradient,
  required final ColorValue accent,
  final bool dark = true,
}) with _$SlideTheme {
  @Deprecated('Use `SlideThemeRepository.getByName` instead')
  factory SlideTheme.fromName(String? name) => kThemes[name] ?? stage;

  ColorValue get fg =>
      dark ? ColorValue(0xFFFFFFFF) : const ColorValue(0xFF1C1917);

  factory SlideTheme.fromJson(Map<String, dynamic> json) =>
      _$SlideThemeFromJson(json);

  Map<String, dynamic> toJson() => _$SlideThemeToJson(this);

  // TODO: create a way to add new themes using UI
  static const midnight = SlideTheme(
    name: 'Midnight',
    gradient: [ColorValue(0xFF0F172A), ColorValue(0xFF312E81)],
    accent: ColorValue(0xFF93C5FD),
  );

  static const coral = SlideTheme(
    name: 'Coral',
    gradient: [ColorValue(0xFF4C0519), ColorValue(0xFFE11D48)],
    accent: ColorValue(0xFFFDE68A),
  );

  static const lagoon = SlideTheme(
    name: 'Lagoon',
    gradient: [ColorValue(0xFF042F2E), ColorValue(0xFF0E7490)],
    accent: ColorValue(0xFF5EEAD4),
  );

  static const moss = SlideTheme(
    name: 'Moss',
    gradient: [ColorValue(0xFF14290F), ColorValue(0xFF3F6212)],
    accent: ColorValue(0xFFD9F99D),
  );

  static const paper = SlideTheme(
    name: 'Paper',
    gradient: [ColorValue(0xFFFAFAF9), ColorValue(0xFFE7E5E4)],
    accent: ColorValue(0xFFEA580C),
    dark: false,
  );

  static const graphite = SlideTheme(
    name: 'Graphite',
    gradient: [ColorValue(0xFF09090B), ColorValue(0xFF3F3F46)],
    accent: ColorValue(0xFFF4F4F5),
  );

  static const stage = SlideTheme(
    name: 'Stage',
    gradient: [ColorValue(0xFF000000), ColorValue(0xFF050509)],
    accent: ColorValue(0xFFFBBF24),
  );

  static const kThemes = {
    'Midnight': midnight,
    'Coral': coral,
    'Lagoon': lagoon,
    'Moss': moss,
    'Paper': paper,
    'Graphite': graphite,
    'Stage': stage,
  };
}
