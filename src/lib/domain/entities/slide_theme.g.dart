// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide_theme.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ColorValue _$ColorValueFromJson(Map<String, dynamic> json) =>
    ColorValue((json['value'] as num).toInt());

Map<String, dynamic> _$ColorValueToJson(ColorValue instance) =>
    <String, dynamic>{'value': instance.value};

SlideTheme _$SlideThemeFromJson(Map<String, dynamic> json) => SlideTheme(
  name: json['name'] as String,
  gradient: (json['gradient'] as List<dynamic>)
      .map((e) => ColorValue.fromJson(e as Map<String, dynamic>))
      .toList(),
  accent: ColorValue.fromJson(json['accent'] as Map<String, dynamic>),
  dark: json['dark'] as bool? ?? true,
);

Map<String, dynamic> _$SlideThemeToJson(SlideTheme instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gradient': instance.gradient,
      'accent': instance.accent,
      'dark': instance.dark,
    };
