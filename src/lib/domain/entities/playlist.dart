import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'playlist.freezed.dart';
part 'playlist.g.dart';

@freezed
@JsonSerializable()
final class const Playlist({
  required final String name,
  final List<Deck> list = const [],
}) with _$Playlist {
  factory Playlist.fromJson(Map<String, dynamic> json) =>
      _$PlaylistFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistToJson(this);
}
