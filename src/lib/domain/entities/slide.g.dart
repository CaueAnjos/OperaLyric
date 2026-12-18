// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Slide _$SlideFromJson(Map<String, dynamic> json) => Slide(
  id: json['id'] as String,
  title: json['title'] as String? ?? 'Untitled',
  body: json['body'] as String? ?? 'Try writing something!',
  layout: json['layout'] as String? ?? SlideLayout.title,
  theme: json['theme'] == null
      ? SlideTheme.midnight
      : SlideTheme.fromJson(json['theme'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SlideToJson(Slide instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'layout': instance.layout,
  'theme': instance.theme,
};
