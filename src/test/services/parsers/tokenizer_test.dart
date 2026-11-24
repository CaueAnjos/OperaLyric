import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("tokenizer", () {
    test("tokenizeFromStringStream", () async {
      final text = '''
<!-- layout: title; theme: Midnight -->
# Markdown decks
''';

      final tokens =
          await tokenizeFromStringStream(Stream.value(text)).toList();

      expect(tokens, const [
        '<!--',
        'layout:',
        'title;',
        'theme:',
        'Midnight',
        '-->',
        '\n',
        '#',
        'Markdown',
        'decks',
        '\n',
        ''
      ]);
    });
  });
}
