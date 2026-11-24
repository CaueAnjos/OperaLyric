import 'dart:convert';

final _tokenSeparetor = RegExp(r"\s+");

/// Receives [Stream<List<int>>] with the text and returns [Stream<String>] with each token
Stream<String> tokenizeFromStream(Stream<List<int>> textStream) async* {
  final strStream = textStream.transform(utf8.decoder);

  await for (final token in tokenizeFromStringStream(strStream)) {
    yield token;
  }
}

/// Receives [Stream<String>] with the text and returns [Stream<String>] with each token
Stream<String> tokenizeFromStringStream(Stream<String> textStream) async* {
  final lines = textStream.transform(const LineSplitter());

  await for (final line in lines) {
    for (final token in line.split(_tokenSeparetor)) {
      if (token.isNotEmpty) yield token;
    }

    yield "\n";
  }

  yield "";
}
