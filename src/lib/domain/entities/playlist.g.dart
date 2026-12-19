// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Playlist _$PlaylistFromJson(Map<String, dynamic> json) => Playlist(
  name: json['name'] as String,
  list:
      (json['list'] as List<dynamic>?)
          ?.map((e) => Deck.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$PlaylistToJson(Playlist instance) => <String, dynamic>{
  'name': instance.name,
  'list': instance.list,
};
