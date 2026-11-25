import 'package:OperaLyric/domain/entities/deck.dart';
import 'package:OperaLyric/domain/entities/slide.dart';
import 'package:OperaLyric/domain/entities/slide_layout.dart';
import 'package:OperaLyric/domain/entities/slide_theme.dart';
import 'package:OperaLyric/services/parsers/parser.dart';

final _textAccumulator = StringBuffer();

var _metaAttrs = <String, dynamic>{};
var _title = "";

final _startTitle =
    TokenDescription<Deck>(RegExp(r"^#+$"), (ParserContext<Deck> context) {
  context.contextStack.add("title");
  _textAccumulator.clear();
  _title = "";
});

final _endTitle =
    TokenDescription<Deck>(RegExp(r"^\n$"), (ParserContext<Deck> context) {
  context.contextStack.removeLast();
  _textAccumulator.clear();
  _title = _textAccumulator.toString().trim();
});

final _regularTitle =
    TokenDescription<Deck>(RegExp(r".+"), (ParserContext<Deck> context) {
  _textAccumulator
    ..write(" ")
    ..write(context.currentToken);
});

final _startMetaAttrLine =
    TokenDescription<Deck>(RegExp(r"^<!--$"), (ParserContext<Deck> context) {
  context.contextStack.add("metaAttrLine");
  _metaAttrs.clear();
});

final _endMetaAttrLine =
    TokenDescription<Deck>(RegExp(r"^-->$"), (ParserContext<Deck> context) {
  context.contextStack.removeLast();
});

var _key = "";
final TokenDescription<Deck> _keyMetaAttrLine =
    TokenDescription<Deck>(RegExp(r"^\w+:$"), (ParserContext<Deck> context) {
  context.contextStack.add("keyMetaAttrLine");

  _key = _keyMetaAttrLine.regex.firstMatch(context.currentToken)!.group(0)!;
});

final TokenDescription<Deck> _valueMetaAttrLine =
    TokenDescription<Deck>(RegExp(r"^\w+;$"), (ParserContext<Deck> context) {
  context.contextStack.removeLast();

  final value =
      _valueMetaAttrLine.regex.firstMatch(context.currentToken)!.group(0)!;
  final key = _key.toLowerCase();

  if (_key.isEmpty || value.isEmpty) {
    throw FormatException(
        "The key-value pair in the meta attribute line is faulty.");
  }

  switch (key) {
    case "layout":
      _metaAttrs[key] =
          SlideLayout.values.asNameMap()[value] ?? SlideLayout.title;
      break;
    case "theme":
      _metaAttrs[key] = SlideTheme.fromName(value);
      break;
    default:
  }

  _key = "";
});

final _regularBody =
    TokenDescription<Deck>(RegExp(r"^.+$"), (ParserContext<Deck> context) {
  _textAccumulator
    ..write(" ")
    ..write(context.currentToken);
});

final _buildSlide =
    TokenDescription<Deck>(RegExp(r"^-{3}$|^$"), (ParserContext<Deck> context) {
  final body = _textAccumulator.toString().trim();
  final slide = Slide(
    title: _title,
    body: body,
    layout: _metaAttrs["layout"] ?? SlideLayout.title,
    theme: _metaAttrs["theme"] ?? SlideTheme.stage,
  );

  context.result.slides.add(slide);
});

class MarkdownParser extends Parser<Deck> {
  MarkdownParser()
      : super({
          "default": [
            _startTitle,
            _startMetaAttrLine,
            _regularBody,
            _buildSlide
          ],
          "title": [_endTitle, _regularTitle],
          "metaAttrLine": [_endMetaAttrLine, _keyMetaAttrLine],
          "keyMetaAttrLine": [_valueMetaAttrLine]
        });

  @override
  Deck buildParseResult() {
    return Deck([]);
  }
}
