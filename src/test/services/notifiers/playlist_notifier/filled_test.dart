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
    playlistNotifier.add(["random/path", "other/path"]);
  });

  group("PlaylistNotifier filled", () {
    test("should start with paths", () {
      expect(playlistNotifier.paths, isNotEmpty);
    });

    test("selected should start empty", () {
      expect(playlistNotifier.present, isNull);
      expect(playlistNotifier.edit, isNull);
    });

    test("selectForEdit should populate edit", () {
      final e = playlistNotifier.paths[0].$1;
      playlistNotifier.selectForEdit(e);

      expect(playlistNotifier.edit, isNotNull);
      expect(playlistNotifier.edit, equals(e));
    });

    test("selectForPresent should populate edit", () {
      final e = playlistNotifier.paths[0].$1;
      playlistNotifier.selectForPresent(e);

      expect(playlistNotifier.present, isNotNull);
      expect(playlistNotifier.present, equals(e));
    });

    test("removeAt should remove the path", () {
      playlistNotifier.removeAt(0);

      expect(
          playlistNotifier.paths,
          isA<List<DeckRef>>()
              .having((p) => p.length, "length", equals(1))
              .having((p) => p[0].$2, "second", equals("other/path")));
    });

    test("move should move the path", () {
      playlistNotifier.move(0, 1);

      expect(
          playlistNotifier.paths,
          isA<List<DeckRef>>()
              .having((p) => p.length, "length", equals(2))
              .having((p) => p[0].$2, "first", equals("other/path"))
              .having((p) => p[1].$2, "second", equals("random/path")));
    });

    test("clear should remove all paths", () {
      playlistNotifier.clear();

      expect(playlistNotifier.paths, isEmpty);
    });
  });
}
