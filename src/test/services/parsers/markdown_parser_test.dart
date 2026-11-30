import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/parsers/markdown_parser.dart';
import 'package:test/test.dart';

void main() {
  group("MarkDownParser", () {
    test("should return a Deck", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks

One file is one deck. Slides are split by a line with three dashes.

---

<!-- layout: bullets; theme: Lagoon -->
# The format

Start a slide with `# Title`
Bullets are plain `-` lines
A directive comment sets layout and theme
''';
      final eval = await MarkdownParser.parse(Stream.value(text));

      expect(eval.failureMessage, "");
      expect(eval.successful, true);
      expect(eval.failed, false);
      expect(eval.result!.slides.length, 2);
      expect(eval.result!.filePath, null);
      expect(eval.result!.dirty, false);

      expect(eval.result!.slides[0].title, "Markdown decks");
      expect(eval.result!.slides[0].body,
          "One file is one deck. Slides are split by a line with three dashes.");
      expect(eval.result!.slides[0].layout, SlideLayout.title);
      expect(eval.result!.slides[0].theme, SlideTheme.midnight);

      expect(eval.result!.slides[1].title, "The format");
      expect(eval.result!.slides[1].body, '''
Start a slide with `# Title`
Bullets are plain `-` lines
A directive comment sets layout and theme''');
      expect(eval.result!.slides[1].layout, SlideLayout.bullets);
      expect(eval.result!.slides[1].theme, SlideTheme.lagoon);
    });
  });
}
