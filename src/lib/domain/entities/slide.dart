import 'package:OperaLyric/domain/entities/entity.dart';
import 'package:OperaLyric/domain/entities/id.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';

class Slide extends Entity {
  Slide({
    EntityId? id,
    this.title = '',
    this.body = '',
    this.layout = SlideLayout.title,
    this.theme = SlideTheme.stage,
  }) : id = id ?? EntityId();

  @override
  final EntityId id;

  final SlideLayout layout;
  final SlideTheme theme;

  final String title;
  final String body;

  Slide copyWith({
    required EntityId id,
    String? title,
    String? body,
    String? label,
    SlideLayout? layout,
    SlideTheme? theme,
  }) =>
      Slide(
        id: id,
        title: title ?? this.title,
        body: body ?? this.body,
        layout: layout ?? this.layout,
        theme: theme ?? this.theme,
      );

  Map<String, dynamic> toJson() => {
        'id': id.toString(),
        'title': title,
        'body': body,
        'layout': layout.name,
        'theme': theme.toString(),
      };

  factory Slide.fromJson(Map<String, dynamic> json) => Slide(
        id: EntityId.fromString(json['id'] as String?),
        title: json['title'] as String? ?? '',
        body: json['body'] as String? ?? '',
        layout:
            SlideLayout.values.asNameMap()[json['layout']] ?? SlideLayout.title,
        theme: SlideTheme.fromName(json['theme'] as String?),
      );
}
