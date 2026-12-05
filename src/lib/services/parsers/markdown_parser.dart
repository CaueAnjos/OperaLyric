import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/services/parsers/expressions/expression.dart';
import 'package:OperaLyric/services/parsers/expressions/slide_exp.dart';
import 'package:OperaLyric/services/parsers/tokenizer.dart';
import 'package:OperaLyric/domain/entities/deck.dart';

abstract class MarkdownParser {
  static Future<Evaluation<Deck>> parse(Stream<String> text) async {
    final tokens = TokenStream(text);
    await tokens.nextLine;

    final slides = <Slide>[];

    while (true) {
      final slideExp = SlideExp();
      final eval = await slideExp.evaluate(tokens);
      if (eval.failed) {
        return Evaluation.error(tokens, eval.failureReason);
      }

      slides.add(eval.result!);

      if ((await tokens.nextRelevantLine).$1 == null) break;
      await tokens.goToRelevantLine;
    }

    return Evaluation.success(Deck(slides: slides));
  }
}
