import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("tokenizer", () {
    test("tokenizeFromStringStream", () async {
      final text = "<!-- layout: title; theme: Midnight -->";

      final tokens =
          await Stream.value(text).transform(const Tokenizer()).toList();

      expect(tokens, const [
        "<!--",
        "layout",
        ":",
        "title",
        ";",
        "theme",
        ":",
        "Midnight",
        "-->",
      ]);
    });
  });
}
