import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';

abstract class DeckToMarkdown {
  static Stream<String> encode(Deck deck) async* {
    for (int i = 0; i < (deck.slides?.length ?? 0); i++) {
      if (i > 0) yield "\n\n---\n\n";

      var encodedSlide = _encodeSlide(deck.slides![i]).toString();
      yield encodedSlide;
    }
  }

  static StringBuffer _encodeSlideHeading(Slide slide) {
    return (StringBuffer()
      ..write("<!-- ")
      ..write("layout: ")
      ..write(slide.layout.name.trim().toLowerCase())
      ..write("; ")
      ..write("theme: ")
      ..write(slide.theme.name.trim())
      ..writeln(" -->"));
  }

  static StringBuffer _encodeSlide(Slide slide) {
    var out = _encodeSlideHeading(slide);

    if (slide.title.isNotEmpty) {
      out
        ..write("# ")
        ..writeln(slide.title.trim());
    }

    out
      ..writeln("")
      ..write(slide.body);

    return out;
  }
}
