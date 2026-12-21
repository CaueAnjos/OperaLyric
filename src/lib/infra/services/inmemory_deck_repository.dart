import 'dart:convert';
import 'dart:io';

import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:operalyric/services/encoders/deck_to_markdown.dart';
import 'package:operalyric/services/parsers/markdown_parser.dart';
import 'package:path/path.dart';
import 'package:uuid/v4.dart';

final class InMemoryDeckRepository({required final Logger logger})
    implements IDeckRepository {
  @override
  Future<Deck?> loadFromPath(Uri path, {String? useThisId}) async {
    final text = File(path.toFilePath()).openRead().transform(utf8.decoder);

    // WARNING: parsing lib is no secure
    final eval = await MarkdownParser.parse(text);
    if (eval.failed) {
      logger.w(
        '[InMemoryDeckRepository]'
        'Parsing of ${path.toFilePath()} failed'
        'Reason: ${eval.failureMessage}',
      );
      return null;
    }

    return eval.result!.copyWith(
      id: useThisId ?? UuidV4().generate(),
      filePath: path.toFilePath(),
    );
  }

  @override
  Future<Uri?> save(Deck toSave) async {
    String? path = toSave.filePath;
    if (path == null) {
      logger.w('[InMemoryDeckRepository]: ${toSave.name} filePath was null');
      return null;
    }

    path = normalize('${withoutExtension(path)}.md');
    logger.i('[InMemoryDeckRepository]: normalized path: $path');
    if (extension(path) != '.md') {
      logger.w('$path has different extension then .md');
    }

    final stream = File(path).openWrite();

    // WARNING: parsing lib is no secure
    DeckToMarkdown.encode(toSave)
        .listen((chunck) => stream.add(utf8.encode(chunck)));

    return Uri.file(path);
  }
}
