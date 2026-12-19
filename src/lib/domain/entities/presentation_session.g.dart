// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presentation_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PresentationSession _$PresentationSessionFromJson(Map<String, dynamic> json) =>
    PresentationSession(
      presenting: Deck.fromJson(json['presenting'] as Map<String, dynamic>),
      currentIndex: (json['currentIndex'] as num?)?.toInt() ?? 0,
      hidden: json['hidden'] as bool? ?? false,
    );

Map<String, dynamic> _$PresentationSessionToJson(
  PresentationSession instance,
) => <String, dynamic>{
  'presenting': instance.presenting,
  'currentIndex': instance.currentIndex,
  'hidden': instance.hidden,
};
