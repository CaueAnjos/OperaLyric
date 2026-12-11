import 'package:file_picker/file_picker.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class SystemDeckPicker implements IDeckPicker {
  // Get only files that have path
  static List<Deck> decksFromPicked(Iterable<String?> paths) => [
        for (final path in paths)
          if (path case final path?) Deck(filePath: path),
      ];

  @override
  Future<List<Deck>> pick() async {
    final files = await FilePicker.pickFiles(
      dialogTitle: "Select decks to add to playlist",
      type: FileType.custom,
      allowedExtensions: const ["md"],
    );

    return decksFromPicked(files.map((f) => f.path));
  }

  @override
  Future<Deck?> pickOne() {
    // TODO: implement pickOne
    throw UnimplementedError();
  }
}
