import 'package:flutter_test/flutter_test.dart';
import 'package:operalyric/infra/infra.dart';

void main() {
  group('SystemDeckPicker', () {
    test('should get only files with path', () {
      final decks = SystemDeckPicker.decksFromPicked([
        '/tmp/a.md',
        null,
        '/tmp/b.md',
      ]);

      expect(decks.map((d) => d.filePath), ['/tmp/a.md', '/tmp/b.md']);
    });
  });
}
