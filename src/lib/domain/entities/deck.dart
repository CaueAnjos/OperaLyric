import 'package:path/path.dart';
import 'entities.dart';

final class Deck extends Entity {
  Deck({
    EntityId? id,
    this.filePath,
    this.slides,
    this.dirty = false,
  }) : id = id ?? EntityId();

  @override
  final EntityId id;

  List<Slide>? slides;
  String? filePath;
  bool dirty;

  bool get loaded => slides != null;
  String get name => nameFromPath(filePath);

  static String nameFromPath(String? path) =>
      basename(withoutExtension(path ?? 'Utitled'));

  Deck copyWith({
    EntityId? id,
    List<Slide>? slides,
    String? filePath,
  }) =>
      Deck(
        id: id ?? this.id,
        slides: slides ?? this.slides?.map((s) => s.copyWith()).toList(),
        filePath: filePath ?? this.filePath,
      );

  Map<String, dynamic> toJson() => {
        'id': id.toString(),
        'filePath': filePath,
        'dirty': dirty,
        'slides': slides?.map((s) => s.toJson()).toList(),
      };

  Deck.fromJson(Map<String, dynamic> json)
      : id = EntityId.fromString(json['id'] as String?),
        filePath = json['filePath'] as String?,
        dirty = json['dirty'] as bool? ?? false,
        slides = (json['slides'] as List? ?? const [])
            .map((s) => Slide.fromJson(s))
            .toList();

  static final Deck starterDeck = Deck(slides: [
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
