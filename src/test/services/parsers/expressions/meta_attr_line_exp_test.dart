import 'package:OperaLyric/services/parsers/expressions/meta_attr_line_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:async/async.dart';
import 'package:test/test.dart';

void main() {
  group("MetaAttibuteLineExp", () {
    test("should evaluate a attrs map", () async {
      final encodedMetaAttrLine =
          "<!-- layout: title; theme: Midnight; radomAttr: 32 -->";

      final tokens = StreamQueue(
          Stream.value(encodedMetaAttrLine).transform(const Tokenizer()));

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs, {
        "layout": ["title"],
        "theme": ["Midnight"],
        "radomAttr": ["32"]
      });
    });

    test("should not evaluate non title", () async {
      final encodedMetaAttrLine = "this is something else!";

      final tokens = StreamQueue(
          Stream.value(encodedMetaAttrLine).transform(const Tokenizer()));

      final exp = MetaAttibuteLineExp();
      final attrs = await exp.evaluate(tokens);

      expect(attrs, null);
    });
  });
}
