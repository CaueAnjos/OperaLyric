import 'package:OperaLyric/services/parsers/expressions/key_value_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("KeyValueExp", () {
    test("should evaluate to a KeyValue", () async {
      final text = "layout: Stage";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, r'$1', 'layout')
              .having((r) => r.$2, r'$2', ['Stage']));
    });

    test("should evaluate to a KeyValue", () async {
      final text = "layout: Stage, Midnight, 'Good Dreams', 10";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(
          eval.result,
          isA<KeyValue>().having((r) => r.$1, r'$1', 'layout').having(
              (r) => r.$2, r'$2', ["Stage", "Midnight", "Good Dreams", 10]));
    });

    test("should evaluate to a KeyValue", () async {
      final text = '"layout of big boy": 100.6';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, r'$1', 'layout of big boy')
              .having((r) => r.$2, r'$2', [100.6]));
    });

    test("should evaluate to a KeyValue", () async {
      final text = '"layout": 100.6';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, r'$1', 'layout')
              .having((r) => r.$2, r'$2', [100.6]));
    });

    test("should evaluate to a KeyValue", () async {
      final text = "'layout': 100.6";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, r'$1', 'layout')
              .having((r) => r.$2, r'$2', [100.6]));
    });

    test("should evaluate to a KeyValue", () async {
      final text = "'layout hello': ''";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final keyValueExp = KeyValueExp();
      final eval = await keyValueExp.evaluate(tokens);

      expect(eval.failureReason, "");
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, r'$1', 'layout hello')
              .having((r) => r.$2, r'$2', ['']));
    });
  });
}
