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

    test("peekLine should get the next line without consuming it", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));
      expect(await tokens.peekLine, await tokens.peekLine);
    });

    test("peekLine should return null when there is no next line", () async {
      final text = '''
''';

      final tokens = TokenStream(Stream.value(text));
      expect(await tokens.peekLine, null);
    });

    test("nextLine should get the next line and consuming it", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens = TokenStream(Stream.value(text));
      expect(await tokens.nextLine, "<!-- layout: title; theme: Midnight -->");
      expect(await tokens.nextLine, "# Markdown decks");
    });

    test("nextLine should return null when there is no next line", () async {
      final text = '''
''';

      final tokens = TokenStream(Stream.value(text));
      expect(await tokens.peekLine, null);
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

    test("nextRelevantLine should not consume lines", () async {
      final text = '''





this is a relevant line
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.nextRelevantLine;

      expect(line.$1, "this is a relevant line");
      expect(line.$2, 5);
      expect(tokens.lineNumber, 0);
    });

    test("nextRelevantLine should not consider the current line", () async {
      final text = '''
this is not a relevant line


this is a relevant line
''';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.nextRelevantLine;

      expect(line.$1, "this is a relevant line");
      expect(line.$2, 3);
      expect(tokens.lineNumber, 0);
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

    test("peekRelevanteLine should consider the current line", () async {
      final text = "this is a relevant line";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, "this is a relevant line");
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
      expect(tokens.cursor, 0);
      expect(tokens.hasTokens, true);
    });

    test("goToRelevantLine should consider the current line", () async {
      final text = "this is a relevant line";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final line = await tokens.peekRelevantLine;

      expect(line, "this is a relevant line");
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
