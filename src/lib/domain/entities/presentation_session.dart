import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'presentation_session.freezed.dart';
part 'presentation_session.g.dart';

@freezed
@JsonSerializable()
final class const PresentationSession({
  required final Deck presenting,
  final int currentIndex = 0,
  final bool hidden = false,
}) with _$PresentationSession {
  this : assert(currentIndex >= 0);

  Slide get current => currentIndex < presenting.slides.length
      ? presenting.slides[currentIndex]
      : presenting.slides.last;

  factory PresentationSession.fromJson(Map<String, dynamic> json) =>
      _$PresentationSessionFromJson(json);

  Map<String, dynamic> toJson() => _$PresentationSessionToJson(this);
}
