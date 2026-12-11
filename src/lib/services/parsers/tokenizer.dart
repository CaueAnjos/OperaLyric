import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:async/async.dart';

/// It is essentially just a string view
final class Token {
  Token(this.line, this.start, this.end);

  final String line;
  final int start;
  final int end;

  int get length => end - start;

  @override
  String toString() {
    return line.substring(start, end);
  }
}

final class TokenStream {
  TokenStream(Stream<String> stream)
      : _lines = StreamQueue(stream.transform(const LineSplitter()));

  final StreamQueue<String> _lines;

  String _currentLine = '';
  String get currentLine => _currentLine;

  final _tokens = Queue<Token>();

  /// First line is 0
  int lineNumber = -1;
  int cursor = 0;

  Future<bool> get hasLines => _lines.hasNext;

  Future<String?> get peekLine async {
    if (!await hasLines) return null;
    return await _lines.peek;
  }

  Future<String?> get nextLine async {
    if (!await hasLines) return null;

    lineNumber++;
    cursor = 0;
    _currentLine = await _lines.next;

    // Full line tokenized by default after changing lines
    tokenize();

    return _currentLine;
  }

  /// Returns the next relevant line, if any, and the number of lines skipped.
  Future<(String?, int)> get nextRelevantLine async {
    var count = 0;
    var line = '';

    while (line.isEmpty) {
      final lines = await _lines.lookAhead(++count);
      if (lines.isEmpty || lines.length < count) return (null, 0);
      line = lines.last;
    }

    return (line, count);
  }

  /// Consume lines until it finds a line that has tokens
  Future<String?> get goToRelevantLine async {
    if (_currentLine.isNotEmpty && cursor < _currentLine.length) {
      return _currentLine;
    }

    final jump = await nextRelevantLine;

    _lines.skip(jump.$2);
    cursor = 0;
    lineNumber += jump.$2;
    _currentLine = jump.$1 ?? '';
    tokenize();

    return jump.$1;
  }

  /// Same as `goToRelevantLine`, but does not consume lines
  Future<String?> get peekRelevantLine async {
    if (_currentLine.isNotEmpty && cursor < _currentLine.length) {
      return _currentLine;
    }

    final jump = await nextRelevantLine;
    return jump.$1;
  }

  static final defaultTokenDelimiter = RegExp(r'\w+|\S+');

  /// Used to change how the line is tokenized
  /// It re-tokenize the non consumed section of the line
  void tokenize([RegExp? tokenDelimiter]) {
    final delimiter = tokenDelimiter ?? defaultTokenDelimiter;
    _tokens.clear();

    for (final match in delimiter.allMatches(_currentLine, cursor)) {
      final token = Token(_currentLine, match.start, match.end);
      _tokens.add(token);
    }
  }

  bool get hasTokens => _tokens.isNotEmpty;

  Token? get peek {
    if (_tokens.isEmpty) return null;

    final token = _tokens.first;
    return token;
  }

  Token? get consume {
    if (_tokens.isEmpty) return null;

    final token = _tokens.removeFirst();
    cursor = token.end;
    return token;
  }
}
