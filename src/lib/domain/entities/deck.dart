import 'package:OperaLyric/domain/entities/entity.dart';
import 'package:OperaLyric/domain/entities/id.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:path/path.dart';

class Deck extends Entity {
  Deck(this.slides, {EntityId? id, this.filePath}) : id = id ?? EntityId();

  @override
  final EntityId id;

  List<Slide> slides;
  String? filePath;
  bool dirty = false;

  static String nameFromPath(String? path) =>
      basename(withoutExtension(path ?? "Utitled"));

  Deck copyWith({
    List<Slide>? slides,
    String? filePath,
  }) =>
      Deck(slides ?? this.slides.map((s) => s.copyWith()).toList(),
          filePath: filePath ?? this.filePath);

  Map<String, dynamic> toJson() => {
        "id": id.toString(),
        "filePath": filePath,
        "dirty": dirty,
        "slides": slides.map((s) => s.toJson()).toList(),
      };

  Deck.fromJson(Map<String, dynamic> json)
      : id = EntityId.fromString(json["id"] as String?),
        filePath = json["filePath"] as String?,
        dirty = json["dirty"] as bool? ?? false,
        slides = (json["slides"] as List? ?? const [])
            .map((s) => Slide.fromJson(s))
            .toList();

  static final Deck starterDeck = Deck([
    Slide(
      title: 'Your first deck',
      body: 'Write slides on the left, present them full screen',
      layout: SlideLayout.title,
      theme: SlideTheme.midnight,
    ),
    Slide(
      title: 'Three layouts',
      body:
          'Title slides for openers\nBullet slides, one line per point\nQuote slides for a single big idea',
      layout: SlideLayout.bullets,
      theme: SlideTheme.graphite,
    ),
    Slide(
      title: 'While presenting',
      body:
          'Arrow keys, space or a tap to move\nEsc closes the presentation\nControls fade out after a moment',
      layout: SlideLayout.bullets,
      theme: SlideTheme.stage,
    ),
    Slide(
      title: 'Anyone who ships it',
      body: 'Make it simple enough that the next change is obvious.',
      layout: SlideLayout.quote,
      theme: SlideTheme.midnight,
    ),
  ]);
}
