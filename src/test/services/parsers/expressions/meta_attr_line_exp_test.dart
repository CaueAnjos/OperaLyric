import 'package:OperaLyric/services/parsers/expressions/meta_attr_line_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("MetaAttibuteLineExp", () {
    test("should evaluate a attrs map", () async {
      final encodedMetaAttrLine =
          "<!-- layout: title; theme: Midnight; radomAttr: 32 -->";

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs.failed, false);
      expect(attrs.successful, true);
      expect(attrs.result, {
        "layout": ["title"],
        "theme": ["Midnight"],
        "radomAttr": [32]
      });
    });

    test("should evaluate a attrs map", () async {
      final encodedMetaAttrLine =
          "<!-- 'this is a hard test': 0, 1, 2,3,   4; theme: Midnight; radomAttr: 32 -->";

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs.failed, false);
      expect(attrs.successful, true);
      expect(attrs.result, {
        "this is a hard test": [0, 1, 2, 3, 4],
        "theme": ["Midnight"],
        "radomAttr": [32]
      });
    });

    test("should not evaluate non title", () async {
      final encodedMetaAttrLine = "this is something else!";

      final tokens = TokenStream(Stream.value(encodedMetaAttrLine));
      await tokens.nextLine;

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs.failed, true);
      expect(attrs.successful, false);
    });
  });
}
