import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/services/parsers/markdown_parser.dart';

void main() {
  group('MarkDownParser', () {
    late Stream<String> stream;

    setUp(() {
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
      stream = Stream.value(text);
    });

    test('should return a Deck', () async {
      final eval = await MarkdownParser.parse(stream);

      expect(eval.failureMessage, equals(''));
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(eval.result!.slides, isNotNull);
      expect(eval.result!.slides.length, equals(2));
      expect(eval.result!.filePath, isNull);

      expect(
        eval.result!.slides,
        isA<List<Slide>>()
            .having(
              (s) => s[0].title,
              'slide[0].title',
              equals('Markdown decks'),
            )
            .having(
              (s) => s[0].body,
              'slide[0].body',
              equals(
                'One file is one deck. Slides are split by a line with three dashes.',
              ),
            )
            .having(
              (s) => s[0].layout,
              's[0].layout',
              equals(SlideLayout.title),
            )
            .having(
              (s) => s[0].theme,
              's[0].theme',
              equals(SlideTheme.midnight),
            )
            .having((s) => s[1].title, 's[1].title', equals('The format'))
            .having(
              (s) => s[1].body,
              's[1].body',
              equals('''
Start a slide with `# Title`
Bullets are plain `-` lines
A directive comment sets layout and theme'''),
            )
            .having(
              (s) => s[1].layout,
              's[1].layout',
              equals(SlideLayout.bullets),
            )
            .having((s) => s[1].theme, 's[1].theme', equals(SlideTheme.lagoon)),
      );
    });
  });
}
