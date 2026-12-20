// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editor_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditorSession _$EditorSessionFromJson(Map<String, dynamic> json) =>
    EditorSession(
      editing: Deck.fromJson(json['editing'] as Map<String, dynamic>),
      selectedIndex: (json['selectedIndex'] as num?)?.toInt() ?? 0,
      isDirty: json['isDirty'] as bool? ?? false,
    );

Map<String, dynamic> _$EditorSessionToJson(EditorSession instance) =>
    <String, dynamic>{
      'editing': instance.editing,
      'selectedIndex': instance.selectedIndex,
      'isDirty': instance.isDirty,
    };
