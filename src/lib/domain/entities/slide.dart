import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'slide.freezed.dart';
part 'slide.g.dart';

@freezed
@JsonSerializable()
final class const Slide({
  required final String id,
  required final String title,
  required final String body,
  required final String layout,
  required final SlideTheme theme,
}) with _$Slide {
  factory Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);

  Map<String, dynamic> toJson() => _$SlideToJson(this);
}
