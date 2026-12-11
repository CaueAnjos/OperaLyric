import 'package:operalyric/domain/entities/slide.dart';
import 'package:operalyric/domain/entities/slide_theme.dart';
import 'package:operalyric/domain/entities/slide_layout.dart';
import 'package:operalyric/services/parsers/expressions/body_exp.dart';
import 'package:operalyric/services/parsers/expressions/expression.dart';
import 'package:operalyric/services/parsers/expressions/meta_attr_line_exp.dart';
import 'package:operalyric/services/parsers/expressions/title_exp.dart';
import 'package:operalyric/services/parsers/tokenizer.dart';

/// Expression:
/// ```
/// <!-- layout: title; theme: Midnight -->
/// # Markdown decks
/// One file is one deck. Slides are split by a line with three dashes.
// ---
/// ```
final class SlideExp extends Expression<Slide> {
  @override
  Future<Evaluation<Slide>> evaluate(TokenStream tokens) async {
    if (tokens.cursor != 0) {
      return Evaluation.error(
          tokens, "slide should be at the start of the line");
    }

    await tokens.goToRelevantLine;

    final metaExp = MetaAttibuteLineExp();
    final evalMeta = await metaExp.evaluate(tokens);
    final attrs = evalMeta.result;

    await tokens.goToRelevantLine;

    final titleExp = TitleExp();
    final evalTitle = await titleExp.evaluate(tokens);
    if (evalTitle.failed) {
      return Evaluation.error(tokens, evalTitle.failureReason);
    }
    final title = evalTitle.result!;

    await tokens.goToRelevantLine;

    final bodyExp = BodyExp();
    final evalBody = await bodyExp.evaluate(tokens);
    if (evalBody.failed) {
      return Evaluation.error(tokens, evalBody.failureReason);
    }
    final body = evalBody.result!;

    final layout = SlideLayout.values.firstWhere(
      (e) => e.name == (attrs?["layout"]?.firstOrNull as String? ?? "title"),
      orElse: () => SlideLayout.title,
    );

    final theme = SlideTheme.fromName(attrs?["theme"]?.firstOrNull as String?);

    return Evaluation.success(
        Slide(title: title, body: body, layout: layout, theme: theme));
  }
}
