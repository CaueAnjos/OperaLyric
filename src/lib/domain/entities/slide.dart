import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';

part 'slide.freezed.dart';
part 'slide.g.dart';

@freezed
@JsonSerializable()
final class const Slide({
  required final String id,
  final String title = 'Untitled',
  final String body = 'Try writing something!',
  final SlideLayout layout = SlideLayout.title,
  final SlideTheme theme = SlideTheme.midnight,
}) with _$Slide {
  factory Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);

  Map<String, dynamic> toJson() => _$SlideToJson(this);
}
