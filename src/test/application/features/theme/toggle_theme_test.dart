import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';

final class MockThemeManager extends Mock implements IThemeManager {}

void main() {
  late ToggleThemeCommand command;
  late ToggleThemeHandler handler;
  late MockThemeManager mockThemeManager;

  setUp(() {
    mockThemeManager = MockThemeManager();
    when(() => mockThemeManager.brightness).thenReturn(ThemeBrightness.dark);

    handler = ToggleThemeHandler(themeManager: mockThemeManager);
    command = ToggleThemeCommand();
  });

  group("ToggleThemeHandler", () {
    test("should toggle theme brightness", () async {
      await expectLater(handler.call(command), completes);

      verify(() => mockThemeManager.toggleBrightness());
    });
  });
}
