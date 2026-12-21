// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editor_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditorSession _$EditorSessionFromJson(Map<String, dynamic> json) =>
    EditorSession(
      editing: Deck.fromJson(json['editing'] as Map<String, dynamic>),
      reference: json['reference'] == null
          ? null
          : Deck.fromJson(json['reference'] as Map<String, dynamic>),
      selectedIndex: (json['selectedIndex'] as num?)?.toInt() ?? 0,
      autoSave: json['autoSave'] as bool? ?? true,
    );

Map<String, dynamic> _$EditorSessionToJson(EditorSession instance) =>
    <String, dynamic>{
      'editing': instance.editing,
      'reference': instance.reference,
      'selectedIndex': instance.selectedIndex,
      'autoSave': instance.autoSave,
    };
