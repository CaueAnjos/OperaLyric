import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("TokenStream", () {
    test("hasTokens should be false when not parsing", () {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));
      expect(tokens.hasTokens, false);
    });

    test("consume should consume tokens when parsing line by line", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));

      final strs = <String>[];
      while (await tokens.hasLines) {
        await tokens.nextLine;

        while (tokens.hasTokens) {
          strs.add(tokens.consume.toString());
        }
      }

      expect(strs, [
        '<!--',
        'layout',
        ':',
        'title',
        ';',
        'theme',
        ':',
        'Midnight',
        '-->',
        '#',
        'Markdown',
        'decks'
      ]);
    });

    test("peek should not consume tokens when parsing line by line", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      expect(tokens.peek, tokens.peek);
    });

    test("tokenize should continue from the last cursor", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));

      final strs = <String>[];
      while (await tokens.hasLines) {
        await tokens.nextLine;

        while (tokens.hasTokens) {
          if (tokens.lineNumber > 0) {
            // Title regex
            tokens.tokenize(RegExp(r"#+ |.+"));
          }

          strs.add(tokens.consume.toString());
        }
      }

      expect(strs, [
        '<!--',
        'layout',
        ':',
        'title',
        ';',
        'theme',
        ':',
        'Midnight',
        '-->',
        '# ',
        'Markdown decks'
      ]);
    });

    test("handouver should work", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
this is a body
<!-- layout: title; theme: Midnight -->
''';

      final tokens = TokenStream(Stream.value(text));
      final strs = <String>[];

      while (await tokens.hasLines) {
        await tokens.nextLine;

        if (tokens.lineNumber == 1) {
          while (tokens.lineNumber < 3) {
            tokens.tokenize(RegExp(r"#+ |.+"));

            while (tokens.hasTokens) {
              strs.add(tokens.consume.toString());
            }

            if (!await tokens.hasLines) break;

            await tokens.nextLine;
          }
        }

        while (tokens.hasTokens) {
          strs.add(tokens.consume.toString());
        }
      }

      expect(strs, [
        '<!--',
        'layout',
        ':',
        'title',
        ';',
        'theme',
        ':',
        'Midnight',
        '-->',
        '# ',
        'Markdown decks',
        'this is a body',
        '<!--',
        'layout',
        ':',
        'title',
        ';',
        'theme',
        ':',
        'Midnight',
        '-->'
      ]);
    });

    test("peekRelevanteLine should not consume lines", () async {
      final text = '''






this is a relevant line
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, "this is a relevant line");
      expect(tokens.lineNumber, 0);
    });

    test("peekRelevanteLine should return null when there is no relevant lines",
        () async {
      final text = '''






''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, null);
    });

    test("peekRelevanteLine should not consider the current line", () async {
      final text = "this is a relevant line";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, null);
    });

    test("goToRelevantLine should consume lines", () async {
      final text = '''






this is a relevant line
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.goToRelevantLine;

      expect(line, "this is a relevant line");
      expect(tokens.lineNumber, 6);
    });

    test("goToRelevantLine should not consider the current line", () async {
      final text = "this is a relevant line";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, null);
    });

    test("goToRelevantLine should return null when there is no relevant lines",
        () async {
      final text = '''






''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, null);
    });
  });
}
