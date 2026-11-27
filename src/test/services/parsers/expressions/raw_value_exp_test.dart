import 'package:OperaLyric/services/parsers/expressions/raw_value_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group("RawValueExp", () {
    test("show evalute to a int", () async {
      final text = "10";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is int, true);
      expect(value.result, 10);
    });

    test("show evalute to a double", () async {
      final text = "10.5";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is double, true);
      expect(value.result, 10.5);
    });

    test("show evalute to a string", () async {
      final text = "ten";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is String, true);
      expect(value.result, "ten");
    });

    test("show evalute to a string", () async {
      final text = "'ten'";

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is String, true);
      expect(value.result, "ten");
    });

    test("show evalute to a string", () async {
      final text = '"ten"';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is String, true);
      expect(value.result, "ten");
    });

    test("show evalute to a string", () async {
      final text = '""';

      final tokens = TokenStream(Stream.value(text));
      await tokens.nextLine;

      final rawExp = RawValueExp();
      final value = await rawExp.evaluate(tokens);

      expect(value.successful, true);
      expect(value.failed, false);
      expect(value.result is String, true);
      expect(value.result, "");
    });
  });
}
