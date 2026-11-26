import 'dart:convert';

import 'package:OperaLyric/services/parsers/expressions/title_exp.dart';
import 'package:async/async.dart';
import 'package:test/test.dart';

void main() {
  group("TitleExp", () {
    test("should evaluate a title", () async {
      final encodedTitle = "# this is a title!";

      final tokens = StreamQueue(
          Stream.value(encodedTitle).transform(const TitleTokenizer()));

      final titleExp = TitleExp();
      final title = await titleExp.evaluate(tokens);

      expect(title, "this is a title!");
    });

    test("should not evaluate non title", () async {
      final encodedTitle = "this is something else!";

      final tokens = StreamQueue(
          Stream.value(encodedTitle).transform(const TitleTokenizer()));

      final titleExp = TitleExp();
      final title = await titleExp.evaluate(tokens);

      expect(title, null);
    });

    test("heljakl", () async {
      final encoded = '''
# Markdown decks!

One file is one deck. Slides are split by a line with three dashes.

---

<!-- layout: bullets; theme: Lagoon -->
# The format

- Start a slide with `# Title`
- Bullets are plain `- ` lines
- A directive comment sets layout and theme

---

> Plain Markdown works too, no directive needed.

— Anyone who ships it
''';

      final stream = Stream.value(encoded).transform(const LineSplitter());
      expect(await stream.toList(), "");
    });
  });
}
