import 'package:freezed_annotation/freezed_annotation.dart';

part 'slide_layout.freezed.dart';
part 'slide_layout.g.dart';

@freezed
@JsonSerializable()
final class const SlideLayout({required final String name}) with _$SlideLayout {
  factory SlideLayout.fromJson(Map<String, dynamic> json) =>
      _$SlideLayoutFromJson(json);

  Map<String, dynamic> toJson() => _$SlideLayoutToJson(this);

  factory SlideLayout.fromName(String? name) => layouts[name] ?? title;

  static const title = SlideLayout(name: 'title');
  static const bullets = SlideLayout(name: 'bullets');
  static const quote = SlideLayout(name: 'quote');
  static const lyrics = SlideLayout(name: 'lyrics');

  static const layouts = {
    'title': title,
    'bullets': bullets,
    'quote': quote,
    'lyrics': lyrics,
  };
}
