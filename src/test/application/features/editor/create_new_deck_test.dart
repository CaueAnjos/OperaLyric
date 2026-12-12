import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:operalyric/application/application.dart';
import 'package:operalyric/domain/domain.dart';

final class MockEditorController extends Mock implements IEditorController {}

void main() {
  group('CreateNewDeckHandler', () {
    late MockEditorController mockEditorController;
    late CreateNewDeckHandler handler;
    late CreateNewDeckRequest request;

    setUp(() {
      mockEditorController = MockEditorController();

      handler = CreateNewDeckHandler(editorController: mockEditorController);
      request = CreateNewDeckRequest();
    });

    test('should set the current editing', () async {
      when(() => mockEditorController.isEditing).thenReturn(false);

      await expectLater(
        handler.call(request),
        completion(isA<CreateNewDeckSuccess>()),
      );

      verify(() => mockEditorController.currentlyEditing = any());
    });

    test(
        'should not set the current editing if editing and have unsaved change',
        () async {
      final editing = Deck(dirty: true);
      when(() => mockEditorController.isEditing).thenReturn(true);
      when(() => mockEditorController.currentlyEditing).thenReturn(editing);

      await expectLater(
        handler.call(request),
        completion(
          isA<CreateNewDeckUnsavedChanges>().having(
            (r) => r.editing,
            "editing Deck",
            equals(editing),
          ),
        ),
      );

      verifyNever(() => mockEditorController.currentlyEditing = any());
    });
  });
}
