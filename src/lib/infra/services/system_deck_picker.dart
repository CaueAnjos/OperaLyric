import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:logger/logger.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:path/path.dart';

final class SystemDeckPicker({
  required final IDeckRepository deckRepository,
  required final Logger logger,
}) implements IDeckPicker {
  final _allowedExtensions = [deckRepository.extension.substring(1)];

  Future<List<Deck>> _decksFromPicked(List<PlatformFile> files) async {
    final decks = <Deck>[];

    for (final file in files) {
      final path = file.path;
      if (path == null) continue;

      final toAdd = await deckRepository.loadFromPath(Uri.file(path));
      if (toAdd != null) {
        decks.add(toAdd);
      }
    }

    return decks;
  }

  @override
  Future<List<Deck>> pick() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: 'Select decks',
      type: FileType.custom,
      allowedExtensions: _allowedExtensions,
    );

    return _decksFromPicked(files);
  }

  @override
  Future<Deck?> pickOne() async {
    final file = await FilePicker.pickFile(
      dialogTitle: 'Select deck',
      type: FileType.custom,
      allowedExtensions: _allowedExtensions,
    );

    if (file == null || file.path == null) return null;

    return (await _decksFromPicked([file])).firstOrNull;
  }

  @override
  Future<Uri?> pickSaveLocation(Deck toSave) async {
    final fileName = withoutExtension(toSave.name);

    return await FilePicker.saveFile(
      dialogTitle: 'Select a place to save $fileName',
      fileName: '$fileName${deckRepository.extension}',
      windowsOptions: WindowsOptions(saveExtensions: _allowedExtensions),
      linuxOptions: LinuxOptions(saveExtensions: _allowedExtensions),
      darwinOptions: DarwinOptions(saveExtensions: _allowedExtensions),

      // create a dummy file, to be filled after
      bytes: utf8.encode(''),
    );
  }
}
