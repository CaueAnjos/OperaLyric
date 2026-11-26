import 'dart:async';

class Tokenizer extends StreamTransformerBase<String, String> {
  const Tokenizer();

  static final _tokenDelimiter = RegExp(r"\w+|\S+");

  @override
  Stream<String> bind(Stream<String> stream) async* {
    await for (final chunck in stream) {
      for (final match in _tokenDelimiter.allMatches(chunck)) {
        final token = match.group(0);
        if (token == null) continue;

        yield token;
      }
    }
  }
}
