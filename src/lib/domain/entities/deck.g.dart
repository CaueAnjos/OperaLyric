// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Deck _$DeckFromJson(Map<String, dynamic> json) => Deck(
  id: json['id'] as String,
  filePath: json['filePath'] as String?,
  slides: (json['slides'] as List<dynamic>)
      .map((e) => Slide.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DeckToJson(Deck instance) => <String, dynamic>{
  'id': instance.id,
  'filePath': instance.filePath,
  'slides': instance.slides,
};
