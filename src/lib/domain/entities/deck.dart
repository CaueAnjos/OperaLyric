import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';

class Deck {
  Deck(this.slides, {this.filePath});

  List<Slide> slides;
  String? filePath;
  bool dirty = false;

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
