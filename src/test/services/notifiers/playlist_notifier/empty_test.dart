import 'package:OperaLyric/services/notifiers/playlist_notifier.dart';
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  late PlaylistNotifier playlistNotifier;

  setUp(() {
    SharedPreferences.setMockInitialValues({});

    playlistNotifier = PlaylistNotifier();
  });

  group("PlaylistNotifier empty", () {
    test("should start with no paths", () {
      expect(playlistNotifier.paths, isEmpty);
    });

    test("add should add to paths", () {
      playlistNotifier.add(["random/path", "other/path"]);

      expect(
          playlistNotifier.paths,
          isA<List<DeckRef>>()
              .having((p) => p.length, "length", equals(2))
              .having((p) => p[0].$2, "first", equals("random/path"))
              .having((p) => p[1].$2, "second", equals("other/path")));
    });
  });
}
