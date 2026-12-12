import 'package:file_picker/file_picker.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';
import 'package:uuid/v4.dart';

// WARNING: should not create empty decks, should put the path into a load queue!
final class SystemDeckPicker implements IDeckPicker {
  // Get only files that have path
  static List<Deck> decksFromPicked(Iterable<String?> paths) => [
    for (final path in paths)
      if (path case final path?)
        Deck(id: UuidV4().generate(), filePath: path, slides: const []),
  ];

  @override
  Future<List<Deck>> pick() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: 'Select decks',
      type: FileType.custom,
      allowedExtensions: const ['md'],
    );

    return decksFromPicked(files.map((f) => f.path));
  }

  @override
  Future<Deck?> pickOne() async {
    final file = await FilePicker.pickFile(
      dialogTitle: 'Select deck',
      type: FileType.custom,
      allowedExtensions: const ['md'],
    );

    if (file == null || file.path == null) return null;

    return Deck(id: UuidV4().generate(), filePath: file.path, slides: []);
  }
}
