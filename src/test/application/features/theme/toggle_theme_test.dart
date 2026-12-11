import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';

final class MockThemeController extends Mock implements IThemeController {}

void main() {
  late ToggleThemeCommand command;
  late ToggleThemeHandler handler;
  late MockThemeController mockThemeController;

  setUp(() {
    mockThemeController = MockThemeController();
    when(() => mockThemeController.brightness).thenReturn(ThemeBrightness.dark);

    handler = ToggleThemeHandler(themeController: mockThemeController);
    command = ToggleThemeCommand();
  });

  group('ToggleThemeHandler', () {
    test('should toggle theme brightness', () async {
      await expectLater(handler.call(command), completes);

      verify(() => mockThemeController.toggleBrightness());
    });
  });
}
