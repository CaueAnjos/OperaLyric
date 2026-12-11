import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/services/parsers/expressions/raw_value_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

void main() {
  group('RawValueExp', () {
    late RawValueExp exp;

    setUp(() {
      exp = RawValueExp();
    });

    test('should evalute to a int', () async {
      final text = '10';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final value = await exp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is int, isTrue);
      expect(value.result, 10);
    });

    test('should evalute to a double', () async {
      final text = '10.5';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final value = await exp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is double, isTrue);
      expect(value.result, 10.5);
    });

    test('should evalute to a string when text', () async {
      final text = 'ten';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final value = await exp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, 'ten');
    });

    test("should evalute to a string when 'text'", () async {
      final text = "'ten'";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final value = await exp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, 'ten');
    });

    test('should evalute to a string when "text"', () async {
      final text = '"ten"';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, 'ten');
    });

    test("should evalute to a string when ''", () async {
      final text = "''";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, '');
    });

    test('should evalute to a string when ""', () async {
      final text = '""';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, '');
    });

    test("should evalute to a string when '10'", () async {
      final text = "'10'";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final value = await exp.evaluate(tokens);

      expect(value.failureMessage, isEmpty);
      expect(value.successful, isTrue);
      expect(value.failed, isFalse);
      expect(value.result, isNotNull);
      expect(value.result is String, isTrue);
      expect(value.result, '10');
    });
  });
}
