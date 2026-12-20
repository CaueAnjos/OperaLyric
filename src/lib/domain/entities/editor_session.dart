import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'editor_session.freezed.dart';
part 'editor_session.g.dart';

@freezed
@JsonSerializable()
final class EditorSession({
  required final Deck editing,
  final int selectedIndex = 0,
  final bool isDirty = false,
}) with _$EditorSession {
  this : assert(selectedIndex >= 0);

  Slide get selected => selectedIndex < editing.slides.length
      ? editing.slides[selectedIndex]
      : editing.slides.first;

  factory EditorSession.fromJson(Map<String, dynamic> json) =>
      _$EditorSessionFromJson(json);

  Map<String, dynamic> toJson() => _$EditorSessionToJson(this);
}
