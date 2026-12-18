import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:path/path.dart';

part 'deck.freezed.dart';
part 'deck.g.dart';

@freezed
@JsonSerializable()
final class const Deck({
  required final String id,
  final String? filePath,
  final List<Slide> slides = const [
    Slide(
      id: '799c4b86-eb63-4e7c-b246-3ba5d08aeb36',
      title: 'Utitled',
      layout: SlideLayout.title,
    ),
  ],
}) with _$Deck {
  String get name => nameFromPath(filePath);

  static String nameFromPath(String? path) =>
      basename(withoutExtension(path ?? 'Utitled'));

  factory Deck.fromJson(Map<String, dynamic> json) => _$DeckFromJson(json);

  Map<String, dynamic> toJson() => _$DeckToJson(this);

  static const Deck starterDeck = Deck(
    id: '9a8fb957-f457-4c09-9294-51d4ef18f50b',
    filePath: null,
    slides: [
      Slide(
        id: 'f913b3b7-1cdd-46d2-844d-50647e5f7ffc',
        title: 'Your first deck',
        body: 'Write slides on the left, present them full screen',
        layout: SlideLayout.title,
        theme: SlideTheme.midnight,
      ),
      Slide(
        id: '1913fbf2-7568-4636-8b13-4db426e7b14d',
        title: 'Three layouts',
        body: 'Title slides for openers\nBullet slides, one line per point\nQuote slides for a single big idea',
        layout: SlideLayout.bullets,
        theme: SlideTheme.graphite,
      ),
      Slide(
        id: '539bde1b-8bf8-4b28-8372-d0d84cacc0cb',
        title: 'While presenting',
        body: 'Arrow keys, space or a tap to move\nEsc closes the presentation\nControls fade out after a moment',
        layout: SlideLayout.bullets,
        theme: SlideTheme.stage,
      ),
      Slide(
        id: 'f4f30dda-b74c-4e49-8022-4dc0600f2a41',
        title: 'Anyone who ships it',
        body: 'Make it simple enough that the next change is obvious.',
        layout: SlideLayout.quote,
        theme: SlideTheme.midnight,
      ),
    ],
  );
}
