import 'dart:convert';
import 'dart:io';

import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:path/path.dart' as p;

final class InMemoryDeckRepository({final Logger? logger})
    implements IDeckRepository {
  @override
  final extension = '.deck.opl';
  int get extensionLevel => 2;

  @override
  Future<Deck?> loadFromPath(
    Uri path, {
    @Deprecated('Stop using this. It have no efect') String? useThisId,
  }) async {
    final text = await File(path.toFilePath()).readAsString();

    try {
      final decoded = Deck.fromJson(json.decode(text));
      return decoded;
    } catch (e) {
      logger?.w(
        '[InMemoryDeckRepository]: ${path.toFilePath()} decode failed. Reason: $e',
      );
      return null;
    }
  }

  @override
  Future<Uri?> save(Deck toSave) async {
    String? path = toSave.filePath;
    if (path == null) {
      logger?.w('[InMemoryDeckRepository]: ${toSave.name} filePath was null');
      return null;
    }

    final toSaveUri = Uri.file(p.normalize(path));
    path = toSaveUri.toFilePath();

    logger?.i('[InMemoryDeckRepository]: normalized path: $path');
    if (p.extension(path, extensionLevel) != extension) {
      logger?.w(
        '[InMemoryDeckRepository]: $path has different extension then $extension (level: $extensionLevel)',
      );
    }

    logger?.i('Saving at $path');
    try {
      await File(path).writeAsString(jsonEncode(toSave));
    } catch (e) {
      logger?.e(
        '[InMemoryDeckRepository]: $path could not be saved. Reason: $e',
      );
    }

    return toSaveUri;
  }
}
