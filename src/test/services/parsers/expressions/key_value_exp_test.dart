import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/key_value_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('KeyValueExp', () {
    late KeyValueExp exp;

    setUp(() {
      exp = KeyValueExp();
    });

    test('should evaluate to a KeyValue with one value', () async {
      final text = 'layout: Stage';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, 'key', 'layout')
              .having((r) => r.$2, 'value', ['Stage']));
    });

    test('should evaluate to a KeyValue with a list', () async {
      final text = "layout: Stage, Midnight, 'Good Dreams', 10";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>().having((r) => r.$1, 'key', 'layout').having(
              (r) => r.$2, 'value', ['Stage', 'Midnight', 'Good Dreams', 10]));
    });

    test('should evaluate to a KeyValue with a "key"', () async {
      final text = '"layout of big boy": 100.6';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, 'key', 'layout of big boy')
              .having((r) => r.$2, 'value', [100.6]));
    });

    test("should evaluate to a KeyValue with a 'key'", () async {
      final text = "'layout of big boy': 100.6";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, 'key', 'layout of big boy')
              .having((r) => r.$2, 'value', [100.6]));
    });

    test('should evaluate to a KeyValue with empty string and "key"', () async {
      final text = '"layout hello": ""';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, 'key', 'layout hello')
              .having((r) => r.$2, 'value', ['']));
    });

    test("should evaluate to a KeyValue with empty string and 'key'", () async {
      final text = "'layout hello': ''";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final eval = await exp.evaluate(tokens);

      expect(eval.failureMessage, isEmpty);
      expect(eval.successful, isTrue);
      expect(eval.failed, isFalse);
      expect(eval.result, isNotNull);
      expect(
          eval.result,
          isA<KeyValue>()
              .having((r) => r.$1, 'key', 'layout hello')
              .having((r) => r.$2, 'value', ['']));
    });
  });
}
