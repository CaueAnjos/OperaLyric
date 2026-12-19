import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:path/path.dart';

final class SystemDeckPicker({
  required final IDeckParser parser,
  required final Logger logger,
}) implements IDeckPicker {
  Future<List<Deck>> _decksFromPicked(List<PlatformFile> files) async {
    final futures = <Future<DeckParserResult>>[];

    for (final file in files) {
      final path = file.path;
      if (path == null) continue;

      final future = parser.parse(path);
      futures.add(future);
    }

    final results = await Future.wait(futures);

    return results
        .whereType<DeckParserSuccess>()
        .map((r) => r.parsedDeck)
        .toList();
  }

  @override
  Future<List<Deck>> pick() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: 'Select decks',
      type: FileType.custom,
      allowedExtensions: const ['md'],
    );

    return _decksFromPicked(files);
  }

  @override
  Future<Deck?> pickOne() async {
    final file = await FilePicker.pickFile(
      dialogTitle: 'Select deck',
      type: FileType.custom,
      allowedExtensions: const ['md'],
    );

    if (file == null || file.path == null) return null;

    return (await _decksFromPicked([file])).firstOrNull;
  }

  @override
  Future<Uri?> pickSaveLocation(Deck toSave) async {
    final fileName = withoutExtension(toSave.name);

    return await FilePicker.saveFile(
      dialogTitle: 'Select a place to save $fileName',
      fileName: '$fileName.md',
      windowsOptions: WindowsOptions(saveExtensions: ['md']),
      linuxOptions: LinuxOptions(saveExtensions: ['md']),
      darwinOptions: DarwinOptions(saveExtensions: ['md']),

      // create a dummy file, to be filled after
      bytes: utf8.encode(''),
    );
  }
}
